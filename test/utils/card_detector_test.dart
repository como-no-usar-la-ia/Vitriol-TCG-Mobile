import 'dart:ffi' as ffi;
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' show Offset, Rect;

import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/card_detector.dart';
import 'package:mtcg_mobile/features/scan/utils/card_quad.dart';

/// La lib nativa de OpenCV se compila por plataforma en el build de
/// Flutter; en `flutter test` (host) hay que proveerla con
/// DARTCV_LIB_PATH (ver mobile/README sección escaneo). Sin ella, los
/// tests FFI se skipean en vez de fallar: el pipeline real se valida en
/// device.
bool get _opencvHostDisponible {
  try {
    ffi.DynamicLibrary.open(
      Platform.environment['DARTCV_LIB_PATH'] ?? 'libdartcv.so',
    );
    return true;
  } catch (_) {
    return false;
  }
}

/// Dibuja una "carta" (rectángulo claro) sobre fondo oscuro en el plano Y.
Uint8List _planoConCarta({
  required int width,
  required int height,
  required Rect carta,
  int fondo = 20,
  int cartaLuma = 235,
}) {
  final plano = Uint8List(width * height);
  plano.fillRange(0, plano.length, fondo);
  final x0 = carta.left.floor().clamp(0, width);
  final y0 = carta.top.floor().clamp(0, height);
  final x1 = carta.right.ceil().clamp(0, width);
  final y1 = carta.bottom.ceil().clamp(0, height);
  for (var y = y0; y < y1; y++) {
    final fila = y * width;
    plano.fillRange(fila + x0, fila + x1, cartaLuma);
  }
  return plano;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final opencvDisponible = _opencvHostDisponible;

  group('CardDetector (FFI host)', skip: opencvDisponible
      ? null
      : 'Requiere DARTCV_LIB_PATH con la lib nativa compilada '
          '(README mobile, sección escaneo)', () {
    const detector = CardDetector();

    test('test_detecta_carta_centrada_5_7', () {
      // Frame tipo preview 640x480 (sensor landscape), carta 5:7 al 63%.
      final plano = _planoConCarta(
        width: 640,
        height: 480,
        carta: const Rect.fromLTWH(160, 30, 320, 448 - 30),
      );

      final quad = detector.detectFromYPlane(plano, width: 640, height: 480);

      expect(quad, isNotNull, reason: 'la carta contrastada debe detectarse');
      expect(quad!.isValidForCard, isTrue);
      final rect = quad.boundingRect;
      // Tolerancia por el downsample a 320 de análisis (step 2) + Canny.
      expect(rect.left, closeTo(160, 8));
      expect(rect.top, closeTo(30, 8));
      expect(rect.width, closeTo(320, 10));
      expect(rect.height, closeTo(418, 12));
    });

    test('test_detecta_carta_desplazada', () {
      // La carta no está centrada: el overlay fijo la recortaría mal,
      // el detector debe seguirla. (Y debe quedar ENTERA en el frame —
      // una carta cortada por el borde no cierra contorno confiable.)
      final plano = _planoConCarta(
        width: 640,
        height: 480,
        carta: const Rect.fromLTWH(60, 40, 280, 392),
      );

      final quad = detector.detectFromYPlane(plano, width: 640, height: 480);

      expect(quad, isNotNull);
      expect(quad!.isValidForCard, isTrue);
      final rect = quad.boundingRect;
      expect(rect.left, closeTo(60, 8));
      expect(rect.top, closeTo(40, 8));
    });

    test('test_sin_carta_retorna_null', () {
      // Gris plano: sin bordes → sin contorno de carta.
      final plano = Uint8List(640 * 480);
      plano.fillRange(0, plano.length, 128);

      final quad = detector.detectFromYPlane(plano, width: 640, height: 480);

      expect(quad, isNull);
    });

    test('test_rechaza_contorno_con_ratio_incorrecto', () {
      // Rect 2.2:1 (una caja alargada): dentro del área mínima pero no
      // es proporción de carta → el scorer lo descarta por aspect.
      final plano = _planoConCarta(
        width: 640,
        height: 480,
        carta: const Rect.fromLTWH(60, 120, 520, 240),
      );

      final quad = detector.detectFromYPlane(plano, width: 640, height: 480);

      expect(quad, isNull);
    });

    test('test_detecta_desde_bytes_de_imagen', () {
      // La carta vertical en un frame portrait (path foto/galería):
      // validamos solo que detecta y es válido (el encode JPEG lo agrega
      // el test de integración, acá vamos directo al plano luma).
      final plano = _planoConCarta(
        width: 480,
        height: 640,
        carta: const Rect.fromLTWH(96, 64, 288, 403),
      );

      final quad = detector.detectFromYPlane(plano, width: 480, height: 640);

      expect(quad, isNotNull);
      expect(quad!.isValidForCard, isTrue);
    });

    test('test_respeta_stride_del_plano', () {
      // bytesPerRow con padding (stride típico de Android): la carta debe
      // detectarse igual — si el stride se ignorara, la imagen quedaría
      // sesgada y el contorno no cerraría en 4 vértices limpios.
      const width = 640;
      const height = 480;
      const stride = 672; // 32 px de padding por fila
      final plano = Uint8List(stride * height);
      plano.fillRange(0, plano.length, 20);
      const carta = Rect.fromLTWH(160, 30, 320, 418);
      for (var y = carta.top.floor(); y < carta.bottom.ceil(); y++) {
        final fila = y * stride;
        plano.fillRange(
          fila + carta.left.floor(),
          fila + carta.right.ceil(),
          235,
        );
      }

      final quad = detector.detectFromYPlane(
        plano,
        width: width,
        height: height,
        bytesPerRow: stride,
      );

      expect(quad, isNotNull);
      expect(quad!.boundingRect.left, closeTo(160, 8));
    });
  });

  group('CardDetector geometría pura (sin FFI)', () {
    test('test_is_convex_quad_rechaza_vertice_interior', () {
      // Tres esquinas de un cuadrado + un punto en el medio: no convexo.
      final noConvexo = [
        const Offset(0, 0),
        const Offset(100, 0),
        const Offset(100, 100),
        const Offset(50, 50),
      ];
      expect(isConvexQuad(noConvexo), isFalse);

      final convexo = [
        const Offset(0, 0),
        const Offset(100, 0),
        const Offset(100, 100),
        const Offset(0, 100),
      ];
      expect(isConvexQuad(convexo), isTrue);
    });

    test('test_quad_area_shoelace', () {
      final rect = [
        const Offset(0, 0),
        const Offset(300, 0),
        const Offset(300, 420),
        const Offset(0, 420),
      ];
      expect(quadArea(rect), closeTo(300 * 420, 0.001));
    });

    test('test_quad_dimensions_promedia_lados_opuestos', () {
      // Rect exacto: el promedio de lados es el lado mismo.
      final rect = [
        const Offset(10, 10),
        const Offset(310, 10),
        const Offset(310, 430),
        const Offset(10, 430),
      ];
      final (w, h) = quadDimensions(rect);
      expect(w, closeTo(300, 0.001));
      expect(h, closeTo(420, 0.001));
    });
  });
  group('CardDetector detailed (telemetría debug)', () {
    const detector = CardDetector();

    test('test_carta_lejana_reporta_quad_crudo_con_motivo', () {
      // Área ~200x280/640x480 = 0.18: bajo el gate de captura (0.30) pero
      // encima del piso de recorte (0.12). El detector la ve y explica.
      final plano = _planoConCartaLejana(width: 640, height: 480);

      final det = detector.detectFromYPlaneDetailed(
        plano,
        width: 640,
        height: 480,
      );

      expect(det.quad, isNotNull, reason: 'el contorno existe, no debe desaparecer');
      expect(det.areaRatio, closeTo(0.18, 0.03));
      expect(det.aspect, closeTo(5 / 7, 0.06));
      expect(det.rejectionReason, isNull, reason: 'área 0.18 >= minCrop 0.12: recortable');
      expect(det.cropable, isTrue);
      expect(det.validForCapture, isFalse, reason: 'para el gate UX exige 0.30');
      expect(det.contoursSeen, greaterThan(0));
    });

    test('test_contorno_alargado_reporta_aspect_out_of_range', () {
      final plano = _planoConCarta(
        width: 640,
        height: 480,
        carta: const Rect.fromLTWH(60, 120, 520, 240), // 2.2:1
      );

      final det = detector.detectFromYPlaneDetailed(
        plano,
        width: 640,
        height: 480,
      );

      expect(det.quad, isNotNull);
      expect(det.rejectionReason, 'aspect_out_of_range');
      expect(det.cropable, isFalse);
    });

    test('test_plano_uniforme_sin_contornos', () {
      final plano = Uint8List(640 * 480);
      plano.fillRange(0, plano.length, 128);

      final det = detector.detectFromYPlaneDetailed(
        plano,
        width: 640,
        height: 480,
      );

      expect(det.quad, isNull);
      expect(det.rejectionReason, 'no_contour');
      expect(det.cropable, isFalse);
    });

    test('test_detectFromYPlane_devuelve_solo_cropable', () {
      // Wrapper de producción: la carta lejana (cropable pero no válida
      // para capturar) SÍ se devuelve — es la base del recorte.
      final plano = _planoConCartaLejana(width: 640, height: 480);

      final quad = detector.detectFromYPlane(plano, width: 640, height: 480);

      expect(quad, isNotNull);
      expect(quad!.isCropableForCard, isTrue);
    });
  });
}

/// Carta lejana: rect 5:7 con área ~20% del frame (caso del bug original).
Uint8List _planoConCartaLejana({required int width, required int height}) {
  return _planoConCarta(
    width: width,
    height: height,
    carta: const Rect.fromLTWH(220, 100, 200, 280),
  );
}

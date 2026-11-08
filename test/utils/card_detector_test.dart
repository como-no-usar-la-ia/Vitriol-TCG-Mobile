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
      // Frame tipo preview 640x480 (SENSOR landscape): la carta de pie en
      // display se ve ACOSTADA (7:5, ~1.4) en el plano.
      final plano = _planoConCarta(
        width: 640,
        height: 480,
        carta: const Rect.fromLTWH(124, 100, 392, 280),
      );

      final quad = detector.detectFromYPlane(plano, width: 640, height: 480);

      expect(quad, isNotNull, reason: 'la carta contrastada debe detectarse');
      // La validez display (5:7) se evalúa sobre el quad ROTADO a portrait
      // — mismo camino que hace el analyzer con el preview.
      expect(quad!.rotate(90).isValidForCard, isTrue);
      final rect = quad.boundingRect;
      // Tolerancia por el downsample a 320 de análisis (step 2) + Canny.
      expect(rect.left, closeTo(124, 8));
      expect(rect.top, closeTo(100, 8));
      expect(rect.width, closeTo(392, 10));
      expect(rect.height, closeTo(280, 12));
    });

    test('test_detecta_carta_desplazada', () {
      // La carta no está centrada: el overlay fijo la recortaría mal,
      // el detector debe seguirla. (Y debe quedar ENTERA en el frame —
      // una carta cortada por el borde no cierra contorno confiable.)
      final plano = _planoConCarta(
        width: 640,
        height: 480,
        carta: const Rect.fromLTWH(40, 80, 364, 260),
      );

      final quad = detector.detectFromYPlane(plano, width: 640, height: 480);

      expect(quad, isNotNull);
      expect(quad!.rotate(90).isValidForCard, isTrue);
      final rect = quad.boundingRect;
      expect(rect.left, closeTo(40, 8));
      expect(rect.top, closeTo(80, 8));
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
      const carta = Rect.fromLTWH(124, 100, 392, 280);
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
      expect(quad!.boundingRect.left, closeTo(124, 8));
    });

    test('test_carta_vertical_en_sensor_landscape_rechazada_por_gate', () {
      // Regresión del gate de orientación: una carta VERTICAL (5:7) en un
      // plano landscape solo existe si la escena está rotada — el detector
      // debe rechazarla por aspect y el alineador (7:5) no debe inventar
      // un lock parcial sobre sus bordes verticales.
      final plano = _planoConCarta(
        width: 640,
        height: 480,
        carta: const Rect.fromLTWH(160, 30, 320, 418),
      );

      final quad = detector.detectFromYPlane(plano, width: 640, height: 480);
      expect(quad, isNull);

      final det = detector.detectFromYPlaneDetailed(
        plano,
        width: 640,
        height: 480,
      );
      expect(det.quad, isNotNull, reason: 'el contorno crudo se reporta');
      expect(det.rejectionReason, 'aspect_out_of_range');
      expect(det.cropable, isFalse);
    });

    test('test_fallback_alineador_contraste_bajo_donde_canny_falla', () {
      // Contraste 40: el Sobel de Canny (~4x40 tras el blur) queda bajo el
      // umbral alto de histéresis → sin contorno cerrado. El barrido
      // centrado del alineador sí ve los 4 bordes y resuelve el quad.
      final plano = _planoConCarta(
        width: 640,
        height: 480,
        carta: const Rect.fromLTWH(124, 100, 392, 280),
        fondo: 120,
        cartaLuma: 160,
      );

      final det = detector.detectFromYPlaneDetailed(
        plano,
        width: 640,
        height: 480,
      );

      expect(det.quad, isNotNull, reason: 'el fallback debe resolver la carta');
      expect(det.method, 'align');
      expect(det.cropable, isTrue);
      final rect = det.quad!.boundingRect;
      expect(rect.left, closeTo(124, 14));
      expect(rect.width, closeTo(392, 20));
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

    test('test_quad_for_image_prefiere_el_deteccion_sobre_el_lock', () {
      final detected = CardQuad(
        corners: const [
          Offset(60, 50),
          Offset(340, 50),
          Offset(340, 470),
          Offset(60, 470),
        ],
        sourceWidth: 400,
        sourceHeight: 700,
      );
      final lock = CardQuad(
        corners: const [
          Offset(50, 40),
          Offset(350, 40),
          Offset(350, 480),
          Offset(50, 480),
        ],
        sourceWidth: 400,
        sourceHeight: 700,
      );
      final det = CardDetection(
        quad: detected,
        rejectionReason: null,
        areaRatio: detected.areaRatio,
        aspect: detected.aspect,
        contoursSeen: 3,
        candidatesSeen: 1,
        imageWidth: 400,
        imageHeight: 700,
      );

      final quad = quadForImage(det, lock);

      expect(quad!.points, detected.points,
          reason: 'la detección sobre la imagen gana al lock del preview');
    });

    test('test_quad_for_image_cae_al_lock_escalado_si_fallo_la_deteccion', () {
      const det = CardDetection(
        quad: null,
        rejectionReason: 'no_contour',
        areaRatio: 0,
        aspect: 0,
        contoursSeen: 0,
        candidatesSeen: 0,
        method: 'none',
        imageWidth: 800,
        imageHeight: 1400,
      );
      // Lock en display 400x700 (preview): debe escalar a la imagen 800x1400.
      final lock = CardQuad(
        corners: const [
          Offset(60, 50),
          Offset(340, 50),
          Offset(340, 470),
          Offset(60, 470),
        ],
        sourceWidth: 400,
        sourceHeight: 700,
      );

      final quad = quadForImage(det, lock);

      expect(quad, isNotNull);
      expect(quad!.sourceWidth, 800);
      expect(quad.sourceHeight, 1400);
      expect(quad.boundingRect.left, closeTo(120, 0.5));
      expect(quad.boundingRect.width, closeTo(560, 0.5));
      expect(quad.isCropableForCard, isTrue,
          reason: 'el área relativa se conserva al escalar');
    });

    test('test_quad_for_image_sin_lock_y_sin_deteccion_retorna_null', () {
      const det = CardDetection(
        quad: null,
        rejectionReason: 'no_contour',
        areaRatio: 0,
        aspect: 0,
        contoursSeen: 0,
        candidatesSeen: 0,
        method: 'none',
        imageWidth: 800,
        imageHeight: 1400,
      );
      expect(quadForImage(det, null), isNull);
    });
  });
  group(
    'CardDetector detailed (telemetría debug)',
    skip: opencvDisponible
        ? null
        : 'Requiere DARTCV_LIB_PATH con la lib nativa compilada '
            '(README mobile, sección escaneo)',
    () {
    const detector = CardDetector();

    test('test_carta_lejana_reporta_quad_crudo_con_motivo', () {
      // Área 240x172/640x480 = 0.13: bajo el gate de captura (0.30) pero
      // encima del piso de recorte (0.12). El detector la ve y explica.
      final plano = _planoConCartaLejana(width: 640, height: 480);

      final det = detector.detectFromYPlaneDetailed(
        plano,
        width: 640,
        height: 480,
      );

      expect(det.quad, isNotNull, reason: 'el contorno existe, no debe desaparecer');
      expect(det.areaRatio, closeTo(0.13, 0.03));
      expect(det.aspect, closeTo(7 / 5, 0.06));
      expect(det.rejectionReason, isNull, reason: 'área 0.13 >= minCrop 0.12: recortable');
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
      // Cropable en semántica display: sobre el quad rotado a portrait.
      expect(quad!.rotate(90).isCropableForCard, isTrue);
    });
  });
}

/// Carta lejana: rect 7:5 (acostada, sensor landscape) con área ~13% del
/// frame (caso del bug original: debajo del gate de captura 0.30 pero
/// encima del piso de recorte 0.12).
Uint8List _planoConCartaLejana({required int width, required int height}) {
  return _planoConCarta(
    width: width,
    height: height,
    carta: const Rect.fromLTWH(200, 154, 240, 172),
  );
}

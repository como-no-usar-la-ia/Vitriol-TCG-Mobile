import 'dart:ffi' as ffi;
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/card_detector.dart';
import 'package:mtcg_mobile/features/scan/utils/frame_encoder.dart';

bool _opencvHostDisponible() {
  try {
    ffi.DynamicLibrary.open(
      Platform.environment['DARTCV_LIB_PATH'] ?? 'libdartcv.so',
    );
    return true;
  } catch (_) {
    return false;
  }
}

/// Reproduce el pipeline EXACTO de _ocrFrame (modo stream) sin device:
/// frame de sensor landscape con la carta acostada (de pie en display)
/// → encodeFrameDataToJpeg(rotado por sensorOrientation)
/// → detectFromImageBytes sobre el JPEG
/// → gate `isCropableForCard` que decide si VIAJA el request.
///
/// Si este pipeline falla acá, el modo stream nunca manda requests sin
/// importar el device (diagnóstico de la sesión del recuadro continuo).
void main() {
  final opencvDisponible = _opencvHostDisponible();

  /// Frame YUV420 de sensor (landscape) con una carta acostada de luma
  /// clara sobre fondo oscuro. [blur] suaviza el borde (simula el q85 +
  /// downsample x2 del encoder real).
  (int, int, List<FramePlane>) frameConCartaAcostada({double blur = 0}) {
    const width = 1920;
    const height = 1080;
    final y = Uint8List(width * height)..fillRange(0, width * height, 30);
    // Carta de pie en display (5:7) = acostada en sensor: w/h = 7/5.
    // Área ~50% del frame (encuadre bueno).
    final cardW = math.sqrt(0.5 * width * height * 7 / 5);
    final cardH = cardW * 5 / 7;
    final left = ((width - cardW) / 2).round();
    final top = ((height - cardH) / 2).round();
    for (var yy = top; yy < top + cardH; yy++) {
      for (var xx = left; xx < left + cardW; xx++) {
        final dx = math.min(xx - left, (left + cardW - 1 - xx).toDouble());
        final dy = math.min(yy - top, (top + cardH - 1 - yy).toDouble());
        final dist = math.min(dx, dy);
        // Bordes suavizados: rampa de `blur` px hacia adentro.
        final t = blur <= 0 ? 1.0 : (dist / blur).clamp(0.0, 1.0);
        y[yy * width + xx] = (30 + t * (225 - 30)).round();
      }
    }
    final planes = [
      FramePlane(bytes: y, bytesPerRow: width),
      FramePlane(
        bytes: Uint8List((width ~/ 2) * (height ~/ 2))
          ..fillRange(0, (width ~/ 2) * (height ~/ 2), 128),
        bytesPerRow: width ~/ 2,
      ),
      FramePlane(
        bytes: Uint8List((width ~/ 2) * (height ~/ 2))
          ..fillRange(0, (width ~/ 2) * (height ~/ 2), 128),
        bytesPerRow: width ~/ 2,
      ),
    ];
    return (width, height, planes);
  }

  group(
    'Pipeline stream: encode(rotado) → detect → gate de envío',
    skip: opencvDisponible
        ? null
        : 'Requiere DARTCV_LIB_PATH (README mobile, sección escaneo)',
    () {
      const detector = CardDetector();

      test('test_jpeg_rotado_90_detecta_y_pasa_el_gate', () {
        final (w, h, planes) = frameConCartaAcostada();

        // El encoder rota el frame de sensor a display (portrait).
        final jpeg = encodeFrameDataToJpeg(
          width: w,
          height: h,
          group: ImageFormatGroup.yuv420,
          planes: planes,
          sensorOrientation: 90,
        );
        expect(jpeg, isNotNull, reason: 'el encode no puede fallar');

        final quad = detector.detectFromImageBytes(jpeg!);

        // ESTE es el gate de _ocrFrame: si falla, el stream no manda NADA.
        expect(quad, isNotNull, reason: 'detección sobre el JPEG del stream');
        expect(
          quad!.isCropableForCard,
          isTrue,
          reason: 'gate de envío del modo stream: sin esto no hay request',
        );
        expect(quad.aspect, closeTo(5 / 7, 0.1));
      });

      test('test_jpeg_con_bordes_blandos_por_compresion_detecta', () {
        // q85 + downsample x2 suavizan bordes: el detector (contorno o
        // alineador) tiene que bancárselo igual.
        final (w, h, planes) = frameConCartaAcostada(blur: 3);

        final jpeg = encodeFrameDataToJpeg(
          width: w,
          height: h,
          group: ImageFormatGroup.yuv420,
          planes: planes,
          sensorOrientation: 90,
        );
        expect(jpeg, isNotNull);

        final quad = detector.detectFromImageBytes(jpeg!);
        expect(quad, isNotNull);
        expect(quad!.isCropableForCard, isTrue);
      });

      test('test_sensor_sin_rotar_no_pasa_el_gate_display', () {
        // Documentación del riesgo: si el JPEG quedara landscape (rotación
        // ausente), el quad es válido para el detector (gate landscape)
        // pero `isCropableForCard` (semántica display 5:7) lo rechaza →
        // cero requests. Foto degrada a crop fijo; stream corta duro.
        final (w, h, planes) = frameConCartaAcostada();

        final jpeg = encodeFrameDataToJpeg(
          width: w,
          height: h,
          group: ImageFormatGroup.yuv420,
          planes: planes,
          sensorOrientation: 0,
        );
        expect(jpeg, isNotNull);

        final quad = detector.detectFromImageBytes(jpeg!);
        expect(quad, isNotNull);
        expect(
          quad!.isCropableForCard,
          isFalse,
          reason: 'carta acostada en JPEG landscape: el gate display la mata',
        );
      });
    },
  );
}

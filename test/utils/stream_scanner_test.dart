import 'dart:math' as math;
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/frame_quality.dart';
import 'package:mtcg_mobile/features/scan/utils/stream_scanner.dart';

/// Plano Y sintético con varianza del Laplaciano conocida sobre la franja
/// del nombre: mitad izquierda plana (respuesta 0) + mitad derecha tablero
/// 2px de amplitud entera `a` → respuestas {0, ±8a}, varianza ≈ 32a².
/// Con amplitud entera el valor es reproducible sin dependencias de image.
Uint8List _yPlane({
  required int width,
  required int height,
  required int checkerAmplitude,
  int? bytesPerRow,
  int baseLuma = 128,
}) {
  final stride = bytesPerRow ?? width;
  final plane = Uint8List(stride * height)..fillRange(0, stride * height, baseLuma);
  final band = (height * 0.13).round();
  final half = width ~/ 2;
  for (var y = 1; y < band - 1; y++) {
    for (var x = 1; x < width - 1; x++) {
      if (x < half) continue;
      final hi = (x + y) % 2 == 0;
      plane[y * stride + x] = baseLuma + (hi ? checkerAmplitude : -checkerAmplitude);
    }
  }
  return plane;
}

FrameQuality _qualityAt(
  int width,
  int height,
  int checkerAmplitude, {
  int? bytesPerRow,
}) {
  return evaluateFrameQuality(
    yPlane: _yPlane(
      width: width,
      height: height,
      checkerAmplitude: checkerAmplitude,
      bytesPerRow: bytesPerRow,
    ),
    width: width,
    height: height,
    bytesPerRow: bytesPerRow ?? width,
  );
}

void main() {
  group('StreamScanner voting', () {
    test('consenso por mayoría tras 3 lecturas iguales', () {
      String? winner;
      final scanner = StreamScanner(
        onConsensus: (display, score, readings) => winner = display,
        onFrameRejected: (_, __) {},
        minFrames: 3,
      );
      scanner.submitReading('Llghtning Bolt', 0.92, 'Lightning Bolt');
      scanner.submitReading('Lightning Bolt', 1.0, 'Lightning Bolt');
      expect(winner, isNull); // aún sin consenso (2 < 3)
      scanner.submitReading('Llghtnmg Bolt', 0.89, 'Lightning Bolt');
      expect(winner, 'Lightning Bolt');
    });

    test('lectura disidente no rompe el consenso (2 de 3)', () {
      String? winner;
      final scanner = StreamScanner(
        onConsensus: (display, score, readings) => winner = display,
        onFrameRejected: (_, __) {},
        minFrames: 3,
      );
      scanner.submitReading('Lightning Bolt', 1.0, 'Lightning Bolt');
      scanner.submitReading('Sol Ring', 0.9, 'Sol Ring');
      scanner.submitReading('Llghtning Bolt', 0.92, 'Lightning Bolt');
      expect(winner, 'Lightning Bolt'); // 2 votos vs 1
    });

    test('lecturas sin match (display null) se descartan', () {
      String? winner;
      final scanner = StreamScanner(
        onConsensus: (display, score, readings) => winner = display,
        onFrameRejected: (_, __) {},
        minFrames: 3,
      );
      scanner.submitReading('', 0, null);
      scanner.submitReading('Lightning Bolt', 1.0, 'Lightning Bolt');
      expect(winner, isNull); // 1 lectura válida acumulada
      expect(scanner.stats['readings'], 1);
    });

    test('empate se resuelve por score promedio', () {
      String? winner;
      final scanner = StreamScanner(
        onConsensus: (display, score, readings) => winner = display,
        onFrameRejected: (_, __) {},
        minFrames: 2,
      );
      scanner.submitReading('Ghosrway', 0.62, 'Ghostway');
      scanner.submitReading('Boo', 1.0, 'Boo');
      // empate 1-1: gana el promedio mayor
      expect(winner, 'Boo');
    });

    test('tras consenso, lecturas nuevas no disparan otro consenso', () {
      var count = 0;
      final scanner = StreamScanner(
        onConsensus: (display, score, readings) => count++,
        onFrameRejected: (_, __) {},
        minFrames: 3,
      );
      scanner.submitReading('Sol Ring', 1.0, 'Sol Ring');
      scanner.submitReading('Sol Ring', 1.0, 'Sol Ring');
      scanner.submitReading('Sol Ring', 1.0, 'Sol Ring');
      expect(count, 1);
      scanner.submitReading('Sol Ring', 1.0, 'Sol Ring');
      expect(count, 1);
    });
  });

  group('StreamScanner bordes de sesión', () {
    test('stop() bloquea lecturas tardías: sin consenso post-cierre', () {
      // Race cubierto: una respuesta OCR que vuelve después de cerrar la
      // sesión (timeout, consenso o apagado manual) no debe disparar el sheet.
      var count = 0;
      final scanner = StreamScanner(
        onConsensus: (_, __, ___) => count++,
        onFrameRejected: (_, __) {},
        minFrames: 2,
      );
      scanner.submitReading('Lightning Bolt', 1.0, 'Lightning Bolt');
      scanner.stop();
      scanner.submitReading('Lightning Bolt', 1.0, 'Lightning Bolt');
      expect(count, 0);
      expect(scanner.isRunning, isFalse);
    });

    test('fallo de startImageStream degrada a session_timeout', () async {
      final reasons = <String>[];
      final scanner = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (reason, _) => reasons.add(reason),
        minFrames: 2,
      );
      // Controller sin inicializar: startImageStream falla y el scanner
      // debe rendirse sin colgar la UI.
      scanner.start(
        CameraController(
          const CameraDescription(
            name: '0',
            lensDirection: CameraLensDirection.back,
            sensorOrientation: 0,
          ),
          ResolutionPreset.low,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(reasons, contains('session_timeout'));
      expect(scanner.isRunning, isFalse);
    });
  });

  group('filtro de nitidez y calibración por resolución (VIT-107)', () {
    // Varianza ≈ 32a² (a entero): a=1 → ~32, a=2 → ~128, plana → ~0.
    const corpusWidth = 1728;

    test('umbral normalizado: fórmula s² con clamp al base y piso mínimo', () {
      expect(
        normalizedSharpnessThreshold(baseThreshold: 120, frameWidth: 720),
        closeTo(120 * math.pow(720 / corpusWidth, 2), 0.01),
      );
      expect(
        normalizedSharpnessThreshold(baseThreshold: 120, frameWidth: corpusWidth),
        120,
      );
      // Más ancho que el corpus: no se exige más que el umbral calibrado.
      expect(
        normalizedSharpnessThreshold(baseThreshold: 120, frameWidth: 2400),
        120,
      );
      // Muy chico: el piso evita aceptar ruido puro.
      expect(
        normalizedSharpnessThreshold(baseThreshold: 120, frameWidth: 320),
        minSharpnessThreshold,
      );
    });

    test('frame legible a resolución del corpus pasa con el umbral base', () {
      final q = _qualityAt(corpusWidth, 2419, 2); // varianza ~128
      expect(q.sharpness, closeTo(128, 7));
      expect(q.rejectionReason, isNull);
      expect(q.effectiveThreshold, 120);
    });

    test('frame legible a 720 px pasa con umbral normalizado y NO pasaba con el fijo', () {
      // La prueba del board 12/10: previews reales medían 22-25 contra el
      // umbral fijo 120 (calibrado a ~1728 px) → 100% de rechazo.
      final q = _qualityAt(720, 480, 1); // varianza ~32: carta legible en preview
      expect(q.sharpness, closeTo(32, 2));
      expect(q.sharpness, lessThan(120)); // el umbral fijo viejo lo rechazaba
      expect(q.effectiveThreshold, closeTo(120 * math.pow(720 / corpusWidth, 2), 0.01));
      expect(q.rejectionReason, isNull); // el normalizado lo acepta
    });

    test('frame borroso se rechaza en cualquier resolución', () {
      final blur720 = _qualityAt(720, 480, 0); // varianza ~0 < umbral ~20.8
      expect(blur720.rejectionReason, 'sharpness');
      final blurCorpus = _qualityAt(corpusWidth, 2419, 0);
      expect(blurCorpus.rejectionReason, 'sharpness');
    });

    test('brillo extremo se rechaza antes de medir nitidez', () {
      FrameQuality qualityAt(int luma) => evaluateFrameQuality(
            yPlane: Uint8List(320 * 240)..fillRange(0, 320 * 240, luma),
            width: 320,
            height: 240,
            bytesPerRow: 320,
          );
      expect(qualityAt(30).rejectionReason, 'brightness');
      expect(qualityAt(30).sharpness, 0); // nitidez ni se mide
      expect(qualityAt(240).rejectionReason, 'brightness');
      // Gris medio con contenido: aceptado.
      final legible = evaluateFrameQuality(
        yPlane: _yPlane(width: 320, height: 240, checkerAmplitude: 1),
        width: 320,
        height: 240,
        bytesPerRow: 320,
      );
      expect(legible.rejectionReason, isNull);
    });

    test('respeta bytesPerRow con padding (stride > width)', () {
      final tight = _qualityAt(720, 480, 1);
      final padded = _qualityAt(720, 480, 1, bytesPerRow: 784);
      expect(padded.sharpness, closeTo(tight.sharpness, 2));
      expect(padded.rejectionReason, isNull);
    });

    test('frames 4K se muestrean cada 2 columnas sin rechazar contenido nítido', () {
      final q = _qualityAt(3840, 2160, 2); // varianza ~128 >= umbral clamp 120
      expect(q.rejectionReason, isNull);
      expect(q.sharpness, closeTo(128, 7));
    });
  });

  group('wiring del scanner con frames sintéticos (VIT-107)', () {
    // fromPlatformInterface exige importar camera_platform_interface (no
    // re-exportada por package:camera); el mapa de fromPlatformData arma el
    // mismo frame sin dependencias nuevas. raw 35 = YUV_420_888 en Android.
    CameraImage cameraImage(int width, int height, int checkerAmplitude) {
      // ignore: deprecated_member_use
      return CameraImage.fromPlatformData({
        'format': 35,
        'width': width,
        'height': height,
        'planes': [
          {
            'bytes': _yPlane(width: width, height: height, checkerAmplitude: checkerAmplitude),
            'bytesPerRow': width,
          },
        ],
      });
    }

    test('evaluateFrameForTesting aplica el umbral normalizado del scanner', () {
      final scanner = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
      );
      final q = scanner.evaluateFrameForTesting(cameraImage(720, 480, 1));
      expect(q.sharpness, closeTo(32, 2));
      expect(q.effectiveThreshold, closeTo(120 * math.pow(720 / 1728, 2), 0.01));
      expect(q.accepted, isTrue);
    });

    test('sharpnessThreshold custom del scanner se respeta tras la escala', () {
      // Base 40 → a 720 el umbral efectivo es ~8.2: la varianza ~32 pasa.
      final lenient = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
        sharpnessThreshold: 40,
      );
      expect(lenient.evaluateFrameForTesting(cameraImage(720, 480, 1)).accepted, isTrue);
      // Base 200 → a 720 el umbral efectivo es ~41.2: la varianza ~32 falla.
      final strict = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
        sharpnessThreshold: 200,
      );
      expect(strict.evaluateFrameForTesting(cameraImage(720, 480, 1)).rejectionReason, 'sharpness');
    });

    test('onRawFrame recibe cada frame antes del throttle', () async {
      final crudos = <CameraImage>[];
      final scanner = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
        onRawFrame: (frame) => crudos.add(frame),
      );
      await scanner.pumpFrameForTesting(cameraImage(720, 480, 1));
      await scanner.pumpFrameForTesting(cameraImage(720, 480, 1));

      // El tap ve TODOS los frames (el analyzer conserva su cadencia
      // propia); el análisis del scanner sigue throttleado a 350ms.
      expect(crudos, hasLength(2));
      expect(scanner.stats['frames_analyzed'], 1);
    });

    test('thresholdScale relaja el umbral de nitidez en vivo', () {
      // A 1080px el umbral escalado es ~46.9 y la nitidez del fixture ~32:
      // rechazado con el umbral completo, aceptado a la mitad.
      final estricto = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
      );
      expect(
        estricto.evaluateFrameForTesting(cameraImage(1080, 720, 1))
            .rejectionReason,
        'sharpness',
      );

      final relajado = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
        thresholdScale: () => 0.5,
      );
      expect(
        relajado.evaluateFrameForTesting(cameraImage(1080, 720, 1)).accepted,
        isTrue,
      );
    });

    test('session_timeout expone stats de la sesión', () async {
      final scanner = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
        minFrames: 2,
      );
      scanner.start(
        CameraController(
          const CameraDescription(
            name: '0',
            lensDirection: CameraLensDirection.back,
            sensorOrientation: 0,
          ),
          ResolutionPreset.low,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(scanner.stats.keys,
          containsAll(['frames_seen', 'frames_analyzed', 'frames_rejected', 'readings']));
      expect(scanner.stats['readings'], 0);
    });
  });
}

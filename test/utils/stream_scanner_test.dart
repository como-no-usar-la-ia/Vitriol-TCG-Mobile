import 'package:camera/camera.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/stream_scanner.dart';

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
}

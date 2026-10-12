import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/stream_scanner.dart';

void main() {
  group('StreamScanner progreso de lecturas (VIT-108)', () {
    test('reporta N/requeridas por cada lectura aceptada', () {
      final progress = <(int, int)>[];
      final scanner = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
        onReadingSubmitted: (readings, required) =>
            progress.add((readings, required)),
        minFrames: 3,
      );

      scanner.submitReading('Lightning Bolt', 1.0, 'Lightning Bolt');
      scanner.submitReading('Llghtning Bolt', 0.9, 'Lightning Bolt');
      // La 3ra dispara consenso: el overlay pasa a '✓ match', no a progreso.
      scanner.submitReading('Lightning Bolt', 0.95, 'Lightning Bolt');

      expect(progress, [(1, 3), (2, 3)]);
    });

    test('lectura sin match de léxico no reporta progreso', () {
      final progress = <(int, int)>[];
      final scanner = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
        onReadingSubmitted: (readings, required) =>
            progress.add((readings, required)),
        minFrames: 2,
      );

      scanner.submitReading('', 0, null);
      scanner.submitReading('Sol Ring', 1.0, 'Sol Ring');

      expect(progress, [(1, 2)]);
    });

    test('sin callback inyectado no rompe el flujo de voting', () {
      final scanner = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
        minFrames: 2,
      );

      expect(
        () => scanner.submitReading('Sol Ring', 1.0, 'Sol Ring'),
        returnsNormally,
      );
    });

    test('tras consenso, lecturas tardías no reportan progreso', () {
      final progress = <(int, int)>[];
      final scanner = StreamScanner(
        onConsensus: (_, __, ___) {},
        onFrameRejected: (_, __) {},
        onReadingSubmitted: (readings, required) =>
            progress.add((readings, required)),
        minFrames: 1,
      );

      // La 1ra lectura consensúa directo (minFrames 1): el overlay pasa al
      // '✓ match' sin pasar por progreso. Las tardías van a sesión cerrada.
      scanner.submitReading('Sol Ring', 1.0, 'Sol Ring');
      scanner.submitReading('Sol Ring', 1.0, 'Sol Ring');

      expect(progress, isEmpty);
    });
  });
}

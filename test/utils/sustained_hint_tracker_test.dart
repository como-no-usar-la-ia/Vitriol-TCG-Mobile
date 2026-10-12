import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/sustained_hint_tracker.dart';

void main() {
  group('SustainedRejectionTracker (VIT-108)', () {
    test('no sostiene hint antes de la racha requerida', () {
      final tracker = SustainedRejectionTracker(requiredStreak: 6);

      String? hint;
      for (var i = 0; i < 5; i++) {
        hint = tracker.register('sharpness');
      }
      expect(hint, isNull);
      expect(tracker.sustainedReason, isNull);
    });

    test('sostiene hint al completar la racha del mismo motivo', () {
      final tracker = SustainedRejectionTracker(requiredStreak: 6);

      String? hint;
      for (var i = 0; i < 6; i++) {
        hint = tracker.register('sharpness');
      }
      expect(hint, 'sharpness');
      expect(tracker.sustainedReason, 'sharpness');
    });

    test('motivos alternados nunca sostienen hint', () {
      final tracker = SustainedRejectionTracker(requiredStreak: 3);

      String? hint;
      for (var i = 0; i < 10; i++) {
        hint = tracker.register(i.isEven ? 'sharpness' : 'brightness');
      }
      expect(hint, isNull);
    });

    test('cambio de motivo reinicia la racha', () {
      final tracker = SustainedRejectionTracker(requiredStreak: 3);

      for (var i = 0; i < 2; i++) {
        tracker.register('brightness');
      }
      expect(tracker.register('sharpness'), isNull);
      expect(tracker.register('sharpness'), isNull);
      expect(tracker.register('sharpness'), 'sharpness');
    });

    test('frame aceptado resetea el hint sostenido', () {
      final tracker = SustainedRejectionTracker(requiredStreak: 2);

      tracker.register('sharpness');
      tracker.register('sharpness');
      expect(tracker.sustainedReason, 'sharpness');

      tracker.reset();
      expect(tracker.sustainedReason, isNull);
      expect(tracker.register('sharpness'), isNull); // arranca de cero
    });

    test('funciona con el motivo de brillo', () {
      final tracker = SustainedRejectionTracker(requiredStreak: 2);

      tracker.register('brightness');
      expect(tracker.register('brightness'), 'brightness');
    });
  });
}

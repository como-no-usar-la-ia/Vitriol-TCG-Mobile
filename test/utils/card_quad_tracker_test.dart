import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/card_quad.dart';
import 'package:mtcg_mobile/features/scan/utils/card_quad_tracker.dart';

CardQuad _quadEn(double left, double top) {
  return CardQuad(
    corners: [
      Offset(left, top),
      Offset(left + 300, top),
      Offset(left + 300, top + 420),
      Offset(left, top + 420),
    ],
    sourceWidth: 640,
    sourceHeight: 800,
  );
}

void main() {
  group('CardQuadTracker', () {
    test('test_racha_de_frames_iguales_declara_estable', () {
      final tracker = CardQuadTracker(stableThreshold: 3);
      final quad = _quadEn(100, 100);

      expect(tracker.update(quad), isNull); // frame 1: sin racha
      expect(tracker.update(quad), isNull); // frame 2
      final estable = tracker.update(quad); // frame 3: racha completa

      expect(estable, isNotNull);
      expect(tracker.isStable, isTrue);
    });

    test('test_quad_nulo_resetea_la_racha', () {
      final tracker = CardQuadTracker(stableThreshold: 3);
      tracker.update(_quadEn(100, 100));
      tracker.update(_quadEn(100, 100));

      tracker.update(null); // se perdió la carta un frame

      expect(tracker.isStable, isFalse);
      // Vuelve a detectarse: la racha arranca de 1, no de 2.
      tracker.update(_quadEn(100, 100));
      expect(tracker.isStable, isFalse);
    });

    test('test_salto_de_quad_no_acumula_racha', () {
      // Detecciones que saltan de posición (fondo mal leído): IoU bajo
      // entre consecutivos → nunca acumula racha.
      final tracker = CardQuadTracker(stableThreshold: 3);
      tracker.update(_quadEn(0, 0));
      tracker.update(_quadEn(300, 300));
      tracker.update(_quadEn(0, 0));
      tracker.update(_quadEn(300, 300));

      expect(tracker.isStable, isFalse);
      expect(tracker.stableQuad, isNull);
    });

    test('test_movimiento_suave_mantiene_la_racha', () {
      // La mano tiembla: desplazamientos de pocos px tienen IoU alto.
      final tracker = CardQuadTracker(stableThreshold: 3);
      tracker.update(_quadEn(100, 100));
      tracker.update(_quadEn(104, 102));
      final estable = tracker.update(_quadEn(108, 104));

      expect(estable, isNotNull);
      expect(tracker.isStable, isTrue);
    });

    test('test_reset_vuelve_al_estado_inicial', () {
      final tracker = CardQuadTracker(stableThreshold: 3);
      tracker.update(_quadEn(100, 100));
      tracker.update(_quadEn(100, 100));
      tracker.update(_quadEn(100, 100));
      expect(tracker.isStable, isTrue);

      tracker.reset();

      expect(tracker.isStable, isFalse);
      expect(tracker.stableQuad, isNull);
    });
  });
}

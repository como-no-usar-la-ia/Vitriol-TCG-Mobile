import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/card_detector.dart';
import 'package:mtcg_mobile/features/scan/utils/card_quad.dart';
import 'package:mtcg_mobile/features/scan/utils/preview_quad_analyzer.dart';

/// Detector scriptado: devuelve detecciones fijas sin tocar OpenCV —
/// estos tests cubren la plomería del analyzer (modos, throttle, gracia),
/// no la visión (eso vive en card_detector_test).
class _ScriptedDetector extends CardDetector {
  _ScriptedDetector(List<CardDetection?> detections)
      : _detections = detections;

  final List<CardDetection?> _detections;
  var _index = 0;

  @override
  CardDetection detectFromYPlaneDetailed(
    Uint8List yPlane, {
    required int width,
    required int height,
    int bytesPerRow = 0,
  }) {
    if (_index < _detections.length) {
      return _detections[_index++] ?? _sinDeteccion;
    }
    return _sinDeteccion;
  }
}

const _sinDeteccion = CardDetection(
  quad: null,
  rejectionReason: 'no_contour',
  areaRatio: 0,
  aspect: 0,
  contoursSeen: 0,
  candidatesSeen: 0,
);

CardDetection _deteccionConQuad(CardQuad quad) {
  return CardDetection(
    quad: quad,
    rejectionReason: null,
    areaRatio: quad.areaRatio,
    aspect: quad.aspect,
    contoursSeen: 4,
    candidatesSeen: 1,
  );
}

/// Quad cropable en coords de sensor dentro de un frame 640x480
/// (área ~28%, aspect 5:7).
CardQuad _quadSensor() {
  return CardQuad(
    corners: const [
      Offset(100, 40),
      Offset(350, 40),
      Offset(350, 390),
      Offset(100, 390),
    ],
    sourceWidth: 640,
    sourceHeight: 480,
  );
}

CameraImage _frame() {
  // fromPlatformInterface exige importar camera_platform_interface (no
  // re-exportada por package:camera); el mapa arma el mismo frame sin
  // dependencias nuevas. raw 35 = YUV_420_888 en Android.
  // ignore: deprecated_member_use
  return CameraImage.fromPlatformData({
    'format': 35,
    'width': 640,
    'height': 480,
    'planes': [
      {
        'bytes': Uint8List(640 * 480),
        'bytesPerRow': 640,
      },
    ],
  });
}

void main() {
  group('PreviewQuadAnalyzer modo attach (stream)', () {
    test('test_reporta_quad_rotado_a_orientacion_display', () async {
      final recibidos = <(CardQuad?, bool)>[];
      final analyzer = PreviewQuadAnalyzer(
        onQuad: (quad, stable) => recibidos.add((quad, stable)),
        analysisInterval: Duration.zero,
        detector: _ScriptedDetector([_deteccionConQuad(_quadSensor())]),
      );
      analyzer.attach(sensorOrientation: 90);
      await analyzer.feed(_frame());

      expect(analyzer.isRunning, isTrue);
      expect(recibidos, hasLength(1));
      final (quad, stable) = recibidos.single;
      expect(quad, isNotNull);
      expect(stable, isFalse, reason: 'primer frame: la racha apenas empieza');
      // Convención copyRotate(90): (x, y) → (H-1-y, x) → (439, 100).
      expect(quad!.points, contains(const Offset(439, 100)));
    });

    test('test_feed_sin_attach_no_reporta_nada', () async {
      final recibidos = <(CardQuad?, bool)>[];
      final analyzer = PreviewQuadAnalyzer(
        onQuad: (quad, stable) => recibidos.add((quad, stable)),
        analysisInterval: Duration.zero,
        detector: _ScriptedDetector([_deteccionConQuad(_quadSensor())]),
      );
      await analyzer.feed(_frame());
      expect(recibidos, isEmpty);
    });

    test('test_stop_baja_running_y_es_idempotente', () async {
      final analyzer = PreviewQuadAnalyzer(
        onQuad: (_, __) {},
        detector: _ScriptedDetector(const []),
      );
      analyzer.attach(sensorOrientation: 0);
      expect(analyzer.isRunning, isTrue);
      await analyzer.stop();
      await analyzer.stop();
      expect(analyzer.isRunning, isFalse);
    });
  });

  group('PreviewQuadAnalyzer gracia anti-parpadeo', () {
    test('test_perdida_reportada_recien_trs_null_grace_frames', () async {
      final recibidos = <(CardQuad?, bool)>[];
      final analyzer = PreviewQuadAnalyzer(
        onQuad: (quad, stable) => recibidos.add((quad, stable)),
        analysisInterval: Duration.zero,
        nullGrace: 2,
        detector: _ScriptedDetector([
          _deteccionConQuad(_quadSensor()),
          null,
          null,
        ]),
      );
      analyzer.attach(sensorOrientation: 0);

      await analyzer.feed(_frame()); // quad → reporta quad
      expect(recibidos.last.$1, isNotNull);

      await analyzer.feed(_frame()); // primer null → gracia, no reporta
      expect(recibidos, hasLength(1));

      await analyzer.feed(_frame()); // segundo null → pérdida
      expect(recibidos.last.$1, isNull);
      expect(recibidos.last.$2, isFalse);
    });

    test('test_deteccion_intermitente_mantiene_el_ultimo_quad', () async {
      final recibidos = <(CardQuad?, bool)>[];
      final analyzer = PreviewQuadAnalyzer(
        onQuad: (quad, stable) => recibidos.add((quad, stable)),
        analysisInterval: Duration.zero,
        nullGrace: 2,
        detector: _ScriptedDetector([
          _deteccionConQuad(_quadSensor()),
          null, // gracia: sin reporte
          _deteccionConQuad(_quadSensor()), // reaparece: racha se corta
        ]),
      );
      analyzer.attach(sensorOrientation: 0);

      await analyzer.feed(_frame());
      await analyzer.feed(_frame());
      await analyzer.feed(_frame());

      // Nunca se reportó pérdida pese al null del medio.
      expect(recibidos.where((r) => r.$1 == null), isEmpty);
      expect(recibidos, hasLength(2), reason: 'el null no emite callback');
    });
  });

  group('PreviewQuadAnalyzer throttle', () {
    test('test_frames_dentro_del_intervalo_se_descartan', () async {
      var analizados = 0;
      final analyzer = PreviewQuadAnalyzer(
        onQuad: (_, __) {},
        onStats: (_) => analizados++,
        // Intervalo default (350ms): dos feeds seguidos de test caen
        // siempre dentro del intervalo → solo el primero se analiza.
        detector: _ScriptedDetector(const []),
      );
      analyzer.attach(sensorOrientation: 0);

      await analyzer.feed(_frame());
      await analyzer.feed(_frame());
      await analyzer.feed(_frame());

      expect(analizados, 1);
    });
  });

  group('PreviewQuadAnalyzer estabilidad', () {
    test('test_racha_de_quads_iguales_logra_estable', () async {
      final recibidos = <(CardQuad?, bool)>[];
      final quad = _deteccionConQuad(_quadSensor());
      final analyzer = PreviewQuadAnalyzer(
        onQuad: (q, stable) => recibidos.add((q, stable)),
        analysisInterval: Duration.zero,
        detector: _ScriptedDetector([quad, quad, quad]),
      );
      analyzer.attach(sensorOrientation: 0);

      await analyzer.feed(_frame());
      await analyzer.feed(_frame());
      await analyzer.feed(_frame());

      expect(recibidos.last.$2, isTrue, reason: '3 detecciones iguales → estable');
    });
  });
}

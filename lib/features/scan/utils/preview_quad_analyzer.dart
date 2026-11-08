import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';

import 'card_detector.dart';
import 'card_quad.dart';
import 'card_quad_tracker.dart';

/// Telemetría del analyzer para el panel de debug.
class PreviewQuadStats {
  const PreviewQuadStats({
    required this.framesAnalyzed,
    required this.framesWithContour,
    required this.lastDetection,
    required this.stable,
  });

  final int framesAnalyzed;

  final int framesWithContour;

  /// Última detección detallada (null si aún no llegó ningún frame).
  final CardDetection? lastDetection;

  final bool stable;
}

/// Analiza el preview en vivo para el feedback de encuadre del modo foto:
/// detecta la carta sobre el plano Y (throttled) y reporta el quad en
/// orientación display + estabilidad temporal.
///
/// NO reemplaza al StreamScanner: no hace OCR, solo alimenta el overlay
/// (quad amarillo/verde). La captura real detecta sobre la foto final
/// (ver scan_screen) — este análisis es puramente orientativo para el
/// usuario.
class PreviewQuadAnalyzer {
  PreviewQuadAnalyzer({
    required this.onQuad,
    this.onStats,
    this.analysisInterval = const Duration(milliseconds: 350),
    CardDetector? detector,
  }) : _detector = detector ?? const CardDetector();

  /// Quad detectado en coords display (ya rotado por sensorOrientation) +
  /// estabilidad acumulada. null = sin carta en el frame. En modo debug el
  /// quad llega aunque no sea válido para capturar (se pinta naranja).
  final void Function(CardQuad? quad, bool stable) onQuad;

  /// Telemetría por frame analizado (panel de debug).
  final void Function(PreviewQuadStats stats)? onStats;

  final Duration analysisInterval;

  final CardDetector _detector;

  CameraController? _controller;

  bool _running = false;

  int _sensorOrientation = 0;

  DateTime _lastAnalysis = DateTime.fromMillisecondsSinceEpoch(0);

  final CardQuadTracker _tracker = CardQuadTracker();

  int _framesAnalyzed = 0;

  int _framesWithContour = 0;

  bool get isRunning => _running;

  /// Arranca sobre un controller inicializado. Fire-and-forget: errores
  /// de stream se loguean y degradan a "sin feedback" sin romper la UI.
  void start(CameraController controller, int sensorOrientation) {
    if (_running) return;
    _controller = controller;
    _sensorOrientation = sensorOrientation;
    _tracker.reset();
    _running = true;
    unawaited(
      controller.startImageStream(_onFrame).catchError((Object e) {
        debugPrint('[PreviewQuadAnalyzer] startImageStream falló: $e');
        _running = false;
      }),
    );
  }

  Future<void> stop() async {
    if (!_running) return;
    _running = false;
    final controller = _controller;
    _controller = null;
    if (controller == null) return;
    try {
      await controller.stopImageStream();
    } catch (e) {
      debugPrint('[PreviewQuadAnalyzer] stopImageStream error: $e');
    }
  }

  Future<void> _onFrame(CameraImage frame) async {
    if (!_running) return;
    final now = DateTime.now();
    if (now.difference(_lastAnalysis) < analysisInterval) return;
    _lastAnalysis = now;

    try {
      final plane = frame.planes.first;
      final detection = _detector.detectFromYPlaneDetailed(
        plane.bytes,
        width: frame.width,
        height: frame.height,
        bytesPerRow: plane.bytesPerRow,
      );
      _framesAnalyzed++;
      final quadSensor = detection.quad;
      if (quadSensor != null) _framesWithContour++;

      // La estabilidad se computa sobre el quad CROPABLE (el que viajaría
      // al capturar); el crudo solo se reporta para pintarlo en debug.
      final cropable = detection.cropable ? quadSensor : null;
      _tracker.update(cropable?.rotate(_sensorOrientation));

      final quadDisplay = quadSensor?.rotate(_sensorOrientation);
      onQuad(quadDisplay, _tracker.isStable);
      onStats?.call(
        PreviewQuadStats(
          framesAnalyzed: _framesAnalyzed,
          framesWithContour: _framesWithContour,
          lastDetection: detection,
          stable: _tracker.isStable,
        ),
      );
    } catch (e) {
      // Un frame fallido no mata el análisis: la cámara sigue entregando.
      debugPrint('[PreviewQuadAnalyzer] frame descartado: $e');
    }
  }
}

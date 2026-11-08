import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';

import 'card_detector.dart';
import 'card_quad.dart';
import 'card_quad_tracker.dart';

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
    this.analysisInterval = const Duration(milliseconds: 350),
    CardDetector? detector,
  }) : _detector = detector ?? const CardDetector();

  /// Quad detectado en coords display (ya rotado por sensorOrientation) +
  /// estabilidad acumulada. null = sin carta en el frame.
  final void Function(CardQuad? quad, bool stable) onQuad;

  final Duration analysisInterval;

  final CardDetector _detector;

  CameraController? _controller;

  bool _running = false;

  DateTime _lastAnalysis = DateTime.fromMillisecondsSinceEpoch(0);

  final CardQuadTracker _tracker = CardQuadTracker();

  bool get isRunning => _running;

  /// Arranca sobre un controller inicializado. Fire-and-forget: errores
  /// de stream se loguean y degradan a "sin feedback" sin romper la UI.
  void start(CameraController controller, int sensorOrientation) {
    if (_running) return;
    _controller = controller;
    _tracker.reset();
    _running = true;
    unawaited(
      controller.startImageStream((frame) {
        _onFrame(frame, sensorOrientation);
      }).catchError((Object e) {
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

  Future<void> _onFrame(CameraImage frame, int sensorOrientation) async {
    if (!_running) return;
    final now = DateTime.now();
    if (now.difference(_lastAnalysis) < analysisInterval) return;
    _lastAnalysis = now;

    try {
      final plane = frame.planes.first;
      final quad = _detector
          .detectFromYPlane(
            plane.bytes,
            width: frame.width,
            height: frame.height,
            bytesPerRow: plane.bytesPerRow,
          )
          ?.rotate(sensorOrientation);
      _tracker.update(quad);
      onQuad(quad, _tracker.isStable);
    } catch (e) {
      // Un frame fallido no mata el análisis: la cámara sigue entregando.
      debugPrint('[PreviewQuadAnalyzer] frame descartado: $e');
    }
  }
}

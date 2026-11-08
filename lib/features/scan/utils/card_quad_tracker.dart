import 'card_quad.dart';

/// Estabilidad temporal del quad detectado (mismo espíritu que
/// SustainedRejectionTracker: los hints y el gate de captura no deben
/// parpadear con cada frame).
///
/// Un quad cuenta como estable cuando se detecta en [stableThreshold]
/// updates consecutivos con IoU >= [iouThreshold] contra el anterior:
/// ruido del fondo (detecciones que saltan) nunca acumula racha.
class CardQuadTracker {
  CardQuadTracker({this.stableThreshold = 3, this.iouThreshold = 0.80});

  /// Detecciones consecutivas necesarias para declarar estable.
  final int stableThreshold;

  /// Solape mínimo entre detecciones consecutivas para continuar la racha.
  final double iouThreshold;

  CardQuad? _lastStable;

  int _streak = 0;

  CardQuad? _lastDetected;

  /// Último quad declarado estable (null si nunca o si se perdió).
  CardQuad? get stableQuad => _lastStable;

  /// True si la última detección acumuló racha suficiente.
  bool get isStable => _streak >= stableThreshold;

  /// Registra una detección (null = frame sin carta) y devuelve el quad
  /// estable vigente (el último que completó racha).
  CardQuad? update(CardQuad? detected) {
    if (detected == null) {
      _streak = 0;
      _lastDetected = null;
      return _lastStable;
    }
    final previous = _lastDetected;
    if (previous != null && detected.iou(previous) >= iouThreshold) {
      _streak++;
    } else {
      _streak = 1;
    }
    _lastDetected = detected;
    if (_streak >= stableThreshold) {
      _lastStable = detected;
    }
    return _lastStable;
  }

  /// Vuelve al estado inicial (inicio de sesión de escaneo).
  void reset() {
    _lastStable = null;
    _lastDetected = null;
    _streak = 0;
  }
}

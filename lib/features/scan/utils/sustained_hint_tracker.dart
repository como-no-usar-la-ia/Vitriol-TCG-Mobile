/// Detecta cuando un motivo de rechazo de frames se sostiene en el tiempo
/// (racha de rechazos consecutivos con el mismo motivo) para que el overlay
/// muestre un hint contextual estable en vez de parpadear con cada frame.
///
/// A ~3 fps de análisis, la racha default (6) equivale a ~2 segundos con el
/// mismo problema (falta de foco o de luz) antes de molestar al usuario.
class SustainedRejectionTracker {
  SustainedRejectionTracker({this.requiredStreak = 6});

  /// Rechazos consecutivos con el mismo motivo necesarios para sostener hint.
  final int requiredStreak;

  String? _reason;
  int _streak = 0;

  /// Motivo actualmente sostenido, o null si la racha no está completa.
  String? get sustainedReason => _streak >= requiredStreak ? _reason : null;

  /// Registra un frame rechazado y retorna el motivo sostenido tras él.
  String? register(String reason) {
    if (reason == _reason) {
      _streak++;
    } else {
      _reason = reason;
      _streak = 1;
    }
    return sustainedReason;
  }

  /// Un frame aceptado (o el fin de la sesión) corta la racha.
  void reset() {
    _reason = null;
    _streak = 0;
  }
}

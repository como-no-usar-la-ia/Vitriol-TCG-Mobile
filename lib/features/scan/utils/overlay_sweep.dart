import 'dart:math' as math;
import 'dart:ui' show Rect;

/// Rect del barrido de búsqueda del overlay: crece desde un núcleo
/// centrado ([startFraction] del marco guía) hasta el marco completo,
/// manteniendo SIEMPRE el aspecto del guía (proporción de carta).
///
/// [t] ∈ [0, 1]: 0 = núcleo, 1 = guía, con easeOutCubic — frena al
/// llegar a los límites antes de reiniciar el ciclo. El "frenar" real
/// sobre la carta lo pone la detección (quad); esta animación es la
/// señal constante de búsqueda mientras no la hay.
Rect sweepRect({
  required Rect guide,
  required double t,
  double startFraction = 0.12,
}) {
  final clamped = t.clamp(0.0, 1.0);
  final eased = 1 - math.pow(1 - clamped, 3).toDouble();
  final fraction = startFraction + (1 - startFraction) * eased;
  return Rect.fromCenter(
    center: guide.center,
    width: guide.width * fraction,
    height: guide.height * fraction,
  );
}

import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show Offset, Rect;

import 'card_quad.dart';

/// Resultado del alineador centrado.
class CardAlignment {
  const CardAlignment({
    required this.quad,
    required this.edgeScore,
    required this.confidence,
  });

  /// Rect axis-aligned con aspecto de carta, en píxeles de la luma analizada.
  final CardQuad quad;

  /// Energía media de gradiente por píxel de banda en el mejor candidato.
  final double edgeScore;

  /// Pico vs mediana de escalas: cuánto se destaca el borde encontrado del
  /// resto del barrido (fondo ruidoso → mediana alta → confianza baja).
  final double confidence;
}

/// Motor de detección centrado: el "recuadro que barre desde el centro y
/// frena cuando la carta está entera".
///
/// A diferencia del detector de contornos (Canny + findContours, que
/// necesita un contorno cerrado sobre fondo limpio), usa el prior fuerte
/// de la UI — la carta está más o menos centrada — y barre un rectángulo
/// con aspecto de carta desde el centro hacia afuera midiendo la energía
/// de gradiente sobre el perímetro de cada candidato: cuando el borde del
/// rect coincide con el borde de la carta los 4 lados cruzan bordes
/// fuertes y el score pica; escalas mayores caen al fondo y menores, al
/// interior liso de la carta.
///
/// Puro Dart sobre luma sub-muestreada y COMPACTA (sin stride, sin FFI):
/// corre donde el contorno no cierra — fondos con ruido, sleeves
/// brillantes, contraste bajo — y es testeable en CI sin la lib nativa.
class CardAligner {
  const CardAligner({
    this.minLongFraction = 0.40,
    this.maxLongFraction = 0.98,
    this.longSteps = 26,
    this.offsetFractions = const [
      -0.08, -0.06, -0.04, -0.02, 0.0, 0.02, 0.04, 0.06, 0.08,
    ],
    this.bandWidth = 4,
    this.minSideCoverage = 0.40,
    this.minEdgeScore = 8,
    this.minConfidence = 1.8,
  });

  /// Lado largo del candidato como fracción del lado largo del plano
  /// (rango del barrido; el lado corto sale del aspecto de carta).
  final double minLongFraction;

  final double maxLongFraction;

  /// Pasos del barrido de escala. Con 26 pasos y banda de ±4px siempre
  /// hay un candidato cuyo perímetro alcanza el borde real de la carta.
  final int longSteps;

  /// Offsets del centro candidatos, como fracción del plano. Paso 2% para
  /// que, junto con la banda perimetral, las ventanas de candidatos
  /// vecinos siempre solapen el borde real de la carta.
  final List<double> offsetFractions;

  /// Ancho de la banda perimetral (px a cada lado del borde del candidato).
  final int bandWidth;

  /// Piso de cobertura: lado más débil / lado más fuerte del candidato.
  /// Una carta cortada por el borde del frame tiene un lado sin borde
  /// fuerte y no debe lockear.
  final double minSideCoverage;

  /// Energía perimetral mínima absoluta (descarta fondos planos donde
  /// cualquier ruido ganaría por división contra mediana ~0).
  final double minEdgeScore;

  /// Confianza mínima (pico / mediana de escalas del mismo offset).
  final double minConfidence;

  /// Busca la carta centrada en la luma. [aspectTarget] es el aspecto
  /// ancho/alto de la carta EN LAS COORDENADAS del plano (7:5 si el plano
  /// es landscape — preview de sensor —, 5:7 si es portrait — fotos).
  /// null si ningún candidato supera los umbrales.
  CardAlignment? findCard(
    Uint8List luma, {
    required int width,
    required int height,
    double? aspectTarget,
  }) {
    if (width < 64 || height < 64) return null;
    final aspect = aspectTarget ?? CardQuad.cardAspectTarget;
    final grad = _gradientMagnitude(luma, width, height);
    final ii = _integralImage(grad, width, height);

    CardAlignment? best;
    for (final dx in offsetFractions) {
      for (final dy in offsetFractions) {
        final column = _bestOfColumn(
          ii,
          width: width,
          height: height,
          aspect: aspect,
          dx: dx,
          dy: dy,
        );
        if (column == null) continue;
        if (best == null || column.confidence > best.confidence) best = column;
      }
    }
    return best;
  }

  /// Mejor candidato de una columna de offset: puntúa todas las escalas,
  /// exige cobertura de lados al pico y lo valida contra la mediana.
  CardAlignment? _bestOfColumn(
    Int64List ii, {
    required int width,
    required int height,
    required double aspect,
    required double dx,
    required double dy,
  }) {
    final entries = <({Rect rect, List<double> sides, double mean})>[];
    for (var s = 0; s < longSteps; s++) {
      final t = longSteps == 1 ? 0.0 : s / (longSteps - 1);
      final longFraction =
          minLongFraction + (maxLongFraction - minLongFraction) * t;
      final rect = _candidateRect(
        width: width,
        height: height,
        aspect: aspect,
        longFraction: longFraction,
        dx: dx,
        dy: dy,
      );
      if (rect == null) continue;
      final sides = _sideScores(ii, width: width, height: height, rect: rect);
      final mean = sides.reduce((a, b) => a + b) / sides.length;
      entries.add((rect: rect, sides: sides, mean: mean));
    }
    if (entries.isEmpty) return null;

    ({Rect rect, List<double> sides, double mean})? peak;
    for (final e in entries) {
      final weakest = e.sides.reduce(math.min);
      final strongest = e.sides.reduce(math.max);
      if (strongest <= 0 || weakest / strongest < minSideCoverage) continue;
      if (e.mean < minEdgeScore) continue;
      if (peak == null || e.mean > peak.mean) peak = e;
    }
    if (peak == null) return null;

    final median = _median([for (final e in entries) e.mean]);
    final confidence = peak.mean / math.max(median, 1.0);
    if (confidence < minConfidence) return null;
    return CardAlignment(
      quad: _quadFromRect(peak.rect, width: width, height: height),
      edgeScore: peak.mean,
      confidence: confidence,
    );
  }

  /// Rect centrado en (centro + offset) con lado largo = fracción del
  /// lado largo del plano. null si no entra entero con margen: una carta
  /// cortada por el borde no tiene 4 bordes visibles.
  Rect? _candidateRect({
    required int width,
    required int height,
    required double aspect,
    required double longFraction,
    required double dx,
    required double dy,
  }) {
    final longSide = longFraction * math.max(width, height);
    final shortSide = longSide * CardQuad.cardAspectTarget;
    final (w, h) = aspect > 1 ? (longSide, shortSide) : (shortSide, longSide);
    final cx = width / 2 + dx * width;
    final cy = height / 2 + dy * height;
    final rect = Rect.fromCenter(
      center: Offset(cx, cy),
      width: w,
      height: h,
    );
    const margin = 2.0;
    if (rect.left < margin ||
        rect.top < margin ||
        rect.right > width - margin ||
        rect.bottom > height - margin) {
      return null;
    }
    return rect;
  }

  /// Energía media de gradiente de la banda de cada lado del candidato.
  List<double> _sideScores(
    Int64List ii, {
    required int width,
    required int height,
    required Rect rect,
  }) {
    final left = rect.left.round();
    final top = rect.top.round();
    final right = rect.right.round();
    final bottom = rect.bottom.round();

    double bandMean(int x0, int y0, int x1, int y1) {
      final cx0 = x0.clamp(0, width);
      final cx1 = x1.clamp(0, width);
      final cy0 = y0.clamp(0, height);
      final cy1 = y1.clamp(0, height);
      final w = cx1 - cx0;
      final h = cy1 - cy0;
      if (w <= 0 || h <= 0) return 0;
      final iiW = width + 1;
      final sum = ii[cy1 * iiW + cx1] -
          ii[cy0 * iiW + cx1] -
          ii[cy1 * iiW + cx0] +
          ii[cy0 * iiW + cx0];
      return sum / (w * h);
    }

    return [
      bandMean(left - bandWidth, top, left + bandWidth, bottom),
      bandMean(right - bandWidth, top, right + bandWidth, bottom),
      bandMean(left, top - bandWidth, right, top + bandWidth),
      bandMean(left, bottom - bandWidth, right, bottom + bandWidth),
    ];
  }

  CardQuad _quadFromRect(Rect rect, {required int width, required int height}) {
    return CardQuad(
      corners: [
        rect.topLeft,
        rect.topRight,
        rect.bottomRight,
        rect.bottomLeft,
      ],
      sourceWidth: width,
      sourceHeight: height,
    );
  }
}

// --- Funciones puras de imagen (paquete-privadas, testeables) ---

/// Magnitud de gradiente L1 (diferencias centrales), clamp a 255.
/// Bordes en 0: el marco de 1px no tiene vecinos completos.
Uint8List _gradientMagnitude(Uint8List luma, int width, int height) {
  final grad = Uint8List(width * height);
  for (var y = 1; y < height - 1; y++) {
    final row = y * width;
    final rowUp = (y - 1) * width;
    final rowDown = (y + 1) * width;
    for (var x = 1; x < width - 1; x++) {
      final gx = (luma[row + x + 1] - luma[row + x - 1]).abs();
      final gy = (luma[rowDown + x] - luma[rowUp + x]).abs();
      final g = gx + gy;
      grad[row + x] = g > 255 ? 255 : g;
    }
  }
  return grad;
}

/// Integral image con fila/columna cero: suma de cualquier rect en O(1).
/// Int64: a resolución full-res la suma acumulada supera int32.
Int64List _integralImage(Uint8List grad, int width, int height) {
  final iiW = width + 1;
  final ii = Int64List(iiW * (height + 1));
  for (var y = 0; y < height; y++) {
    var rowSum = 0;
    final row = y * width;
    for (var x = 0; x < width; x++) {
      rowSum += grad[row + x];
      ii[(y + 1) * iiW + (x + 1)] = ii[y * iiW + (x + 1)] + rowSum;
    }
  }
  return ii;
}

double _median(List<double> values) {
  final sorted = values..sort();
  final mid = sorted.length ~/ 2;
  if (sorted.length.isOdd) return sorted[mid];
  return (sorted[mid - 1] + sorted[mid]) / 2;
}

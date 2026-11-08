import 'dart:math' as math;
import 'dart:ui' show Offset, Rect;

/// Quad (4 esquinas) de la carta detectada en un frame o foto.
///
/// Los puntos viven en píxeles de la imagen fuente
/// ([sourceWidth]x[sourceHeight]); los métodos devuelven quads
/// re-expresados en otras coordenadas (sensor→display, preview→foto) sin
/// mutar esta instancia.
class CardQuad {
  CardQuad({
    required List<Offset> corners,
    required this.sourceWidth,
    required this.sourceHeight,
  })  : assert(corners.length == 4, 'un quad tiene exactamente 4 esquinas'),
        points = List.unmodifiable(corners);

  /// Esquinas tal como las devuelve el detector (orden del contorno).
  final List<Offset> points;

  final int sourceWidth;

  final int sourceHeight;

  /// Aspect real de una carta Magic (63x88mm) y rangos de aceptación.
  /// Mismos valores que el detector server-side (processor.py): lo que el
  /// mobile acepta, el OCR lo valida por construcción.
  static const double cardAspectTarget = 5.0 / 7.0;
  static const double cardAspectMin = 0.55;
  static const double cardAspectMax = 0.90;

  /// Área relativa al frame aceptable como "carta bien encuadrada".
  /// El piso descarta detecciones de detalles chicos; el techo, quads que
  /// abarcan todo el frame (fondo con bordes, no la carta).
  static const double minAreaRatio = 0.30;
  static const double maxAreaRatio = 0.98;

  /// Piso de área para RECORTAR por quad (no para validar encuadre): una
  /// carta lejana (el caso original del bug) ocupa <30% del frame y aún así
  /// el recorte pegado la normaliza — el server la rectifica con el quad.
  static const double minCropAreaRatio = 0.12;

  /// Solo el aspect es de carta (sin exigir tamaño): suficiente para
  /// recortar cuando la detección es confiable por forma.
  bool get hasCardAspect {
    final a = aspect;
    return cardAspectMin <= a && a <= cardAspectMax;
  }

  /// Sirve como base de recorte: forma de carta + área mínima de recorte.
  bool get isCropableForCard =>
      hasCardAspect &&
      minCropAreaRatio <= areaRatio &&
      areaRatio <= maxAreaRatio;

  factory CardQuad.fromPixels(
    List<List<double>> pixels, {
    required int sourceWidth,
    required int sourceHeight,
  }) {
    return CardQuad(
      corners: [
        for (final p in pixels) Offset(p[0].toDouble(), p[1].toDouble()),
      ],
      sourceWidth: sourceWidth,
      sourceHeight: sourceHeight,
    );
  }

  /// Área del polígono (shoelace), en px².
  double get area {
    var sum = 0.0;
    for (var i = 0; i < 4; i++) {
      final a = points[i];
      final b = points[(i + 1) % 4];
      sum += a.dx * b.dy - b.dx * a.dy;
    }
    return sum.abs() / 2;
  }

  /// Área relativa a la imagen fuente.
  double get areaRatio => area / (sourceWidth * sourceHeight);

  /// (ancho, alto) promedio de lados opuestos: invariante a la rotación
  /// del quad, a diferencia del bounding rect axis-aligned.
  (double, double) get averageSideLengths => quadDimensions(points);

  /// Aspect ancho/alto del quad.
  double get aspect {
    final (w, h) = averageSideLengths;
    return h <= 0 ? 0 : w / h;
  }

  Rect get boundingRect {
    final xs = points.map((p) => p.dx).toList()..sort();
    final ys = points.map((p) => p.dy).toList()..sort();
    final left = xs.first;
    final top = ys.first;
    return Rect.fromLTWH(left, top, xs.last - left, ys.last - top);
  }

  /// Encuadre válido para capturar: proporción de carta y tamaño razonable.
  bool get isValidForCard {
    final a = aspect;
    return cardAspectMin <= a && a <= cardAspectMax &&
        minAreaRatio <= areaRatio &&
        areaRatio <= maxAreaRatio;
  }

  /// Intersección-sobre-unión de los bounding rects normalizados al frame.
  ///
  /// Métrica de estabilidad temporal: dos detecciones consecutivas de la
  /// misma carta deben dar IoU alto; saltos de quad (fondo mal leído)
  /// dan IoU bajo y se descartan.
  double iou(CardQuad other) {
    final a = _normalizedRect();
    final b = other._normalizedRect();
    final intersect = a.intersect(b);
    if (intersect.isEmpty) return 0;
    return intersect.width * intersect.height /
        (a.width * a.height + b.width * b.height -
            intersect.width * intersect.height);
  }

  Rect _normalizedRect() {
    final r = boundingRect;
    return Rect.fromLTWH(
      r.left / sourceWidth,
      r.top / sourceHeight,
      r.width / sourceWidth,
      r.height / sourceHeight,
    );
  }

  /// Re-expresa el quad en otra resolución de la misma escena
  /// (ej. quad detectado en el preview → coords de la foto full-res).
  CardQuad scaleTo({required int width, required int height}) {
    if (width == sourceWidth && height == sourceHeight) return this;
    final sx = width / sourceWidth;
    final sy = height / sourceHeight;
    return CardQuad(
      corners: [for (final p in points) Offset(p.dx * sx, p.dy * sy)],
      sourceWidth: width,
      sourceHeight: height,
    );
  }

  /// Rota el quad con la misma convención de frame_encoder.dart
  /// (copyRotate con ángulo horario): mapea coords de sensor (landscape)
  /// a coords de display para frames de startImageStream.
  CardQuad rotate(int sensorOrientation) {
    final angle = sensorOrientation % 360;
    if (angle == 0) return this;
    final w = sourceWidth.toDouble();
    final h = sourceHeight.toDouble();
    List<Offset> rotated;
    switch (angle) {
      case 90:
        rotated = [
          for (final p in points) Offset(h - 1 - p.dy, p.dx),
        ];
      case 180:
        rotated = [
          for (final p in points) Offset(w - 1 - p.dx, h - 1 - p.dy),
        ];
      case 270:
        rotated = [
          for (final p in points) Offset(p.dy, w - 1 - p.dx),
        ];
      default:
        return this;
    }
    return CardQuad(
      corners: rotated,
      sourceWidth: sourceHeight,
      sourceHeight: sourceWidth,
    );
  }

  /// Serialización para el request (píxeles absolutos de la imagen enviada).
  List<List<double>> toPixelList() {
    return [
      for (final p in points) [p.dx, p.dy],
    ];
  }

  @override
  String toString() =>
      'CardQuad(${points.map((p) => '(${p.dx.toStringAsFixed(0)},'
          ' ${p.dy.toStringAsFixed(0)})').join(' ')}) '
      'aspect=${aspect.toStringAsFixed(2)} areaRatio=${areaRatio.toStringAsFixed(2)}';

  /// Center del quad (para foco/exposición sobre la carta).
  Offset get center {
    var cx = 0.0;
    var cy = 0.0;
    for (final p in points) {
      cx += p.dx;
      cy += p.dy;
    }
    return Offset(cx / 4, cy / 4);
  }

  /// Margen de seguridad en px sobre el bounding rect (el recorte gana un
  /// colchón para no perder el borde de la carta por error de detección).
  Rect boundingRectWithMargin(double marginPx) =>
      boundingRect.inflate(math.min(marginPx, boundingRect.shortestSide / 4));
}

// --- Geometría de quads: funciones puras compartidas con CardDetector ---
// Una sola implementación: el detector y el modelo deben ordenar medir
// esquinas exactamente igual o el scoring y el recorte divergen.

/// Esquinas ordenadas (TL, TR, BR, BL) por suma/diferencia de coordenadas.
(Offset, Offset, Offset, Offset) cornersTlBr(List<Offset> quad) {
  final sums = quad.map((p) => p.dx + p.dy).toList();
  final diffs = quad.map((p) => p.dy - p.dx).toList();
  int indexOfExtremum(List<double> values, bool max) {
    var best = 0;
    for (var i = 1; i < values.length; i++) {
      if (max ? values[i] > values[best] : values[i] < values[best]) {
        best = i;
      }
    }
    return best;
  }

  return (
    quad[indexOfExtremum(sums, false)], // TL: suma mínima
    quad[indexOfExtremum(diffs, false)], // TR: y-x mínimo
    quad[indexOfExtremum(sums, true)], // BR: suma máxima
    quad[indexOfExtremum(diffs, true)], // BL: y-x máximo
  );
}

/// (ancho, alto) promedio de lados opuestos: invariante a rotación.
(double, double) quadDimensions(List<Offset> quad) {
  final (tl, tr, br, bl) = cornersTlBr(quad);
  final width = ((br - bl).distance + (tr - tl).distance) / 2;
  final height = ((tr - br).distance + (tl - bl).distance) / 2;
  return (width, height);
}

/// Área del polígono (shoelace).
double quadArea(List<Offset> quad) {
  var sum = 0.0;
  for (var i = 0; i < quad.length; i++) {
    final a = quad[i];
    final b = quad[(i + 1) % quad.length];
    sum += a.dx * b.dy - b.dx * a.dy;
  }
  return sum.abs() / 2;
}

/// Convexidad por signo consistente del cross product de vértices
/// consecutivos (requiere orden perimetral).
bool isConvexQuad(List<Offset> quad) {
  final crosses = <double>[];
  for (var i = 0; i < 4; i++) {
    final a = quad[i];
    final b = quad[(i + 1) % 4];
    final c = quad[(i + 2) % 4];
    final v1 = b - a;
    final v2 = c - b;
    crosses.add(v1.dx * v2.dy - v1.dy * v2.dx);
  }
  return crosses.every((cr) => cr > 0) || crosses.every((cr) => cr < 0);
}

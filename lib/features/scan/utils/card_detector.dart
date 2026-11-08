import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show Offset;

import 'package:opencv_dart/opencv_dart.dart' as cv;

import 'card_quad.dart';

/// Epsilon relativo del approxPolyDP (2% del perímetro, igual que server).
const double _contourApproxEpsilon = 0.02;

/// Cota de error de aspect para aceptar un contorno como carta (~±35%
/// alrededor de 5:7). Recorta candidatos claramente alargados/cuadrados
/// antes del scoring fino.
const double _maxAspectError = 0.35;

/// Detector del contorno de la carta sobre luminancia.
///
/// Pipeline espejo del server-side (processor.py): Canny → findContours →
/// approxPolyDP → score área·cercanía-al-aspect. Si el mobile acepta el
/// encuadre con estas reglas, el `card_quad` que envía pasa la validación
/// del OCR por construcción.
///
/// Entradas con datos planos (bytes del plano Y o de la imagen), nunca
/// CameraImage → testeable sintético, mismo patrón que frame_quality.dart
/// y frame_encoder.dart.
class CardDetector {
  const CardDetector({
    this.cannyLowThreshold = 50,
    this.cannyHighThreshold = 150,
    this.maxAnalysisWidth = 320,
    this.minContourAreaRatio = 0.10,
  });

  final double cannyLowThreshold;

  final double cannyHighThreshold;

  /// Ancho de análisis: el plano se sub-muestrea hasta acá antes de Canny.
  /// Suficiente para un rectángulo de 4 bordes; mucho más barato que full.
  final int maxAnalysisWidth;

  /// Piso de contorno (fracción del área analizada) para descartar ruido.
  final double minContourAreaRatio;

  /// Detecta sobre el plano Y de un frame del stream.
  ///
  /// [bytesPerRow] puede incluir padding del device (stride): se respeta
  /// al muestrear. El quad vuelve en píxeles del frame completo
  /// ([width]x[height]), listo para rotar con sensorOrientation.
  CardQuad? detectFromYPlane(
    Uint8List yPlane, {
    required int width,
    required int height,
    int bytesPerRow = 0,
  }) {
    final stride = bytesPerRow == 0 ? width : bytesPerRow;
    final step = math.max(1, width ~/ maxAnalysisWidth);
    final outW = width ~/ step;
    final outH = height ~/ step;
    if (outW < 16 || outH < 16) return null;

    final sampled = Uint8List(outW * outH);
    var i = 0;
    for (var y = 0; y < outH; y++) {
      final rowBase = y * step * stride;
      for (var x = 0; x < outW; x++) {
        sampled[i++] = yPlane[rowBase + x * step];
      }
    }
    return _detectOnLuma(sampled, width: outW, height: outH)
        ?.scaleTo(width: width, height: height);
  }

  /// Detecta sobre los bytes de una imagen (foto de takePicture / galería).
  ///
  /// El decode a luminancia lo hace OpenCV nativo (más rápido que el
  /// decodeImage de package:image sobre fotos 4K).
  CardQuad? detectFromImageBytes(Uint8List imageBytes) {
    final gray = cv.imdecode(imageBytes, cv.IMREAD_GRAYSCALE);
    try {
      if (gray.cols < 16 || gray.rows < 16) return null;
      // .data es una view sobre memoria nativa: copiar antes de dispose.
      final luma = Uint8List.fromList(gray.data);
      return _detectOnLuma(luma, width: gray.cols, height: gray.rows);
    } finally {
      gray.dispose();
    }
  }

  /// Núcleo sobre luma compacta (sin stride): mejor quad de carta o null.
  CardQuad? _detectOnLuma(Uint8List luma, {required int width, required int height}) {
    final src = cv.Mat.fromList(height, width, cv.MatType.CV_8UC1, luma);
    try {
      final quad = _findCardQuad(src, width * height);
      if (quad == null) return null;
      return CardQuad(
        corners: quad,
        sourceWidth: width,
        sourceHeight: height,
      );
    } finally {
      src.dispose();
    }
  }

  List<Offset>? _findCardQuad(cv.Mat luma, int imageArea) {
    final blurred = cv.gaussianBlur(luma, (5, 5), 0);
    final edges = cv.canny(blurred, cannyLowThreshold, cannyHighThreshold);
    final kernel = cv.getStructuringElement(cv.MORPH_RECT, (3, 3));
    final dilated = cv.dilate(edges, kernel);
    try {
      final (contours, _) = cv.findContours(
        dilated,
        cv.RETR_EXTERNAL,
        cv.CHAIN_APPROX_SIMPLE,
      );
      return _bestCardContour(contours, imageArea);
    } finally {
      blurred.dispose();
      edges.dispose();
      kernel.dispose();
      dilated.dispose();
    }
  }

  /// Mejor contorno por score = área relativa × (1 - error de aspect).
  List<Offset>? _bestCardContour(cv.Contours contours, int imageArea) {
    List<Offset>? best;
    var bestScore = 0.0;
    for (var i = 0; i < contours.length; i++) {
      final contour = contours[i];
      if (cv.contourArea(contour) < imageArea * minContourAreaRatio) {
        continue;
      }
      final peri = cv.arcLength(contour, true);
      final approx = cv.approxPolyDP(
        contour,
        _contourApproxEpsilon * peri,
        true,
      );
      if (approx.length < 4 || approx.length > 6) continue;

      final quad = _quadFromApprox(approx);
      if (quad == null) continue;
      final (quadW, quadH) = quadDimensions(quad);
      if (quadH <= 0) continue;
      final aspect = quadW / quadH;
      final areaRatio = quadArea(quad) / imageArea;
      if (areaRatio < CardQuad.minAreaRatio) continue;

      final aspectError = (aspect - CardQuad.cardAspectTarget).abs() /
          CardQuad.cardAspectTarget;
      if (aspectError > _maxAspectError) continue;
      final score = areaRatio * (1 - aspectError);
      if (score > bestScore) {
        bestScore = score;
        best = quad;
      }
    }
    return best;
  }

  /// Cuadrilátero en orden perimetral desde el polígono aproximado.
  ///
  /// 4 vértices: directo si es convexo; 5-6: minAreaRect del approx
  /// (cartas con bordes levemente curvados que no cierran en 4).
  List<Offset>? _quadFromApprox(cv.VecPoint approx) {
    if (approx.length == 4) {
      final pts = [
        for (var i = 0; i < 4; i++) Offset(approx[i].x.toDouble(), approx[i].y.toDouble()),
      ];
      return isConvexQuad(pts) ? pts : null;
    }
    final rect = cv.minAreaRect(approx);
    final box = cv.boxPoints(rect);
    final pts = [
      for (var i = 0; i < box.length; i++) Offset(box[i].x, box[i].y),
    ];
    return pts;
  }
}

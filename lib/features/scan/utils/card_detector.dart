import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show Offset;

import 'package:opencv_dart/opencv_dart.dart' as cv;

import 'card_aligner.dart';
import 'card_quad.dart';

/// Epsilon relativo del approxPolyDP (2% del perímetro, igual que server).
const double _contourApproxEpsilon = 0.02;

/// Resultado de una detección con telemetría de diagnóstico.
///
/// [quad] es el MEJOR candidato encontrado aunque no sirva para recortar:
/// el modo debug lo pinta igual para ver qué "ve" el detector. Los flags
/// separan dos decisiones: [cropable] (sirve como base de recorte) y
/// [validForCapture] (encuadre bueno: área suficiente para el gate UX).
class CardDetection {
  const CardDetection({
    required this.quad,
    required this.rejectionReason,
    required this.areaRatio,
    required this.aspect,
    required this.contoursSeen,
    required this.candidatesSeen,
    this.method = 'contour',
    this.imageWidth = 0,
    this.imageHeight = 0,
  });

  /// Mejor contorno candidato en coords de la imagen analizada, o null.
  final CardQuad? quad;

  /// null si el quad es recortable; si no, el motivo:
  /// 'no_contour' | 'aspect_out_of_range' | 'area_too_small' | 'area_too_large'.
  final String? rejectionReason;

  final double areaRatio;

  final double aspect;

  /// Contornos totales encontrados por Canny (antes de filtrar).
  final int contoursSeen;

  /// Contornos que pasaron forma (área de ruido + 4-6 vértices + convexos).
  final int candidatesSeen;

  /// Cómo se encontró: 'contour' (Canny+findContours), 'align' (barrido
  /// centrado del CardAligner) o 'none' (sin candidato alguno).
  final String method;

  /// Dimensiones de la imagen analizada (para re-expresar quads de otras
  /// fuentes en estos píxeles, ej. el lock del analyzer sobre el JPEG).
  /// 0 cuando la detección no vino de una imagen (planos de preview).
  final int imageWidth;

  final int imageHeight;

  /// La decisión vive en [rejectionReason] (gate orientación-aware del
  /// plano analizado): re-chequear contra las constantes display de
  /// CardQuad rechazaría quads de sensor landscape perfectos.
  bool get cropable => quad != null && rejectionReason == null;

  bool get validForCapture =>
      quad != null &&
      rejectionReason == null &&
      CardQuad.minAreaRatio <= areaRatio &&
      areaRatio <= CardQuad.maxAreaRatio;
}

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
    this.aligner = const CardAligner(),
  });

  final double cannyLowThreshold;

  final double cannyHighThreshold;

  /// Ancho de análisis: el plano se sub-muestrea hasta acá antes de Canny.
  /// Suficiente para un rectángulo de 4 bordes; mucho más barato que full.
  final int maxAnalysisWidth;

  /// Piso de contorno (fracción del área analizada) para descartar ruido.
  final double minContourAreaRatio;

  /// Motor centrado de respaldo cuando el contorno no cierra.
  final CardAligner aligner;

  /// Detecta sobre el plano Y de un frame del stream (resultado recortable
  /// o null). Para telemetría usar [detectFromYPlaneDetailed].
  CardQuad? detectFromYPlane(
    Uint8List yPlane, {
    required int width,
    required int height,
    int bytesPerRow = 0,
  }) {
    final detection = detectFromYPlaneDetailed(
      yPlane,
      width: width,
      height: height,
      bytesPerRow: bytesPerRow,
    );
    return detection.cropable ? detection.quad : null;
  }

  /// Igual que [detectFromYPlane] con telemetría completa (modo debug).
  CardDetection detectFromYPlaneDetailed(
    Uint8List yPlane, {
    required int width,
    required int height,
    int bytesPerRow = 0,
  }) {
    final stride = bytesPerRow == 0 ? width : bytesPerRow;
    final step = math.max(1, width ~/ maxAnalysisWidth);
    final outW = width ~/ step;
    final outH = height ~/ step;
    if (outW < 16 || outH < 16) {
      return const CardDetection(
        quad: null,
        rejectionReason: 'no_contour',
        areaRatio: 0,
        aspect: 0,
        contoursSeen: 0,
        candidatesSeen: 0,
        method: 'none',
      );
    }

    final sampled = Uint8List(outW * outH);
    var i = 0;
    for (var y = 0; y < outH; y++) {
      final rowBase = y * step * stride;
      for (var x = 0; x < outW; x++) {
        sampled[i++] = yPlane[rowBase + x * step];
      }
    }
    return _detectOnLuma(sampled, width: outW, height: outH)
        .scaleTo(width: width, height: height);
  }

  /// Detecta sobre los bytes de una imagen (foto de takePicture / galería)
  /// con telemetría: el quad (si existe) vive en las coords EXACTAS de la
  /// imagen ([CardDetection.imageWidth/Height] = sus dimensiones).
  ///
  /// El decode a luminancia lo hace OpenCV nativo (más rápido que el
  /// decodeImage de package:image sobre fotos 4K).
  CardDetection detectFromImageBytesDetailed(Uint8List imageBytes) {
    final gray = cv.imdecode(imageBytes, cv.IMREAD_GRAYSCALE);
    try {
      if (gray.cols < 16 || gray.rows < 16) {
        return const CardDetection(
          quad: null,
          rejectionReason: 'no_contour',
          areaRatio: 0,
          aspect: 0,
          contoursSeen: 0,
          candidatesSeen: 0,
          method: 'none',
        );
      }
      // .data es una view sobre memoria nativa: copiar antes de dispose.
      final luma = Uint8List.fromList(gray.data);
      final detection =
          _detectOnLuma(luma, width: gray.cols, height: gray.rows);
      return CardDetection(
        quad: detection.quad,
        rejectionReason: detection.rejectionReason,
        areaRatio: detection.areaRatio,
        aspect: detection.aspect,
        contoursSeen: detection.contoursSeen,
        candidatesSeen: detection.candidatesSeen,
        method: detection.method,
        imageWidth: gray.cols,
        imageHeight: gray.rows,
      );
    } finally {
      gray.dispose();
    }
  }

  /// Wrapper histórico: solo el quad recortable o null.
  CardQuad? detectFromImageBytes(Uint8List imageBytes) {
    final detection = detectFromImageBytesDetailed(imageBytes);
    return detection.cropable ? detection.quad : null;
  }

  /// Núcleo sobre luma compacta (sin stride): contorno primero, y si no
  /// cerró, barrido centrado del alineador (mismo quad, method='align').
  CardDetection _detectOnLuma(
    Uint8List luma, {
    required int width,
    required int height,
  }) {
    final src = cv.Mat.fromList(height, width, cv.MatType.CV_8UC1, luma);
    try {
      final detection = _findCardQuad(src, width: width, height: height);
      if (detection.cropable) return detection;
      final aligned = _alignCardFallback(luma, width: width, height: height);
      if (aligned == null) return detection;
      final quad = aligned.quad.scaleTo(width: width, height: height);
      final (aspectMin, aspectMax, _) = _aspectGateFor(width, height);
      return CardDetection(
        quad: quad,
        rejectionReason: _rejectionReasonOf(quad, aspectMin, aspectMax),
        areaRatio: quad.areaRatio,
        aspect: quad.aspect,
        contoursSeen: detection.contoursSeen,
        candidatesSeen: detection.candidatesSeen,
        method: 'align',
      );
    } finally {
      src.dispose();
    }
  }

  /// Fallback centrado: el barrido no necesita la resolución del contorno,
  /// corre sobre la luma sub-muestreada al ancho de análisis.
  CardAlignment? _alignCardFallback(
    Uint8List luma, {
    required int width,
    required int height,
  }) {
    final (_, _, aspectTarget) = _aspectGateFor(width, height);
    final (small, smallW, smallH) = _compactSample(
      luma,
      width: width,
      height: height,
    );
    return aligner.findCard(
      small,
      width: smallW,
      height: smallH,
      aspectTarget: aspectTarget,
    );
  }

  /// Copia compacta sub-muestreada hasta el ancho de análisis (la entrada
  /// de fotos es full-res; el barrido centrado no necesita más que 4
  /// bordes rectos).
  (Uint8List, int, int) _compactSample(
    Uint8List luma, {
    required int width,
    required int height,
  }) {
    final step = math.max(1, width ~/ maxAnalysisWidth);
    if (step == 1) return (luma, width, height);
    final outW = width ~/ step;
    final outH = height ~/ step;
    final out = Uint8List(outW * outH);
    var i = 0;
    for (var y = 0; y < outH; y++) {
      final rowBase = y * step * width;
      for (var x = 0; x < outW; x++) {
        out[i++] = luma[rowBase + x * step];
      }
    }
    return (out, outW, outH);
  }

  CardDetection _findCardQuad(
    cv.Mat luma, {
    required int width,
    required int height,
  }) {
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
      return _bestCardDetection(contours, width: width, height: height);
    } finally {
      blurred.dispose();
      edges.dispose();
      kernel.dispose();
      dilated.dispose();
    }
  }

  /// Puerta de aspect en las coordenadas del plano analizado. El display
  /// es portrait: en un plano landscape (frame de sensor) la carta de pie
  /// se ve acostada (7:5). Calibrar siempre a 5:7 hacía imposible el lock
  /// del preview aunque la carta estuviera perfecta.
  ///
  /// (min, max, target) del aspect ancho/alto PARA ESE PLANO.
  static (double, double, double) _aspectGateFor(int width, int height) {
    return width > height
        ? (
            1 / CardQuad.cardAspectMax,
            1 / CardQuad.cardAspectMin,
            1 / CardQuad.cardAspectTarget,
          )
        : (
            CardQuad.cardAspectMin,
            CardQuad.cardAspectMax,
            CardQuad.cardAspectTarget,
          );
  }

  /// Mejor contorno por score = área relativa × (1 - error de aspect),
  /// con el error de aspect clamped a 0 (un contorno de forma imposible no
  /// puntúa). El gate de área/aspect NO descarta el candidato: se reporta
  /// como rejectionReason para que el debug muestre qué vio y por qué no
  /// sirve (una carta lejana queda visible como 'area_too_small' en vez de
  /// desaparecer sin explicación).
  CardDetection _bestCardDetection(
    cv.Contours contours, {
    required int width,
    required int height,
  }) {
    final imageArea = width * height;
    final (aspectMin, aspectMax, aspectTarget) = _aspectGateFor(width, height);
    List<Offset>? bestPoints;
    var bestScore = -1.0;
    var candidates = 0;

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
      candidates++;

      final aspect = quadW / quadH;
      final areaRatio = quadArea(quad) / imageArea;
      final aspectError = (aspect - aspectTarget).abs() / aspectTarget;
      final score = areaRatio * math.max(0.0, 1 - aspectError);
      if (score > bestScore) {
        bestScore = score;
        bestPoints = quad;
      }
    }

    if (bestPoints == null) {
      return CardDetection(
        quad: null,
        rejectionReason: 'no_contour',
        areaRatio: 0,
        aspect: 0,
        contoursSeen: contours.length,
        candidatesSeen: candidates,
        method: 'none',
      );
    }

    final quad = CardQuad(
      corners: bestPoints,
      sourceWidth: width,
      sourceHeight: height,
    );
    final aspect = quad.aspect;
    final areaRatio = quad.areaRatio;
    return CardDetection(
      quad: quad,
      rejectionReason: _rejectionReasonOf(quad, aspectMin, aspectMax),
      areaRatio: areaRatio,
      aspect: aspect,
      contoursSeen: contours.length,
      candidatesSeen: candidates,
    );
  }

  /// Motivo por el que el mejor candidato no sirve para recortar.
  static String? _rejectionReasonOf(
    CardQuad quad,
    double aspectMin,
    double aspectMax,
  ) {
    final a = quad.aspect;
    final aspectOk = aspectMin <= a && a <= aspectMax;
    if (!aspectOk) return 'aspect_out_of_range';
    if (quad.areaRatio < CardQuad.minCropAreaRatio) return 'area_too_small';
    if (quad.areaRatio > CardQuad.maxAreaRatio) return 'area_too_large';
    return null;
  }

  /// Cuadrilátero en orden perimetral desde el polígono aproximado.
  ///
  /// 4 vértices: directo si es convexo; 5-6: minAreaRect del approx
  /// (cartas con bordes levemente curvados que no cierran en 4).
  List<Offset>? _quadFromApprox(cv.VecPoint approx) {
    if (approx.length == 4) {
      final pts = [
        for (var i = 0; i < 4; i++)
          Offset(approx[i].x.toDouble(), approx[i].y.toDouble()),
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

/// Extensión de diagnóstico: re-expresa la detección en otra resolución
/// conservando la telemetría.
extension CardDetectionScale on CardDetection {
  CardDetection scaleTo({required int width, required int height}) {
    return CardDetection(
      quad: quad?.scaleTo(width: width, height: height),
      rejectionReason: rejectionReason,
      areaRatio: areaRatio,
      aspect: aspect,
      contoursSeen: contoursSeen,
      candidatesSeen: candidatesSeen,
      method: method,
    );
  }
}

/// Quad para recortar la imagen analizada en [detection]: el detectado, o
/// si la detección falló, el LOCK del analyzer del preview ([displayLock])
/// re-expresado en los píxeles de esa imagen.
///
/// El lock vive en coords display (el analyzer ya aplicó la misma rotación
/// del encoder), así que el único transform necesario es escalar a las
/// dimensiones de la imagen — con esto el modo stream no depende de que la
/// detección cierre DOS veces sobre la misma escena (preview + JPEG):
/// si el recuadro está verde, el frame viaja.
CardQuad? quadForImage(CardDetection detection, CardQuad? displayLock) {
  final detected = detection.quad;
  if (detected != null && detected.isCropableForCard) return detected;
  if (detection.imageWidth <= 0 || detection.imageHeight <= 0) return null;
  if (displayLock == null || !displayLock.isCropableForCard) return null;
  return displayLock.scaleTo(
    width: detection.imageWidth,
    height: detection.imageHeight,
  );
}

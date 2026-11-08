import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' show Offset, Rect;
import 'package:image/image.dart' as img;

import 'card_quad.dart';

/// Resultado del recorte: JPEG listo para el OCR + quad re-expresado en
/// píxeles de la imagen recortada (lo que el contrato card_quad espera).
///
/// [quad] es null cuando no hubo detección (fallback al recorte fijo): el
/// OCR usará su detección propia server-side.
class CardCropResult {
  const CardCropResult({required this.jpeg, this.quad});

  final Uint8List jpeg;

  final CardQuad? quad;
}

/// Recorta la región de la carta de la imagen.
///
/// Con [quad] (detección on-device): recorta el bounding del quad con un
/// margen de seguridad y devuelve el quad re-expresado en coordenadas del
/// recorte, para que el server rectifique la perspectiva con
/// warpPerspective. Acepta cartas lejanas (área ≥ minCropAreaRatio): el
/// recorte pegado las normaliza igual.
///
/// Sin quad: recorte fijo centrado (80% del ancho, ratio 5:7) — el
/// comportamiento histórico, backward compatible con galería y cualquier
/// fallo de detección.
CardCropResult cropToCardRegionWithQuad(Uint8List bytes, {CardQuad? quad}) {
  final src = img.decodeImage(bytes);
  if (src == null) {
    return CardCropResult(jpeg: bytes, quad: quad);
  }

  if (quad == null || !quad.isCropableForCard) {
    return CardCropResult(jpeg: _encodeJpg(_fixedCrop(src)));
  }

  // Margen del 2% del lado menor del quad: colchón para error de
  // detección sin incorporar fondo que dispare falsos contornos.
  final marginPx = quad.boundingRect.shortestSide * 0.02;
  final cropRect = _clampRect(
    quad.boundingRectWithMargin(marginPx),
    src.width,
    src.height,
  );
  final cropped = img.copyCrop(
    src,
    x: cropRect.left.round(),
    y: cropRect.top.round(),
    width: cropRect.width.round(),
    height: cropRect.height.round(),
  );
  return CardCropResult(
    jpeg: _encodeJpg(cropped),
    quad: _shiftQuad(
      quad,
      cropRect.left,
      cropRect.top,
      cropped.width,
      cropped.height,
    ),
  );
}

/// Wrapper de compatibilidad: solo el JPEG (callers que ignoran el quad).
Uint8List cropToCardRegion(Uint8List bytes) =>
    cropToCardRegionWithQuad(bytes).jpeg;

/// El quad enviado al server vive en píxeles del JPEG recortado:
/// desplazar los puntos por el origen del recorte.
CardQuad _shiftQuad(
  CardQuad quad,
  double offsetX,
  double offsetY,
  int newWidth,
  int newHeight,
) {
  return CardQuad(
    corners: [
      for (final p in quad.points) Offset(p.dx - offsetX, p.dy - offsetY),
    ],
    sourceWidth: newWidth,
    sourceHeight: newHeight,
  );
}

img.Image _fixedCrop(img.Image src) {
  final cropW = (src.width * 0.80).round();
  final cropH = min((cropW * 1.4).round(), (src.height * 0.95).round());
  final x = ((src.width - cropW) / 2).round();
  final y = ((src.height - cropH) / 2).round().clamp(0, src.height - cropH);
  return img.copyCrop(src, x: x, y: y, width: cropW, height: cropH);
}

Uint8List _encodeJpg(img.Image image) =>
    Uint8List.fromList(img.encodeJpg(image, quality: 90));

Rect _clampRect(Rect rect, int width, int height) {
  final left = rect.left.clamp(0, width - 1).toDouble();
  final top = rect.top.clamp(0, height - 1).toDouble();
  final right = rect.right.clamp(left + 1, width.toDouble());
  final bottom = rect.bottom.clamp(top + 1, height.toDouble());
  return Rect.fromLTRB(left, top, right, bottom);
}

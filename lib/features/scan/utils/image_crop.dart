import 'dart:math';
import 'dart:typed_data';
import 'package:image/image.dart' as img;

/// Recorta la región de la carta del centro de la imagen.
/// Usa el mismo ratio 5:7 y ancho (80%) que el overlay visual, centrado.
Uint8List cropToCardRegion(Uint8List bytes) {
  final src = img.decodeImage(bytes);
  if (src == null) return bytes;

  final cropW = (src.width * 0.80).round();
  final cropH = min((cropW * 1.4).round(), (src.height * 0.95).round());
  final x = ((src.width - cropW) / 2).round();
  final y = ((src.height - cropH) / 2).round().clamp(0, src.height - cropH);

  final cropped = img.copyCrop(src, x: x, y: y, width: cropW, height: cropH);
  return Uint8List.fromList(img.encodeJpg(cropped, quality: 90));
}

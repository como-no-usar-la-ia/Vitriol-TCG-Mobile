import 'dart:typed_data';

/// Evaluador de calidad de frames del preview sobre el plano Y (luminancia).
///
/// Funciones puras y testeables con datos planos (mismo patrón que
/// frame_encoder.dart: el plugin no permite construir CameraImage sintéticos).
/// StreamScanner delega acá el filtro barato previo al OCR.
///
/// Umbral de nitidez: la varianza del Laplaciano NO es invariante a la
/// escala — el corpus se calibró sobre fotos de ~1728 px de ancho, pero los
/// frames de `startImageStream` llegan a la resolución del preview (menor).
/// Sin corrección, el umbral fijo del corpus rechazaba el 100% de los
/// frames legibles (VIT-107: medían 22-25 contra 120).

/// Umbral base de nitidez, calibrado con la franja del nombre de las fotos
/// del corpus (~1728x2419 px). Única fuente compartida por StreamScanner y
/// frame_quality.
const double defaultSharpnessThreshold = 120.0;

/// Ancho de calibración del [defaultSharpnessThreshold] (px de las fotos del
/// corpus). Si se recalibra con otra fuente, actualizar acá.
const double sharpnessCalibrationWidth = 1728;

/// Piso del umbral escalado: en previews muy chicos la corrección cuadrática
/// tendería a 0 y dejaría pasar ruido de sensor/compresión como "nítido".
const double minSharpnessThreshold = 6.0;

/// Fracción superior del frame que ocupa la franja del nombre de la carta.
const double nameBandFraction = 0.13;

/// Brillo medio aceptable del plano Y (fuera de rango: frame en negro o
/// quemado). Invariante a la escala: no necesita corrección.
const double minFrameBrightness = 40;
const double maxFrameBrightness = 235;

/// Alto en px de la franja del nombre sobre el frame.
int nameBandHeight(int frameHeight) => (frameHeight * nameBandFraction).round();

/// Umbral de nitidez escalado a la resolución del frame.
///
/// Regla estándar de corrección por escala (s²): threshold(W) =
/// base * (W/W_cal)². Nunca exige más que el umbral base (frames más anchos
/// que el corpus) ni menos que [minSharpnessThreshold].
///
/// La constante base se recalibra con los logs de sesión (developer.log en
/// session_timeout): si los frames legibles de un device miden por debajo
/// del umbral escalado, ajustar [minSharpnessThreshold] o el valor base.
double normalizedSharpnessThreshold({
  required double baseThreshold,
  required int frameWidth,
}) {
  final scale = frameWidth / sharpnessCalibrationWidth;
  return (baseThreshold * scale * scale).clamp(minSharpnessThreshold, baseThreshold);
}

/// Brillo medio del plano Y, muestreando 1 de cada 16 px para no bloquear el
/// UI thread. [bytesPerRow] puede incluir padding del device (stride).
double averageBrightness(
  Uint8List yPlane,
  int width,
  int height,
  int bytesPerRow,
) {
  var sum = 0;
  var n = 0;
  for (var y = 0; y < height; y += 4) {
    final rowBase = y * bytesPerRow;
    for (var x = 0; x < width; x += 4) {
      sum += yPlane[rowBase + x];
      n++;
    }
  }
  return n == 0 ? 0 : sum / n;
}

/// Varianza de la respuesta Laplaciana (convolución 3x3 clásica) sobre la
/// franja del nombre. Alta varianza = bordes nítidos = texto legible.
/// En frames >= 2000 px (streams 4K) muestrea columnas alternas: el kernel
/// sigue leyendo vecinos a distancia 1 (sin aliasing de fase) y la varianza
/// se acumula en streaming (sumas, sin lista de respuestas).
double laplacianVariance(
  Uint8List yPlane,
  int width,
  int cropHeight,
  int bytesPerRow,
) {
  if (cropHeight < 4 || width < 4) return 0;
  final step = width >= 2000 ? 2 : 1;
  var sum = 0.0;
  var sumSq = 0.0;
  var n = 0;
  for (var y = 1; y < cropHeight - 1; y++) {
    final rowBase = y * bytesPerRow;
    final upBase = rowBase - bytesPerRow;
    final dnBase = rowBase + bytesPerRow;
    for (var x = 1; x < width - 1; x += step) {
      final c = yPlane[rowBase + x];
      final r = 4 * c -
          yPlane[upBase + x] -
          yPlane[dnBase + x] -
          yPlane[rowBase + x - 1] -
          yPlane[rowBase + x + 1];
      sum += r;
      sumSq += r * r;
      n++;
    }
  }
  if (n == 0) return 0;
  final mean = sum / n;
  return sumSq / n - mean * mean;
}

/// Resultado del filtro de calidad sobre un frame.
class FrameQuality {
  const FrameQuality({
    required this.brightness,
    required this.sharpness,
    required this.effectiveThreshold,
    this.rejectionReason,
  });

  final double brightness;

  /// Varianza del Laplaciano medida sobre la franja del nombre.
  final double sharpness;

  /// Umbral de nitidez ya escalado a la resolución del frame.
  final double effectiveThreshold;

  /// null = frame aceptado; 'brightness' | 'sharpness' = motivo de descarte.
  final String? rejectionReason;

  bool get accepted => rejectionReason == null;
}

/// Filtro completo de calidad: brillo primero (barato), nitidez después
/// (umbral ya normalizado por resolución).
///
/// Nota de orientación: en Android los frames del stream llegan en
/// orientación de sensor (landscape); la franja superior mide entonces una
/// franja lateral de la escena. Sirve igual como proxy de foco (el AF es
/// global por frame) y los logs de sesión registran el valor real medido
/// para recalibrar.
FrameQuality evaluateFrameQuality({
  required Uint8List yPlane,
  required int width,
  required int height,
  required int bytesPerRow,
  double baseSharpnessThreshold = defaultSharpnessThreshold,
}) {
  final brightness = averageBrightness(yPlane, width, height, bytesPerRow);
  if (brightness < minFrameBrightness || brightness > maxFrameBrightness) {
    return FrameQuality(
      brightness: brightness,
      sharpness: 0,
      effectiveThreshold: 0,
      rejectionReason: 'brightness',
    );
  }
  final threshold = normalizedSharpnessThreshold(
    baseThreshold: baseSharpnessThreshold,
    frameWidth: width,
  );
  final sharpness = laplacianVariance(
    yPlane,
    width,
    nameBandHeight(height),
    bytesPerRow,
  );
  return FrameQuality(
    brightness: brightness,
    sharpness: sharpness,
    effectiveThreshold: threshold,
    rejectionReason: sharpness < threshold ? 'sharpness' : null,
  );
}

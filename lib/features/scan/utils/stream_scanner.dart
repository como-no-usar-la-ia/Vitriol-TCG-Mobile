import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';

/// StreamScanner: escaneo continuo multi-frame para el loop cerrado.
///
/// Reemplaza la captura única (takePicture) por un agente de stream:
/// - Analiza cada frame del preview en vivo (throttled, ~3 fps de análisis).
/// - Descarta frames con nitidez insuficiente (varianza del Laplaciano sobre
///   el crop del nombre; umbral calibrado con las fotos del corpus).
/// - Acumula lecturas OCR válidas; con N lecturas (default 3) resuelve por
///   voto mayoritario sobre el match top-1 del léxico (server-side).
/// - Auto-captura cuando hay consenso: la app ya no espera que el usuario
///   decida si la foto salió bien.
///
/// El OCR no corre en el frame: solo el filtro barato de calidad (blur
/// score + brillo). Las lecturas OCR salen de llamadas al /ocr/extract con
/// la imagen del frame recortada (cropToCardRegion), así el matcher del
/// server ve exactamente lo que el usuario ve en el overlay.
class StreamScanner {
  StreamScanner({
    required this.onConsensus,
    required this.onFrameRejected,
    this.onFrameAccepted,
    this.minFrames = 3,
    this.sharpnessThreshold = 120.0,
    this.analysisInterval = const Duration(milliseconds: 350),
    this.maxSessionMs = 15000,
  });

  /// Consenso alcanzado: display name ganador, score promedio y lecturas.
  final void Function(String displayName, double score, List<String> readings) onConsensus;

  /// Telemetría de descarte (debug + calibración de umbral).
  final void Function(String reason, double value) onFrameRejected;

  /// Frame que pasó el filtro de calidad: el host lo codifica, llama a
  /// /ocr/extract y devuelve la lectura via submitReading().
  final Future<void> Function(CameraImage frame)? onFrameAccepted;

  /// Lecturas necesarias para votar.
  final int minFrames;

  /// Varianza del Laplaciano mínima para aceptar el frame.
  final double sharpnessThreshold;

  /// Cada cuánto se analiza un frame del stream.
  final Duration analysisInterval;

  /// Tiempo máximo de sesión antes de rendirse (fallback a flujo manual).
  final int maxSessionMs;

  CameraController? _controller;
  // camera 0.11: startImageStream devuelve Future<void> (no hay
  // StreamSubscription que retener); el estado vive en este flag y el
  // controller se detiene con stopImageStream().
  bool _running = false;
  DateTime _lastAnalysis = DateTime.fromMillisecondsSinceEpoch(0);
  final List<_Reading> _readings = [];
  Timer? _sessionTimer;
  bool _resolved = false;
  bool _processing = false;
  int _framesSeen = 0;
  int _framesAnalyzed = 0;
  int _framesRejected = 0;

  bool get isRunning => _running;

  /// Métricas de la sesión (para el overlay y la calibración).
  Map<String, dynamic> get stats => {
        'frames_seen': _framesSeen,
        'frames_analyzed': _framesAnalyzed,
        'frames_rejected': _framesRejected,
        'readings': _readings.length,
      };

  /// Arranca la sesión de escaneo continuo sobre un controller ya
  /// inicializado. Fire-and-forget: los errores se loguean y degradan a
  /// _giveUp() sin bloquear la UI.
  void start(CameraController controller) {
    unawaited(_start(controller));
  }

  Future<void> _start(CameraController controller) async {
    if (_running) return;
    _controller = controller;
    _readings.clear();
    _resolved = false;
    _framesSeen = 0;
    _framesAnalyzed = 0;
    _framesRejected = 0;
    _sessionTimer = Timer(Duration(milliseconds: maxSessionMs), _giveUp);
    _running = true;
    try {
      await controller.startImageStream(_onFrame);
    } catch (e) {
      debugPrint('[StreamScanner] startImageStream falló: $e');
      _giveUp();
    }
  }

  void stop() {
    // Marcar resuelto acá también: una respuesta OCR en vuelo no debe
    // disparar consenso después de que la sesión ya se cerró (consenso,
    // timeout o apagado manual del modo stream).
    _resolved = true;
    _sessionTimer?.cancel();
    _sessionTimer = null;
    _running = false;
    // startImageStream toma el control del controller; hay que detenerlo
    // explícitamente para volver al modo takePicture.
    _controller?.stopImageStream().catchError((Object e) {
      debugPrint('[StreamScanner] stopImageStream error: $e');
    });
    _controller = null;
  }

  void _giveUp() {
    if (_resolved) return;
    _resolved = true;
    stop();
    onFrameRejected('session_timeout', 0);
  }

  Future<void> _onFrame(CameraImage frame) async {
    if (_resolved) return;
    _framesSeen++;
    final now = DateTime.now();
    if (now.difference(_lastAnalysis) < analysisInterval) return;
    _lastAnalysis = now;
    _framesAnalyzed++;

    // Filtro de calidad sobre el crop del nombre (franja superior ~13%).
    // Plano Y (luminancia) del primer plano del frame YUV.
    final yPlane = frame.planes.first.bytes;
    final width = frame.width;
    final height = frame.height;
    final cropH = (height * 0.13).round();

    final brightness = _avgBrightness(yPlane, width, height);
    if (brightness < 40 || brightness > 235) {
      _framesRejected++;
      onFrameRejected('brightness', brightness);
      return;
    }

    final sharpness = _laplacianVariance(yPlane, width, cropH);
    if (sharpness < sharpnessThreshold) {
      _framesRejected++;
      onFrameRejected('sharpness', sharpness);
      return;
    }

    // Frame aceptado: encodear el crop a JPEG y mandar a OCR+match.
    // La lectura llega por callback (injectado en tests) o via OCR service.
    // startImageStream no espera el callback: sin este guard, cada frame
    // nuevo encolaría otro OCR en vuelo (timeout de 90s c/u).
    if (_processing) return;
    _processing = true;
    try {
      await _processAcceptedFrame(frame);
    } finally {
      _processing = false;
    }
  }

  /// Hook de lectura: en producción codifica el frame y llama al endpoint;
  /// los tests inyectan lecturas determinísticas.
  Future<void> submitReading(String ocrText, double score, String? display) async {
    if (_resolved) return;
    if (display == null || display.isEmpty) return; // lectura sin match: descartada
    _readings.add(_Reading(ocrText, score, display));
    if (_readings.length >= minFrames) {
      _vote();
    }
  }

  Future<void> _processAcceptedFrame(CameraImage frame) async {
    final handler = onFrameAccepted;
    if (handler == null) return; // sin handler: solo vota lecturas inyectadas
    await handler(frame);
  }

  void _vote() {
    if (_resolved) return;
    // voto mayoritario sobre display; desempate por score promedio
    final tally = <String, List<double>>{};
    for (final r in _readings) {
      tally.putIfAbsent(r.display, () => []).add(r.score);
    }
    String winner = '';
    int winnerVotes = 0;
    double winnerScore = 0;
    tally.forEach((display, scores) {
      final votes = scores.length;
      final avg = scores.reduce((a, b) => a + b) / scores.length;
      if (votes > winnerVotes || (votes == winnerVotes && avg > winnerScore)) {
        winner = display;
        winnerVotes = votes;
        winnerScore = avg;
      }
    });
    // Consenso: mayoría absoluta de las lecturas acumuladas
    if (winnerVotes >= (minFrames / 2).ceil() && winnerVotes / _readings.length >= 0.5) {
      _resolved = true;
      stop();
      onConsensus(winner, winnerScore, _readings.map((r) => r.ocrText).toList());
    }
  }

  // ---------------------------------------------------------------- visión
  double _avgBrightness(Uint8List yPlane, int width, int height) {
    // muestreo de cada 4 px para no bloquear el UI thread de más
    var sum = 0.0;
    var n = 0;
    for (var y = 0; y < height; y += 4) {
      for (var x = 0; x < width; x += 4) {
        sum += yPlane[y * width + x];
        n++;
      }
    }
    return n == 0 ? 0 : sum / n;
  }

  double _laplacianVariance(Uint8List yPlane, int width, int cropH) {
    // Varianza de la respuesta Laplaciana (convolución 3x3 clásica) sobre la
    // franja del nombre. Alta varianza = bordes nítidos = texto legible.
    if (cropH < 4 || width < 4) return 0;
    final responses = <double>[];
    for (var y = 1; y < cropH - 1; y++) {
      for (var x = 1; x < width - 1; x++) {
        final c = yPlane[y * width + x].toDouble();
        final up = yPlane[(y - 1) * width + x].toDouble();
        final dn = yPlane[(y + 1) * width + x].toDouble();
        final lt = yPlane[y * width + (x - 1)].toDouble();
        final rt = yPlane[y * width + (x + 1)].toDouble();
        responses.add(4 * c - up - dn - lt - rt);
      }
    }
    if (responses.isEmpty) return 0;
    final mean = responses.reduce((a, b) => a + b) / responses.length;
    var varSum = 0.0;
    for (final r in responses) {
      final d = r - mean;
      varSum += d * d;
    }
    return varSum / responses.length;
  }
}

class _Reading {
  _Reading(this.ocrText, this.score, this.display);
  final String ocrText;
  final double score;
  final String display;
}

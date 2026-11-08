import 'dart:async';
import 'dart:developer' as developer;

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';

import 'frame_quality.dart';

/// StreamScanner: escaneo continuo multi-frame para el loop cerrado.
///
/// Reemplaza la captura única (takePicture) por un agente de stream:
/// - Analiza cada frame del preview en vivo (throttled, ~3 fps de análisis).
/// - Descarta frames con nitidez insuficiente (varianza del Laplaciano sobre
///   el crop del nombre, con el umbral normalizado a la resolución del
///   frame: ver frame_quality.dart — el umbral fijo del corpus rechazaba el
///   100% de los previews legibles, VIT-107).
/// - Acumula lecturas OCR válidas; con N lecturas (default 3) resuelve por
///   voto mayoritario sobre el match top-1 del léxico (server-side).
/// - Auto-captura cuando hay consenso: la app ya no espera que el usuario
///   decida si la foto salió bien.
///
/// El OCR no corre en el frame: solo el filtro barato de calidad (blur
/// score + brillo). Las lecturas OCR salen de llamadas al /ocr/extract con
/// la imagen del frame recortada (cropToCardRegion), así el matcher del
/// server ve exactamente lo que el usuario ve en el overlay.
///
/// Diagnóstico: cada session_timeout loguea scanner.stats + la última
/// medición (nitidez medida vs umbral efectivo) via developer.log, así la
/// calibración del umbral se ajusta con datos de device y no a ciegas.
class StreamScanner {
  StreamScanner({
    required this.onConsensus,
    required this.onFrameRejected,
    this.onFrameAccepted,
    this.onReadingSubmitted,
    this.onRawFrame,
    this.minFrames = 3,
    this.sharpnessThreshold = defaultSharpnessThreshold,
    this.thresholdScale,
    this.analysisInterval = const Duration(milliseconds: 350),
    this.maxSessionMs = 15000,
  });

  /// Consenso alcanzado: display name ganador, score promedio y lecturas.
  final void Function(String displayName, double score, List<String> readings)
      onConsensus;

  /// Telemetría de descarte (debug + calibración de umbral).
  final void Function(String reason, double value) onFrameRejected;

  /// Progreso del consenso: lecturas válidas acumuladas vs requeridas.
  /// El host lo usa para el estado "Leyendo carta... N/3" del overlay.
  /// No se dispara cuando la lectura alcanzó el consenso: en ese caso avisa
  /// onConsensus.
  final void Function(int readings, int required)? onReadingSubmitted;

  /// Frame que pasó el filtro de calidad: el host lo codifica, llama a
  /// /ocr/extract y devuelve la lectura via submitReading().
  final Future<void> Function(CameraImage frame)? onFrameAccepted;

  /// Tap de frames crudos ANTES del throttle de análisis: alimenta al
  /// PreviewQuadAnalyzer en modo stream sin romper la restricción del
  /// plugin camera de un único consumidor del image stream (el analyzer
  /// conserva su propia cadencia de análisis).
  final void Function(CameraImage frame)? onRawFrame;

  /// Lecturas necesarias para votar.
  final int minFrames;

  /// Varianza del Laplaciano mínima a la resolución de calibración del
  /// corpus (sharpnessCalibrationWidth). Por frame se aplica la escala s².
  final double sharpnessThreshold;

  /// Factor vivo sobre el umbral de nitidez (clamped [0.25, 1.0]): la
  /// franja que mide es un PROXY lateral del foco (los frames llegan en
  /// orientación de sensor); con la carta lockeada y estable en pantalla
  /// el host puede relajar el veto sin abrir la puerta a frames de fondo.
  final double Function()? thresholdScale;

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

  // Última medición + datos del frame: alimentan el log de session_timeout
  // (calibración del umbral con datos reales de device).
  FrameQuality? _lastQuality;
  int _lastFrameWidth = 0;
  int _lastFrameHeight = 0;
  ImageFormatGroup _lastFrameGroup = ImageFormatGroup.unknown;
  bool _frameInfoLogged = false;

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
    _lastQuality = null;
    _lastFrameWidth = 0;
    _lastFrameHeight = 0;
    _lastFrameGroup = ImageFormatGroup.unknown;
    _frameInfoLogged = false;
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
    final q = _lastQuality;
    developer.log(
      '[StreamScanner] session_timeout stats=$stats '
      'ultimo_frame=${_lastFrameWidth}x$_lastFrameHeight/$_lastFrameGroup '
      'nitidez=${q?.sharpness.toStringAsFixed(1)} '
      'umbral_efectivo=${q?.effectiveThreshold.toStringAsFixed(1)} '
      'brillo=${q?.brightness.toStringAsFixed(0)}',
      name: 'StreamScanner',
    );
    onFrameRejected('session_timeout', 0);
  }

  Future<void> _onFrame(CameraImage frame) async {
    if (_resolved) return;
    onRawFrame?.call(frame);
    _framesSeen++;
    final now = DateTime.now();
    if (now.difference(_lastAnalysis) < analysisInterval) return;
    _lastAnalysis = now;
    _framesAnalyzed++;

    final quality = _evaluate(frame);
    _lastQuality = quality;
    _lastFrameWidth = frame.width;
    _lastFrameHeight = frame.height;
    _lastFrameGroup = frame.format.group;
    if (!_frameInfoLogged) {
      // Un solo log por sesión con los datos de calibración: resolución y
      // stride reales del stream en este device (pueden diferir del preset).
      _frameInfoLogged = true;
      developer.log(
        '[StreamScanner] primer frame ${frame.width}x${frame.height} '
        'stride=${frame.planes.first.bytesPerRow} '
        'formato=${frame.format.group} '
        'umbral_efectivo=${quality.effectiveThreshold.toStringAsFixed(1)}',
        name: 'StreamScanner',
      );
    }

    if (!quality.accepted) {
      _framesRejected++;
      onFrameRejected(
        quality.rejectionReason!,
        quality.rejectionReason == 'brightness' ? quality.brightness : quality.sharpness,
      );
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

  FrameQuality _evaluate(CameraImage frame) {
    final plane = frame.planes.first;
    final scale = (thresholdScale?.call() ?? 1.0).clamp(0.25, 1.0);
    return evaluateFrameQuality(
      yPlane: plane.bytes,
      width: frame.width,
      height: frame.height,
      bytesPerRow: plane.bytesPerRow,
      baseSharpnessThreshold: sharpnessThreshold * scale,
    );
  }

  /// Evaluación del filtro sobre un frame sintético sin tocar sesión ni
  /// contadores: tests de calibración (frames multi-resolución, VIT-107).
  @visibleForTesting
  FrameQuality evaluateFrameForTesting(CameraImage frame) => _evaluate(frame);

  /// Bombea un frame por el camino real de _onFrame (tap onRawFrame +
  /// throttle incluidos): tests del analyzer en modo stream sin depender
  /// del image stream real.
  @visibleForTesting
  Future<void> pumpFrameForTesting(CameraImage frame) => _onFrame(frame);

  /// Hook de lectura: en producción codifica el frame y llama al endpoint;
  /// los tests inyectan lecturas determinísticas.
  Future<void> submitReading(
      String ocrText, double score, String? display) async {
    if (_resolved) return;
    // lectura sin match: descartada
    if (display == null || display.isEmpty) {
      return;
    }
    _readings.add(_Reading(ocrText, score, display));
    if (_readings.length >= minFrames) {
      _vote();
    }
    if (!_resolved) {
      onReadingSubmitted?.call(_readings.length, minFrames);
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
    if (winnerVotes >= (minFrames / 2).ceil() &&
        winnerVotes / _readings.length >= 0.5) {
      _resolved = true;
      stop();
      onConsensus(
          winner, winnerScore, _readings.map((r) => r.ocrText).toList());
    }
  }
}

class _Reading {
  _Reading(this.ocrText, this.score, this.display);
  final String ocrText;
  final double score;
  final String display;
}

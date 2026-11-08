import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/vitriol_theme.dart';
import '../../models/game.dart';
import '../../models/ocr.dart';
import '../../providers/game_provider.dart';
import '../../services/ocr_service.dart';
import '../../providers/scan_provider.dart';
import '../shared/widgets/app_drawer.dart';
import '../shared/widgets/error_snackbar.dart';
import '../shared/widgets/vitriol_symbol.dart';
import 'utils/card_detector.dart';
import 'utils/card_quad.dart';
import 'utils/frame_encoder.dart';
import 'utils/image_crop.dart';
import 'utils/preview_quad_analyzer.dart';
import 'utils/stream_scanner.dart';
import 'utils/sustained_hint_tracker.dart';
import 'widgets/batch_config_sheet.dart';
import 'widgets/scan_overlay.dart';
import 'widgets/scan_result_sheet.dart';

class ScanScreen extends ConsumerStatefulWidget {
  const ScanScreen({super.key});

  @override
  ConsumerState<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends ConsumerState<ScanScreen>
    with WidgetsBindingObserver {
  CameraController? _cameraController;
  bool _cameraInitialized = false;
  bool _permissionDenied = false;
  bool _isCapturing = false;
  FlashMode _flashMode = FlashMode.off;
  StreamScanner? _streamScanner;
  bool _streamMode = false;
  String _streamStatus = '';
  // Feedback de encuadre del modo foto: quad del preview + estabilidad.
  PreviewQuadAnalyzer? _quadAnalyzer;
  CardQuad? _previewQuad;
  bool _quadStable = false;
  // Modo debug: panel de telemetría del detector (long-press en el preview).
  bool _debugMode = false;
  PreviewQuadStats? _quadStats;
  // Último veredicto del server (modo stream): qué detectó del crop enviado.
  String? _serverVerdict;
  // Telemetría del pipeline stream (panel debug): por qué un frame no viaja.
  int _encodeFails = 0;
  int _noCardGates = 0;
  int _lockFallbacks = 0;
  String? _lastRejection;
  // Detector compartido por foto/galería (detección sobre la imagen final).
  static const CardDetector _cardDetector = CardDetector();
  // VIT-108: hint sostenido de luz/distancia — no parpadea con cada frame
  // rechazado, solo cuando el problema persiste (~2s de racha).
  final SustainedRejectionTracker _hintTracker = SustainedRejectionTracker();
  String? _sustainedHint;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Bloquear orientación a portrait durante el escaneo
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    _initCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _quadAnalyzer?.stop();
    _streamScanner?.stop();
    _cameraController?.dispose();
    // Restaurar orientación normal al salir
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive) {
      // Liberar cámara y análisis al ir a background
      _releaseCamera();
    } else if (state == AppLifecycleState.resumed) {
      // Reinicializar cámara al volver
      if (!_cameraInitialized) {
        _initCamera();
      }
    }
  }

  /// Libera cámara + análisis al ir a background. Sin esto el analyzer
  /// quedaba "running" sobre un controller dispuesto y el guard de
  /// _startQuadAnalyzer lo saltaba para siempre: el feedback de encuadre
  /// moría con el primer background (bug del modo foto no continuo).
  Future<void> _releaseCamera() async {
    await _stopQuadAnalyzer();
    _streamScanner?.stop();
    _streamScanner = null;
    _cameraController?.dispose();
    _cameraController = null;
    if (!mounted) return;
    setState(() {
      _cameraInitialized = false;
      // El resume vuelve en modo foto: la sesión de stream murió con el
      // controller y reactivarla sola sorprendería al usuario.
      _streamMode = false;
      _streamStatus = '';
    });
  }

  /// Selecciona la cámara trasera principal, evitando ultra-wide y macro.
  ///
  /// Heurística mejorada:
  /// 1. Listar todas las cámaras traseras con sus propiedades
  /// 2. Preferir la cámara con sensor orientation 90 (típico de cámara principal Android)
  /// 3. Si no hay clara, usar ID numérico más bajo
  ///
  /// Loguea información para debugging.
  CameraDescription _selectMainBackCamera(List<CameraDescription> cameras) {
    // Log de todas las cámaras disponibles
    developer.log('=== CÁMARAS DISPONIBLES ===', name: 'ScanScreen');
    for (final camera in cameras) {
      developer.log(
        'Camera: ${camera.name}, '
        'direction: ${camera.lensDirection}, '
        'sensorOrientation: ${camera.sensorOrientation}',
        name: 'ScanScreen',
      );
    }

    // Filtrar solo cámaras traseras
    final backCameras = cameras
        .where((c) => c.lensDirection == CameraLensDirection.back)
        .toList();

    if (backCameras.isEmpty) {
      developer.log('No hay cámaras traseras, usando primera disponible',
          name: 'ScanScreen');
      return cameras.first;
    }

    if (backCameras.length == 1) {
      developer.log('Una sola cámara trasera: ${backCameras.first.name}',
          name: 'ScanScreen');
      return backCameras.first;
    }

    // Heurística 1: Preferir cámara con sensorOrientation 90 (típico de cámara principal)
    // Las cámaras secundarias a veces tienen valores diferentes
    for (final camera in backCameras) {
      if (camera.sensorOrientation == 90) {
        developer.log('Seleccionada por sensorOrientation=90: ${camera.name}',
            name: 'ScanScreen');
        return camera;
      }
    }

    // Heurística 2: ID numérico más bajo
    CameraDescription? mainCamera;
    int? lowestId;

    for (final camera in backCameras) {
      final id = int.tryParse(camera.name);
      if (id != null) {
        if (lowestId == null || id < lowestId) {
          lowestId = id;
          mainCamera = camera;
        }
      }
    }

    if (mainCamera != null) {
      developer.log('Seleccionada por ID más bajo: ${mainCamera.name}',
          name: 'ScanScreen');
      return mainCamera;
    }

    // Fallback
    developer.log('Fallback: primera cámara trasera: ${backCameras.first.name}',
        name: 'ScanScreen');
    return backCameras.first;
  }

  Future<void> _initCamera() async {
    // Verificar estado actual antes de pedir permiso
    final currentStatus = await Permission.camera.status;

    // Si es la primera vez (notDetermined) o hay razón para mostrar rationale,
    // mostrar la pantalla custom antes del diálogo del sistema.
    if (currentStatus.isDenied) {
      final shouldShowRationale =
          await Permission.camera.shouldShowRequestRationale;
      if (shouldShowRationale && mounted) {
        final confirmed = await _showCameraRationale();
        if (!mounted || !confirmed) return;
      }
    }

    final status = await Permission.camera.request();
    if (status.isDenied || status.isPermanentlyDenied) {
      if (mounted) setState(() => _permissionDenied = true);
      return;
    }

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (mounted) setState(() => _permissionDenied = true);
        return;
      }

      // Buscar cámara trasera principal (evitar ultra-wide/macro)
      final backCamera = _selectMainBackCamera(cameras);

      final controller = CameraController(
        backCamera,
        ResolutionPreset
            .ultraHigh, // 4K si el dispositivo lo soporta, fallback automático
        enableAudio: false,
        // yuv420: los planos entregan luma real para el filtro de calidad y
        // son el formato que encodeFrameToJpeg convierte. Con jpeg el plano
        // 0 son bytes comprimidos: la nitidez medía ruido de compresión y el
        // encode devolvía null → cero llamadas OCR en modo stream (VIT-107).
        imageFormatGroup: ImageFormatGroup.yuv420,
      );

      await controller.initialize();
      if (!mounted) {
        controller.dispose();
        return;
      }

      developer.log(
        'Cámara inicializada: ${backCamera.name}, '
        'resolution: ${controller.value.previewSize}',
        name: 'ScanScreen',
      );

      // Configurar auto-focus enfocado en la barra del nombre de la carta (~20% superior)
      await controller.setFocusMode(FocusMode.auto);
      await controller.setFocusPoint(const Offset(0.5, 0.5));

      // Exposición automática sin compensación (el +0.5 EV lavaba el texto blanco)
      await controller.setExposureMode(ExposureMode.auto);
      await controller.setExposurePoint(const Offset(0.5, 0.5));

      setState(() {
        _cameraController = controller;
        _cameraInitialized = true;
        _permissionDenied = false;
      });

      // Feedback de encuadre en modo foto (en stream lo da el scanner).
      _startQuadAnalyzer();
    } catch (e) {
      if (mounted) setState(() => _permissionDenied = true);
    }
  }

  /// Analyzer nuevo con los callbacks del overlay/panel debug.
  PreviewQuadAnalyzer _newQuadAnalyzer() {
    return PreviewQuadAnalyzer(
      onQuad: (quad, stable) {
        if (!mounted) return;
        setState(() {
          _previewQuad = quad;
          _quadStable = stable;
        });
      },
      onStats: (stats) {
        if (!mounted || !_debugMode) return;
        setState(() => _quadStats = stats);
      },
    );
  }

  /// Arranca el análisis de quad del preview en modo foto (dueño del
  /// image stream). En modo stream el analyzer se crea en attach junto
  /// con el scanner (ver _toggleStreamMode): un solo consumidor del
  /// stream a la vez.
  void _startQuadAnalyzer() {
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized) return;
    if (_streamMode || _quadAnalyzer?.isRunning == true) return;
    final analyzer = _newQuadAnalyzer();
    _quadAnalyzer = analyzer;
    analyzer.start(controller, controller.description.sensorOrientation);
  }

  Future<void> _stopQuadAnalyzer() async {
    final analyzer = _quadAnalyzer;
    _quadAnalyzer = null;
    await analyzer?.stop();
    if (mounted) {
      setState(() {
        _previewQuad = null;
        _quadStable = false;
      });
    }
  }

  /// Alterna el modo de escaneo continuo (multi-frame voting) contra el
  /// clásico de foto única. El stream requiere OCR server-side: cada frame
  /// aceptado viaja a /ocr/extract y el matcher del léxico vota.
  Future<void> _toggleStreamMode() async {
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized) return;

    if (_streamMode) {
      // apagar: el analyzer attach muere con el stream del scanner; hay
      // que recrearlo como dueño del stream (modo foto).
      _streamScanner?.stop();
      _streamScanner = null;
      await _stopQuadAnalyzer();
      if (!mounted) return;
      setState(() {
        _streamMode = false;
        _streamStatus = '';
      });
      _startQuadAnalyzer();
      return;
    }

    // prender: no puede convivir con takePicture en algunos devices
    if (_isCapturing) return;
    // Solo un consumidor del image stream a la vez: el scanner es el dueño
    // y el analyzer pasa a modo attach alimentado por su tap onRawFrame.
    await _stopQuadAnalyzer();
    _hintTracker.reset();
    setState(() {
      _streamMode = true;
      _streamStatus = 'Buscando carta...';
      _sustainedHint = null;
    });

    final analyzer = _newQuadAnalyzer()
      ..attach(sensorOrientation: controller.description.sensorOrientation);
    _quadAnalyzer = analyzer;
    setState(() {
      _encodeFails = 0;
      _noCardGates = 0;
      _lockFallbacks = 0;
      _lastRejection = null;
    });

    final ocrService = ref.read(ocrServiceProvider);
    final scanner = StreamScanner(
      onConsensus: (display, score, readings) {
        if (!mounted) return;
        HapticFeedback.mediumImpact();
        _onStreamConsensus(display, score);
      },
      onFrameRejected: (reason, value) {
        if (!mounted) return;
        // El rechazo individual no toca el estado (antes parpadeaba con cada
        // frame): solo el problema sostenido muestra hint.
        if (reason == 'session_timeout') {
          _hintTracker.reset();
          final s = _streamScanner?.stats ?? const <String, dynamic>{};
          setState(() {
            _streamStatus = 'Sin lectura estable '
                '(analizados ${s['frames_analyzed'] ?? 0}, '
                'rechazados ${s['frames_rejected'] ?? 0}). '
                'Probá con la foto manual.';
            _sustainedHint = null;
          });
          return;
        }
        _lastRejection = '$reason ${value.toStringAsFixed(1)}';
        setState(() => _sustainedHint = _hintTracker.register(reason));
      },
      onReadingSubmitted: (readings, required) {
        if (!mounted) return;
        setState(() {
          _streamStatus = context.l10n.scanMsgReadingCard(readings, required);
        });
      },
      onFrameAccepted: (frame) {
        _hintTracker.reset();
        if (mounted && _sustainedHint != null) {
          setState(() => _sustainedHint = null);
        }
        return _ocrFrame(frame, ocrService);
      },
      onRawFrame: analyzer.feed,
      // La franja de nitidez es un proxy lateral (frames en orientación de
      // sensor): con el recuadro lockeado y estable el veto se relaja a la
      // mitad — el detector ya vio los bordes de la carta nítidos.
      thresholdScale: () => _quadStable ? 0.5 : 1.0,
    );
    _streamScanner = scanner;
    scanner.start(controller);
  }

  /// Frame aceptado por el scanner: encode + detección de carta + OCR
  /// server-side + submit de la lectura al votador. Los errores
  /// individuales no frenan la sesión.
  Future<void> _ocrFrame(CameraImage frame, OcrService ocrService) async {
    try {
      final game = ref.read(scanNotifierProvider).selectedGame;
      // Los frames del stream llegan en orientación de sensor; se rotan
      // igual que takePicture para que el OCR vea el nombre horizontal.
      final sensorOrientation = _cameraController?.description.sensorOrientation ?? 0;
      final jpeg = await encodeFrameToJpeg(frame, sensorOrientation: sensorOrientation);
      if (jpeg == null) {
        // Antes era un return silencioso: la sesión moría por timeout sin
        // rastro de que el encode era el eslabón roto.
        _encodeFails++;
        developer.log(
          '[StreamMode] encode del frame falló (total=$_encodeFails)',
          name: 'ScanScreen',
        );
        return;
      }

      // Detección sobre el JPEG final (mismo path que foto/galería): el
      // quad vive en las coords exactas de la imagen que viaja al OCR.
      final det = _cardDetector.detectFromImageBytesDetailed(jpeg);
      var quad = det.quad != null && det.quad!.isCropableForCard ? det.quad : null;
      if (quad == null) {
        // Fallback al lock del analyzer (el recuadro que ve el usuario,
        // mismo criterio del overlay): si el preview detecta la carta, el
        // frame viaja aunque la detección sobre el JPEG no cierre.
        final viaLock = quadForImage(det, _previewQuad);
        if (viaLock != null) {
          quad = viaLock;
          _lockFallbacks++;
          developer.log(
            '[StreamMode] detección JPEG: ${det.rejectionReason ?? det.method}; '
            'recorte por lock del analyzer (total=$_lockFallbacks)',
            name: 'ScanScreen',
          );
        }
      }
      if (quad == null) {
        // Frame sin carta localizable: no gastar el round-trip de 90s.
        _noCardGates++;
        if (mounted) {
          setState(() => _sustainedHint = _hintTracker.register('no_card'));
        }
        return;
      }
      if (mounted && _sustainedHint != null) {
        setState(() => _sustainedHint = null);
      }

      // El feedback del overlay en stream lo da el analyzer (modo attach,
      // alimentado por el mismo image stream): este quad es solo el gate
      // de "hay carta" para no gastar el round-trip de OCR.

      final crop = cropToCardRegionWithQuad(jpeg, quad: quad);
      final b64 = base64Encode(crop.jpeg);
      final res = await ocrService.extractText(
        b64,
        region: 'auto',
        game: game,
        cardQuad: crop.quad,
      );
      if (mounted && _debugMode) {
        setState(() {
          _serverVerdict =
              'server: card_detected=${res.cardDetected ?? '?'} '
              'conf=${(res.confidence ?? 0).toStringAsFixed(2)}';
        });
      }
      // El voto corre sobre el match del léxico (canonical_name): votar el
      // texto crudo partiría el consenso con cada typo del OCR. Si el server
      // no matcheó, caemos al texto crudo: el consenso simplemente no llega
      // y la sesión termina en timeout (falla segura, nunca carta equivocada).
      await _streamScanner?.submitReading(
        res.text,
        res.confidence ?? 0,
        res.canonicalName ?? (res.text.isEmpty ? null : res.text),
      );
    } catch (e) {
      debugPrint('[StreamMode] frame OCR falló (se ignora): $e');
    }
  }

  /// Consenso del stream: navegar al resultado con el match ya resuelto.
  Future<void> _onStreamConsensus(String displayName, double score) async {
    _hintTracker.reset();
    setState(() {
      _streamStatus = '✓ $displayName';
      _sustainedHint = null;
    });
    // El result sheet espera un OcrResponse; armamos uno sintético con el
    // display matcheado para reusar el flujo de selección/quick-add. El
    // nombre canonico viaja en canonical_name: el sheet lo usa para el
    // prefill y la busqueda exacta (scan_result_sheet.dart).
    final synthetic = OcrResponse(
      text: displayName,
      confidence: score,
      canonicalName: displayName,
      processingTimeMs: 0,
      regionUsed: 'auto',
      setInfo: null,
      detectedLanguage: null,
    );
    final notifier = ref.read(scanNotifierProvider.notifier);
    notifier.processStreamConsensus(synthetic);
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ScanResultSheet(
        ocrResult: synthetic,
        capturedImage: null,
        batchConfig: ref.read(scanNotifierProvider).batchConfig,
        onScanAnother: () => notifier.clearOcr(),
      ),
    );
  }

  Future<void> _capture() async {
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized || _isCapturing) {
      return;
    }

    setState(() => _isCapturing = true);
    ref.read(scanNotifierProvider.notifier).startCapture();

    try {
      // El image stream no convive con takePicture en algunos devices:
      // frenar el análisis de preview antes de disparar (solo modo foto:
      // en stream el dueño del stream es el scanner).
      if (!_streamMode) await _stopQuadAnalyzer();
      final file = await controller.takePicture();
      final raw = await file.readAsBytes();

      // Vibrar para indicar que ya capturó y puede mover la cámara
      HapticFeedback.mediumImpact();

      await _processImage(raw);
    } catch (e) {
      ref.read(scanNotifierProvider.notifier).cancelCapture();
      if (mounted) showErrorSnackBar(context, e);
    } finally {
      // Feedback de encuadre garantizado al terminar (éxito, error o
      // cierre del result sheet): antes quedaba atado al camino feliz.
      if (!_streamMode) _startQuadAnalyzer();
      if (mounted) setState(() => _isCapturing = false);
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 90,
      );
      if (picked == null) return;
      final raw = await picked.readAsBytes();
      await _processImage(raw);
    } catch (e) {
      if (mounted) showErrorSnackBar(context, e);
    }
  }

  /// Procesa la imagen cruda (foto o galería): detecta la carta sobre la
  /// imagen FINAL (no el preview — elimina la discrepancia de encuadre
  /// documentada), recorta por quad y envía al OCR con el card_quad.
  /// Loguea la telemetría de detección para calibrar con device real.
  Future<void> _processImage(Uint8List raw) async {
    final quad = _cardDetector.detectFromImageBytes(raw);
    developer.log(
      '[Scan] detección foto: '
      'area=${quad?.areaRatio.toStringAsFixed(2) ?? 'null'} '
      'aspect=${quad?.aspect.toStringAsFixed(2) ?? 'null'} '
      'cropable=${quad?.isCropableForCard ?? false}',
      name: 'ScanScreen',
    );
    final crop = cropToCardRegionWithQuad(
      raw,
      quad: (quad != null && quad.isCropableForCard) ? quad : null,
    );
    final notifier = ref.read(scanNotifierProvider.notifier);
    await notifier.processCapture(crop.jpeg, cardQuad: crop.quad);

    final scanState = ref.read(scanNotifierProvider);
    if (!mounted) return;

    if (scanState.ocrError != null) {
      showErrorSnackBar(context, Exception('OCR: ${scanState.ocrError}'));
      return;
    }

    if (scanState.ocrResult != null) {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (_) => ScanResultSheet(
          ocrResult: scanState.ocrResult!,
          capturedImage: scanState.capturedImage,
          batchConfig: scanState.batchConfig,
          onScanAnother: () => notifier.clearOcr(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scanState = ref.watch(scanNotifierProvider);
    final selectedGame = scanState.selectedGame;
    final notifier = ref.read(scanNotifierProvider.notifier);
    final games = ref.watch(gamesListProvider).valueOrNull ?? const <Game>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.scanTitleDestilacion),
        actions: [
          // Toggle modo stream (escaneo continuo con voting)
          IconButton(
            tooltip: _streamMode ? 'Modo foto' : 'Modo continuo',
            icon: Icon(
              _streamMode ? Icons.camera_alt : Icons.auto_awesome,
              color: _streamMode ? VitrioleColors.vitriolPrimary : null,
            ),
            onPressed: _toggleStreamMode,
          ),
          // Selector de juego
          PopupMenuButton<String?>(
            tooltip: context.l10n.scanTooltipFilterGame,
            initialValue: selectedGame,
            onSelected: notifier.setGame,
            itemBuilder: (_) => [
              PopupMenuItem(
                value: null,
                child: Row(
                  children: [
                    if (selectedGame == null)
                      const Icon(Icons.check, size: 16)
                    else
                      const SizedBox(width: 16),
                    const SizedBox(width: 8),
                    Text(context.l10n.labelGameAll),
                  ],
                ),
              ),
              for (final game in games)
                PopupMenuItem(
                  value: game.code,
                  child: Row(
                    children: [
                      if (selectedGame == game.code)
                        const Icon(Icons.check, size: 16)
                      else
                        const SizedBox(width: 16),
                      const SizedBox(width: 8),
                      Text(_gameLabel(context, game.code)),
                    ],
                  ),
                ),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    _gameLabel(context, selectedGame),
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: _permissionDenied
          ? _buildPermissionDenied()
          : !_cameraInitialized
              ? const Center(child: CircularProgressIndicator())
              : _buildCamera(scanState),
    );
  }

  String _gameLabel(BuildContext context, String? code) {
    if (code == null) return context.l10n.labelGameAll;
    if (code == 'lairen') return context.l10n.labelGameLairen;
    return code.toUpperCase();
  }

  Widget _buildCamera(ScanState scanState) {
    final controller = _cameraController!;

    return GestureDetector(
      // Long-press en el preview: modo debug del detector (panel de
      // telemetría + quad crudo naranja). No interfiere con los FABs.
      onLongPress: _toggleDebugMode,
      child: Stack(
        fit: StackFit.expand,
        children: [
        // Fondo negro para letterbox
        Container(color: Colors.black),

        // Preview de cámara con aspect ratio correcto (sin distorsión)
        OverflowBox(
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              // Invertir dimensiones porque previewSize es landscape
              width: controller.value.previewSize?.height ?? 1,
              height: controller.value.previewSize?.width ?? 1,
              child: CameraPreview(controller),
            ),
          ),
        ),

        // Overlay con marco 5:7 + quad dinámico de la detección
        ScanOverlay(
          quad: _previewQuad,
          quadStable: _quadStable,
          debugInfo: _debugMode ? _buildDebugInfo() : null,
        ),

        // Chip indicador del modo debug
        if (_debugMode)
          Positioned(
            top: 64,
            right: 16,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFF7BD88F).withOpacity(0.25),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFF7BD88F)),
              ),
              child: const Text(
                'DEBUG',
                style: TextStyle(
                  color: Color(0xFF7BD88F),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),

        // Estado del modo stream en vivo
        if (_streamMode)
          Positioned(
            bottom: _sustainedHint != null ? 170 : 120,
            left: 24,
            right: 24,
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: VitrioleColors.surfaceElevated.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(VitrioleRadius.chip),
                  border: Border.all(color: VitrioleColors.borderDim),
                ),
                child: Text(
                  _streamStatus.isEmpty ? 'Buscando carta...' : _streamStatus,
                  style:
                      const TextStyle(color: VitrioleColors.ash, fontSize: 13),
                ),
              ),
            ),
          ),

        // Hint sostenido de luz/distancia: aparece solo si el problema
        // persiste (~2s), para guiar sin parpadear con cada frame.
        if (_streamMode && _sustainedHint != null)
          Positioned(
            bottom: 120,
            left: 24,
            right: 24,
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: VitrioleColors.vitriolDim.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(VitrioleRadius.chip),
                  border: Border.all(
                    color: VitrioleColors.vitriolPrimary.withOpacity(0.5),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      switch (_sustainedHint) {
                        'brightness' => Icons.light_mode,
                        'no_card' => Icons.crop_free,
                        _ => Icons.center_focus_weak,
                      },
                      size: 16,
                      color: VitrioleColors.vitriolPrimary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      switch (_sustainedHint) {
                        'brightness' => context.l10n.scanHintBrightness,
                        'no_card' => context.l10n.scanHintNoCard,
                        _ => context.l10n.scanHintSharpness,
                      },
                      style: const TextStyle(
                        color: VitrioleColors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

        // Stats de sesión
        Positioned(
          top: 8,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: VitrioleColors.surfaceElevated.withOpacity(0.85),
                borderRadius: BorderRadius.circular(VitrioleRadius.chip),
                border: Border.all(color: VitrioleColors.borderDim),
              ),
              child: Text(
                context.l10n.scanSessionStats(
                    scanState.sessionScanned, scanState.sessionAdded),
                style: const TextStyle(color: VitrioleColors.ash, fontSize: 12),
              ),
            ),
          ),
        ),

        // Botón de flash
        Positioned(
          top: 48,
          left: 16,
          child: FloatingActionButton.small(
            heroTag: 'flash',
            tooltip: _flashTooltip,
            backgroundColor: VitrioleColors.surfaceElevated.withOpacity(0.85),
            onPressed: _cycleFlash,
            child: Icon(_flashIcon, color: VitrioleColors.textPrimary),
          ),
        ),

        // Botón de enfoque manual
        Positioned(
          top: 48,
          right: 16,
          child: FloatingActionButton.small(
            heroTag: 'focus',
            tooltip: context.l10n.scanTooltipRefocus,
            backgroundColor: VitrioleColors.surfaceElevated.withOpacity(0.85),
            onPressed: _refocus,
            child: const Icon(Icons.center_focus_strong,
                color: VitrioleColors.textPrimary),
          ),
        ),

        // Chip de lote activo
        Positioned(
          top: 90,
          left: 16,
          right: 16,
          child: _buildBatchChip(scanState),
        ),

        // Spinner de procesamiento OCR con feedback detallado
        if (scanState.isProcessingOcr)
          Container(
            color: VitrioleColors.surfaceDeepest.withOpacity(0.75),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(
                    color: VitrioleColors.vitriolPrimary,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    context.l10n.scanMsgCaptured,
                    style: TextStyle(
                      fontFamily: VitrioleFont.display,
                      color: VitrioleColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    context.l10n.scanMsgAnalyzing,
                    style: const TextStyle(
                      color: VitrioleColors.ash,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),

        // Controles inferiores
        if (!scanState.isProcessingOcr)
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Botón galería
                FloatingActionButton.small(
                  heroTag: 'gallery',
                  tooltip: context.l10n.scanTooltipSelectGallery,
                  onPressed: _isCapturing ? null : _pickFromGallery,
                  child: const Icon(Icons.photo_library_outlined),
                ),
                const SizedBox(width: 24),
                // FAB capturar
                FloatingActionButton.large(
                  heroTag: 'capture',
                  tooltip: context.l10n.scanTooltipCapture,
                  onPressed: _isCapturing ? null : _capture,
                  child: _isCapturing
                      ? const CircularProgressIndicator(
                          color: VitrioleColors.surfaceDeepest,
                        )
                      : const Icon(Icons.camera_alt, size: 36),
                ),
                const SizedBox(width: 24 + 40), // espacio simétrico
              ],
            ),
          ),
      ],
      ),
    );
  }

  /// Alterna el modo debug del detector de carta.
  void _toggleDebugMode() {
    setState(() {
      _debugMode = !_debugMode;
      if (!_debugMode) {
        _quadStats = null;
        _serverVerdict = null;
      }
    });
    HapticFeedback.selectionClick();
  }

  /// Panel de telemetría: qué ve el detector frame a frame.
  String _buildDebugInfo() {
    final buffer = StringBuffer()
      ..writeln('modo: ${_streamMode ? 'stream' : 'foto'}');
    if (_streamMode) {
      final s = _streamScanner?.stats ?? const <String, dynamic>{};
      buffer
        ..writeln('stream: vistos ${s['frames_seen'] ?? 0} '
            'analizados ${s['frames_analyzed'] ?? 0} '
            'rechazados ${s['frames_rejected'] ?? 0}')
        ..writeln('ocr: lecturas ${s['readings'] ?? 0}/3 · '
            'encode-fail $_encodeFails · sin-carta $_noCardGates · '
            'lock-fb $_lockFallbacks');
      if (_lastRejection != null) {
        buffer.writeln('último rechazo: $_lastRejection');
      }
    }
    final stats = _quadStats;
    final det = stats?.lastDetection;
    if (stats != null) {
      buffer
        ..writeln('frames: ${stats.framesAnalyzed} '
            'c/contorno: ${stats.framesWithContour}')
        ..writeln('contornos: ${det?.contoursSeen ?? 0} '
            'cand: ${det?.candidatesSeen ?? 0}');
    }
    if (det != null) {
      buffer
        ..writeln('área: ${det.areaRatio.toStringAsFixed(2)} '
            'aspect: ${det.aspect.toStringAsFixed(2)} '
            'método: ${det.method}')
        ..writeln('estado: ${det.rejectionReason ?? 'recortable'}'
            '${stats != null && det.cropable ? (stats.stable ? ' · estable' : ' · inestable') : ''}');
    }
    if (_serverVerdict != null) buffer.writeln(_serverVerdict);
    return buffer.toString();
  }

  Widget _buildBatchChip(ScanState scanState) {
    final batch = scanState.batchConfig;

    if (batch == null || !batch.isActive) {
      // Botón para activar lote
      return GestureDetector(
        onTap: _openBatchConfig,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: VitrioleColors.surfaceElevated.withOpacity(0.85),
            borderRadius: BorderRadius.circular(VitrioleRadius.chip),
            border: Border.all(color: VitrioleColors.borderDim),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.inventory_2_outlined,
                color: VitrioleColors.ash,
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                context.l10n.scanActionConfigureBatch,
                style: const TextStyle(
                  color: VitrioleColors.ash,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Lote activo
    return GestureDetector(
      onTap: _openBatchConfig,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: VitrioleColors.vitriolDim.withOpacity(0.20),
          borderRadius: BorderRadius.circular(VitrioleRadius.chip),
          border: Border.all(
              color: VitrioleColors.vitriolPrimary.withOpacity(0.50)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.inventory_2,
              color: VitrioleColors.vitriolPrimary,
              size: 16,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                batch.displayName,
                style: const TextStyle(
                  color: VitrioleColors.vitriolPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.close,
              color: VitrioleColors.vitriolPrimary,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }

  void _openBatchConfig() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const BatchConfigSheet(),
    );
  }

  IconData get _flashIcon {
    switch (_flashMode) {
      case FlashMode.off:
        return Icons.flash_off;
      case FlashMode.auto:
        return Icons.flash_auto;
      case FlashMode.torch:
        return Icons.flash_on;
      default:
        return Icons.flash_off;
    }
  }

  String get _flashTooltip {
    switch (_flashMode) {
      case FlashMode.off:
        return context.l10n.scanTooltipFlashOff;
      case FlashMode.auto:
        return context.l10n.scanTooltipFlashAuto;
      case FlashMode.torch:
        return context.l10n.scanTooltipFlashOn;
      default:
        return context.l10n.scanTooltipFlash;
    }
  }

  Future<void> _cycleFlash() async {
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized) return;

    final nextMode = switch (_flashMode) {
      FlashMode.off => FlashMode.auto,
      FlashMode.auto => FlashMode.torch,
      _ => FlashMode.off,
    };

    try {
      await controller.setFlashMode(nextMode);
      setState(() => _flashMode = nextMode);
    } catch (e) {
      debugPrint('[Scan] Error procesando OCR: $e');
    }
  }

  Future<void> _refocus() async {
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized) return;

    try {
      await controller.setFocusPoint(const Offset(0.5, 0.5));
      await controller.setExposurePoint(const Offset(0.5, 0.5));
    } catch (e) {
      debugPrint('[Scan] Error en procesamiento: $e');
    }
  }

  /// Muestra el modal de rationale custom antes del diálogo del sistema.
  /// Retorna true si el usuario confirma "Activar cámara", false si cancela.
  Future<bool> _showCameraRationale() async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      builder: (_) => const _CameraRationaleSheet(),
    );
    return result ?? false;
  }

  Widget _buildPermissionDenied() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Símbolo alquímico con capa de bloqueo
            Stack(
              alignment: Alignment.center,
              children: [
                const VitrioleSymbol(size: 80),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: VitrioleColors.surfaceDeepest,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.block,
                      color: VitrioleColors.rustWarning,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: VitrioleSpacing.lg),

            // Título
            Text(
              context.l10n.scanMsgCameraSealed,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: VitrioleFont.display,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
                color: VitrioleColors.textPrimary,
              ),
            ),
            const SizedBox(height: VitrioleSpacing.sm),

            // Mensaje
            Text(
              context.l10n.scanMsgCameraDisabled,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: VitrioleColors.ash,
                height: 1.6,
              ),
            ),
            const SizedBox(height: VitrioleSpacing.xl),

            // CTA principal — ir a Configuración del sistema
            FilledButton.icon(
              onPressed: () async {
                await openAppSettings();
                _initCamera();
              },
              icon: const Icon(Icons.settings_outlined),
              label: Text(context.l10n.actionGoToSettings),
            ),
            const SizedBox(height: VitrioleSpacing.sm),

            // CTA secundario — reintentar por si el estado cambió
            TextButton(
              onPressed: _initCamera,
              child: Text(context.l10n.actionRetry),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Modal de rationale pre-permiso — diseño alquímico custom
// ─────────────────────────────────────────────────────────────────────────────

class _CameraRationaleSheet extends StatelessWidget {
  const _CameraRationaleSheet();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          VitrioleSpacing.xl,
          VitrioleSpacing.lg,
          VitrioleSpacing.xl,
          VitrioleSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Símbolo del ojo — la lupa del alquimista
            SizedBox(
              width: 64,
              height: 64,
              child: CustomPaint(painter: _EyeSymbolPainter()),
            ),
            const SizedBox(height: VitrioleSpacing.lg),

            // Título
            Text(
              context.l10n.scanTitleAlchemistLens,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: VitrioleFont.display,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: VitrioleColors.textPrimary,
              ),
            ),
            const SizedBox(height: VitrioleSpacing.sm),

            // Explicación en tono Vitriol
            Text(
              context.l10n.scanMsgCameraRationale,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: VitrioleColors.ash,
                height: 1.6,
              ),
            ),
            const SizedBox(height: VitrioleSpacing.xl),

            // CTA principal
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => Navigator.of(context).pop(true),
                icon: const Icon(Icons.camera_alt_outlined),
                label: Text(context.l10n.actionActivateCamera),
              ),
            ),
            const SizedBox(height: VitrioleSpacing.sm),

            // CTA secundario
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(context.l10n.actionNotNow),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Ojo alquímico para el rationale — más elaborado que el de EmptyState
class _EyeSymbolPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final stroke = Paint()
      ..color = VitrioleColors.vitriolPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.square;

    final dim = Paint()
      ..color = VitrioleColors.vitriolDim
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.square;

    final accent = Paint()
      ..color = VitrioleColors.vitriolPrimary
      ..style = PaintingStyle.fill;

    // Párpados
    final topLid = Path()
      ..moveTo(cx - 28, cy)
      ..quadraticBezierTo(cx, cy - 22, cx + 28, cy);
    final botLid = Path()
      ..moveTo(cx - 28, cy)
      ..quadraticBezierTo(cx, cy + 22, cx + 28, cy);
    canvas.drawPath(topLid, stroke);
    canvas.drawPath(botLid, stroke);

    // Iris
    canvas.drawCircle(Offset(cx, cy), 9, stroke);

    // Pupila (rellena)
    canvas.drawCircle(Offset(cx, cy), 3, accent);

    // Líneas de retícula angulares (esquinas)
    const ext = 8.0;
    canvas.drawLine(Offset(cx - 28 - ext, cy - ext), Offset(cx - 28, cy), dim);
    canvas.drawLine(Offset(cx + 28, cy), Offset(cx + 28 + ext, cy - ext), dim);
  }

  @override
  bool shouldRepaint(_EyeSymbolPainter old) => false;
}

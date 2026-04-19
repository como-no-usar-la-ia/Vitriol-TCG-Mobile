import 'dart:developer' as developer;
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/theme/vitriol_theme.dart';
import '../../providers/scan_provider.dart';
import '../shared/widgets/app_drawer.dart';
import '../shared/widgets/error_snackbar.dart';
import 'utils/image_crop.dart';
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

  static const _games = [
    (null, 'Todos'),
    ('mtg', 'MTG'),
    ('lairen', 'Lairen'),
  ];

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
      // Liberar cámara al ir a background
      _cameraController?.dispose();
      _cameraController = null;
      if (mounted) setState(() => _cameraInitialized = false);
    } else if (state == AppLifecycleState.resumed) {
      // Reinicializar cámara al volver
      if (!_cameraInitialized) {
        _initCamera();
      }
    }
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
      developer.log('No hay cámaras traseras, usando primera disponible', name: 'ScanScreen');
      return cameras.first;
    }

    if (backCameras.length == 1) {
      developer.log('Una sola cámara trasera: ${backCameras.first.name}', name: 'ScanScreen');
      return backCameras.first;
    }

    // Heurística 1: Preferir cámara con sensorOrientation 90 (típico de cámara principal)
    // Las cámaras secundarias a veces tienen valores diferentes
    for (final camera in backCameras) {
      if (camera.sensorOrientation == 90) {
        developer.log('Seleccionada por sensorOrientation=90: ${camera.name}', name: 'ScanScreen');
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
      developer.log('Seleccionada por ID más bajo: ${mainCamera.name}', name: 'ScanScreen');
      return mainCamera;
    }

    // Fallback
    developer.log('Fallback: primera cámara trasera: ${backCameras.first.name}', name: 'ScanScreen');
    return backCameras.first;
  }

  Future<void> _initCamera() async {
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
        ResolutionPreset.ultraHigh, // 4K si el dispositivo lo soporta, fallback automático
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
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
    } catch (e) {
      if (mounted) setState(() => _permissionDenied = true);
    }
  }

  Future<void> _capture() async {
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized || _isCapturing) {
      return;
    }

    setState(() => _isCapturing = true);
    ref.read(scanNotifierProvider.notifier).startCapture();

    try {
      final file = await controller.takePicture();
      final raw = await file.readAsBytes();

      // Vibrar para indicar que ya capturó y puede mover la cámara
      HapticFeedback.mediumImpact();

      await _processImage(raw);
    } catch (e) {
      ref.read(scanNotifierProvider.notifier).cancelCapture();
      if (mounted) showErrorSnackBar(context, e);
    } finally {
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

  Future<void> _processImage(Uint8List raw) async {
    final cropped = cropToCardRegion(raw);
    final notifier = ref.read(scanNotifierProvider.notifier);
    await notifier.processCapture(cropped);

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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Destilación'),
        actions: [
          // Selector de juego
          PopupMenuButton<String?>(
            tooltip: 'Filtrar juego',
            initialValue: selectedGame,
            onSelected: notifier.setGame,
            itemBuilder: (_) => [
              for (final (code, label) in _games)
                PopupMenuItem(
                  value: code,
                  child: Row(
                    children: [
                      if (selectedGame == code)
                        const Icon(Icons.check, size: 16)
                      else
                        const SizedBox(width: 16),
                      const SizedBox(width: 8),
                      Text(label),
                    ],
                  ),
                ),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    _games
                        .firstWhere((g) => g.$1 == selectedGame,
                            orElse: () => _games.first)
                        .$2,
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

  Widget _buildCamera(ScanState scanState) {
    final controller = _cameraController!;

    return Stack(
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

        // Overlay con marco 5:7
        const ScanOverlay(),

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
                    'Escaneadas: ${scanState.sessionScanned}  |  Agregadas: ${scanState.sessionAdded}',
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
            tooltip: 'Enfocar',
            backgroundColor: VitrioleColors.surfaceElevated.withOpacity(0.85),
            onPressed: _refocus,
            child: const Icon(Icons.center_focus_strong, color: VitrioleColors.textPrimary),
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
                    '¡Capturado! Podés mover la cámara',
                    style: TextStyle(
                      fontFamily: VitrioleFont.display,
                      color: VitrioleColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Analizando carta...',
                    style: TextStyle(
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
                  tooltip: 'Seleccionar de galería',
                  onPressed: _isCapturing ? null : _pickFromGallery,
                  child: const Icon(Icons.photo_library_outlined),
                ),
                const SizedBox(width: 24),
                // FAB capturar
                FloatingActionButton.large(
                  heroTag: 'capture',
                  tooltip: 'Capturar',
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
    );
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
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.inventory_2_outlined,
                color: VitrioleColors.ash,
                size: 16,
              ),
              SizedBox(width: 6),
              Text(
                'Configurar lote',
                style: TextStyle(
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
          border: Border.all(color: VitrioleColors.vitriolPrimary.withOpacity(0.50)),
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
        return 'Flash: apagado';
      case FlashMode.auto:
        return 'Flash: automático';
      case FlashMode.torch:
        return 'Flash: encendido';
      default:
        return 'Flash';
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

  Widget _buildPermissionDenied() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.camera_alt_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              'Permiso de cámara __REDACTADO_AUTH__',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Para escanear cartas necesitás dar acceso a la cámara.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () async {
                await openAppSettings();
                // Reintentar al volver
                _initCamera();
              },
              icon: const Icon(Icons.settings),
              label: const Text('Abrir ajustes'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: _initCamera,
              child: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../features/scan/utils/card_quad.dart';
import '../models/ocr.dart';
import '../services/ocr_service.dart';

part 'scan_provider.freezed.dart';

/// Etapas del procesamiento de escaneo para feedback al usuario
enum ProcessingStage {
  idle,        // Esperando captura
  capturing,   // Tomando la foto
  processing,  // OCR en progreso (ya puede mover la cámara)
  done,        // Resultado listo
  error,       // Error en el procesamiento
}

/// Configuración de lote para agregar múltiples cartas al mismo contenedor/mazo
@freezed
class BatchConfig with _$BatchConfig {
  const factory BatchConfig({
    String? locationId,
    String? locationName,
    String? deckId,
    String? deckName,
  }) = _BatchConfig;

  const BatchConfig._();
  bool get isActive => locationId != null || deckId != null;
  String get displayName => deckName ?? locationName ?? '';
}

@freezed
class ScanState with _$ScanState {
  const factory ScanState({
    @Default(ProcessingStage.idle) ProcessingStage stage,
    Uint8List? capturedImage,
    OcrResponse? ocrResult,
    String? ocrError,
    String? selectedGame,
    @Default(0) int sessionScanned,
    @Default(0) int sessionAdded,
    BatchConfig? batchConfig,
  }) = _ScanState;

  // Compatibilidad con código existente
  const ScanState._();
  bool get isProcessingOcr => stage == ProcessingStage.capturing ||
                              stage == ProcessingStage.processing;
}

class ScanNotifier extends StateNotifier<ScanState> {
  final OcrService _ocrService;

  ScanNotifier(this._ocrService) : super(const ScanState());

  /// Recibe los bytes ya recortados (con su quad si hubo detección),
  /// convierte a base64 y llama al OCR service.
  Future<void> processCapture(Uint8List bytes, {CardQuad? cardQuad}) async {
    // Etapa 1: Imagen capturada, procesando
    state = state.copyWith(
      stage: ProcessingStage.processing,
      capturedImage: bytes,
      ocrResult: null,
      ocrError: null,
    );
    try {
      final b64 = base64Encode(bytes);
      final result = await _ocrService.extractText(
        b64,
        region: 'auto',
        game: state.selectedGame,
        cardQuad: cardQuad,
      );
      state = state.copyWith(
        stage: ProcessingStage.done,
        ocrResult: result,
        sessionScanned: state.sessionScanned + 1,
      );
    } catch (e) {
      state = state.copyWith(
        stage: ProcessingStage.error,
        ocrError: e.toString(),
      );
    }
  }

  /// Consenso del stream multi-frame: el match ya está resuelto server-side.
  /// Registra la lectura en la sesión sin pasar por el OCR de nuevo.
  void processStreamConsensus(OcrResponse result) {
    state = state.copyWith(
      stage: ProcessingStage.done,
      ocrResult: result,
      ocrError: null,
      sessionScanned: state.sessionScanned + 1,
    );
  }

  /// Llamar al iniciar la captura de foto
  void startCapture() {
    state = state.copyWith(stage: ProcessingStage.capturing);
  }

  /// Llamar si la captura falla antes de enviar a OCR
  void cancelCapture() {
    state = state.copyWith(stage: ProcessingStage.idle);
  }

  void setGame(String? gameCode) {
    state = state.copyWith(selectedGame: gameCode);
  }

  void incrementAdded() {
    state = state.copyWith(sessionAdded: state.sessionAdded + 1);
  }

  void clearOcr() {
    state = state.copyWith(
      stage: ProcessingStage.idle,
      ocrResult: null,
      capturedImage: null,
      ocrError: null,
    );
  }

  /// Configurar lote para agregar cartas a un contenedor/mazo específico
  void setBatchConfig(BatchConfig? config) {
    state = state.copyWith(batchConfig: config);
  }

  /// Limpiar configuración de lote
  void clearBatchConfig() {
    state = state.copyWith(batchConfig: null);
  }
}

final scanNotifierProvider =
    StateNotifierProvider<ScanNotifier, ScanState>((ref) {
  return ScanNotifier(ref.watch(ocrServiceProvider));
});

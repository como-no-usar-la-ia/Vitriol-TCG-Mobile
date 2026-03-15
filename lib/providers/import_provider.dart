import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../core/auth/token_storage.dart';
import '../core/config/app_config.dart';
import '../models/import.dart';
import '../services/import_service.dart';

part 'import_provider.freezed.dart';

enum ImportStep {
  file,       // Paso 1: elegir archivo
  mapping,    // Paso 2: mapear columnas
  destination,// Paso 3: elegir destino
  progress,   // Procesando en background
  done,       // Importación completa
  error,      // Error fatal
}

@freezed
class ImportState with _$ImportState {
  const factory ImportState({
    @Default(ImportStep.file) ImportStep step,
    File? selectedFile,
    ImportPreview? preview,
    @Default({}) Map<String, String?> columnMapping,
    String? locationId,
    String? deckId,
    String? jobId,
    ImportJobStatus? jobStatus,
    String? errorMessage,
    @Default(false) bool isLoading,
  }) = _ImportState;
}

class ImportNotifier extends StateNotifier<ImportState> {
  final ImportService _importService;
  final TokenStorage _tokenStorage;

  WebSocketChannel? _wsChannel;
  StreamSubscription<dynamic>? _wsSub;

  ImportNotifier(this._importService, this._tokenStorage)
      : super(const ImportState());

  // ── Paso 1: Archivo seleccionado ────────────────────────────────────────

  Future<void> selectAndPreviewFile(File file) async {
    state = state.copyWith(isLoading: true, errorMessage: null, selectedFile: file);
    try {
      final preview = await _importService.previewFile(file);
      state = state.copyWith(
        preview: preview,
        columnMapping: Map<String, String?>.from(preview.detectedMapping),
        step: ImportStep.mapping,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
        step: ImportStep.error,
      );
    }
  }

  // ── Paso 2: Actualizar mapeo de columnas ─────────────────────────────────

  void updateColumnMapping(String field, String? columnName) {
    final updated = Map<String, String?>.from(state.columnMapping);
    updated[field] = columnName;
    state = state.copyWith(columnMapping: updated);
  }

  void goToDestination() {
    state = state.copyWith(step: ImportStep.destination);
  }

  void goBackToMapping() {
    state = state.copyWith(step: ImportStep.mapping);
  }

  // ── Paso 3: Destino ─────────────────────────────────────────────────────

  void setDestination({String? locationId, String? deckId}) {
    state = state.copyWith(locationId: locationId, deckId: deckId);
  }

  // ── Iniciar importación ──────────────────────────────────────────────────

  Future<void> startImport() async {
    final preview = state.preview;
    if (preview == null) return;

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // Conectar WebSocket antes de iniciar el job para no perder mensajes
      await _connectWebSocket();

      final response = await _importService.startImport(
        rows: List<Map<String, dynamic>>.from(preview.sampleRows.isEmpty
            ? []
            : _allRows(preview)),
        columnMapping: state.columnMapping,
        locationId: state.locationId,
        deckId: state.deckId,
      );

      state = state.copyWith(
        jobId: response.jobId,
        jobStatus: ImportJobStatus(
          jobId: response.jobId,
          status: response.status,
          total: response.total,
          processed: 0,
          created: 0,
          skipped: 0,
        ),
        step: ImportStep.progress,
        isLoading: false,
      );
    } catch (e) {
      await _disconnectWebSocket();
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
        step: ImportStep.error,
      );
    }
  }

  // Las filas completas vienen del preview (el backend usa solo las filas enviadas)
  List<Map<String, dynamic>> _allRows(ImportPreview preview) {
    return preview.sampleRows;
  }

  // ── WebSocket ────────────────────────────────────────────────────────────

  Future<void> _connectWebSocket() async {
    await _disconnectWebSocket();

    final token = await _tokenStorage.getAccessToken();
    if (token == null) return;

    final wsBase = AppConfig.baseUrl
        .replaceFirst('https://', 'wss://')
        .replaceFirst('http://', 'ws://')
        .replaceFirst('/api/v1', '');

    final uri = Uri.parse('$wsBase/api/v1/ws');

    try {
      _wsChannel = WebSocketChannel.connect(uri);
      // Autenticar via primer mensaje (el token NO va en la URL)
      _wsChannel!.sink.add(jsonEncode({'type': 'auth', 'token': token}));
      _wsSub = _wsChannel!.stream.listen(
        _onWsMessage,
        onError: (_) => _disconnectWebSocket(),
        onDone: () => _disconnectWebSocket(),
      );
    } catch (_) {
      // WebSocket opcional — el usuario puede refrescar manualmente
    }
  }

  void _onWsMessage(dynamic raw) {
    try {
      final data = jsonDecode(raw as String) as Map<String, dynamic>;
      if (data['type'] != 'import_progress') return;
      if (data['job_id'] != state.jobId) return;

      final status = ImportJobStatus.fromJson(data);
      state = state.copyWith(jobStatus: status);

      if (status.status == 'done' || status.status == 'failed') {
        _disconnectWebSocket();
        state = state.copyWith(step: ImportStep.done);
      }
    } catch (_) {
      // Ignorar mensajes no parseables
    }
  }

  Future<void> _disconnectWebSocket() async {
    await _wsSub?.cancel();
    _wsSub = null;
    await _wsChannel?.sink.close();
    _wsChannel = null;
  }

  // ── Polling fallback si no hay WS activo ─────────────────────────────────

  Future<void> refreshStatus() async {
    final jobId = state.jobId;
    if (jobId == null) return;

    try {
      final status = await _importService.getStatus(jobId);
      state = state.copyWith(jobStatus: status);
      if (status.status == 'done' || status.status == 'failed') {
        state = state.copyWith(step: ImportStep.done);
      }
    } catch (_) {
      // Ignorar errores de polling
    }
  }

  // ── Reset ────────────────────────────────────────────────────────────────

  void reset() {
    _disconnectWebSocket();
    state = const ImportState();
  }

  @override
  void dispose() {
    _disconnectWebSocket();
    super.dispose();
  }
}

final importNotifierProvider =
    StateNotifierProvider<ImportNotifier, ImportState>((ref) {
  return ImportNotifier(
    ref.read(importServiceProvider),
    TokenStorage(),
  );
});

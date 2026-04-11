import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/api/api_error.dart';
import '../core/api/client.dart';
import '../models/import.dart';

class ImportService {
  final Dio _dio;

  ImportService(this._dio);

  /// POST /library/import/preview con multipart
  Future<ImportPreview> previewFile(File file) async {
    final filename = file.path.split('/').last;
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        file.path,
        filename: filename,
      ),
    });

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/library/import/preview',
        data: formData,
      );
      return ImportPreview.fromJson(
        response.data ??
            (throw const ApiError(
                message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  /// POST /library/import/start
  Future<ImportStartResponse> startImport({
    required List<Map<String, dynamic>> rows,
    required Map<String, String?> columnMapping,
    String? locationId,
    String? deckId,
  }) async {
    try {
      final body = <String, dynamic>{
        'rows': rows,
        'column_mapping': columnMapping,
        if (locationId != null) 'location_id': locationId,
        if (deckId != null) 'deck_id': deckId,
      };
      final response = await _dio.post<Map<String, dynamic>>(
        '/library/import/start',
        data: body,
      );
      return ImportStartResponse.fromJson(
        response.data ??
            (throw const ApiError(
                message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  /// GET /library/import/{jobId}/status
  Future<ImportJobStatus> getStatus(String jobId) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/library/import/$jobId/status',
      );
      return ImportJobStatus.fromJson(
        response.data ??
            (throw const ApiError(
                message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }
}

final importServiceProvider = Provider<ImportService>((ref) {
  return ImportService(ref.read(dioProvider));
});

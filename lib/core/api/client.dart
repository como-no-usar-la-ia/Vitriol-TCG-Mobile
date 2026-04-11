import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../auth/token_storage.dart';
import '../config/app_config.dart';
import 'api_error.dart';
import 'auth_interceptor.dart';

// TODO(security): Implementar certificate pinning antes de producción.
// Cuando el dominio de producción esté definido, agregar un IOHttpClientAdapter
// con validación de fingerprint del certificado.
// Ver: https://pub.dev/packages/dio  (custom HttpClientAdapter)

/// Provider for the configured Dio instance.
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  final storage = TokenStorage();
  dio.interceptors.add(AuthInterceptor(storage, ref));

  return dio;
});

/// Parse Dio errors into ApiError.
/// Mirrors the parseError() logic from frontend/src/lib/api/client.ts
ApiError parseDioError(DioException err) {
  final response = err.response;

  if (response == null) {
    return const ApiError(
      message: 'Sin conexión a internet',
      statusCode: 0,
      code: 'NETWORK_ERROR',
    );
  }

  final status = response.statusCode ?? 0;
  final body = response.data;

  String errorMessage;
  String errorCode;

  try {
    if (body is Map) {
      final detail = body['detail'];
      if (detail is List && detail.isNotEmpty) {
        // Pydantic 422 validation errors
        final rawMsg = (detail[0]['msg'] as String?) ?? response.statusMessage ?? '';
        errorMessage = rawMsg.replaceFirst(RegExp(r'^Value error,\s*', caseSensitive: false), '');
        errorCode = (detail[0]['type'] as String?) ?? 'VALIDATION_ERROR';
      } else if (detail is Map) {
        // BFF format: {detail: {error: "msg", code: "code"}}
        errorMessage = (detail['error'] as String?) ?? response.statusMessage ?? '';
        errorCode = (detail['code'] as String?) ?? 'UNKNOWN_ERROR';
      } else {
        // Direct format: {error: "msg", code: "code"}
        errorMessage = (body['error'] as String?) ?? response.statusMessage ?? '';
        errorCode = (body['code'] as String?) ?? 'UNKNOWN_ERROR';
      }
    } else {
      errorMessage = response.statusMessage ?? 'Error desconocido';
      errorCode = 'UNKNOWN_ERROR';
    }
  } catch (e) {
    debugPrint('[ApiError] Error parseando respuesta de error: $e');
    errorMessage = response.statusMessage ?? 'Error desconocido';
    errorCode = 'UNKNOWN_ERROR';
  }

  return ApiError(
    message: errorMessage.isEmpty ? 'Error desconocido' : errorMessage,
    statusCode: status,
    code: errorCode,
  );
}

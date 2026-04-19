import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api/api_error.dart';
import '../core/api/client.dart';
import '../models/auth.dart';

class AuthService {
  final Dio _dio;

  AuthService(this._dio);

  Future<TokenResponse> login(String email, String password) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      return TokenResponse.fromJson(response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<void> register(String email, String password, {String? fullName}) async {
    try {
      final body = <String, dynamic>{'email': email, 'password': password};
      if (fullName != null && fullName.isNotEmpty) {
        body['full_name'] = fullName;
      }
      await _dio.post('/auth/register', data: body);
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<UserResponse> me() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/auth/me');
      return UserResponse.fromJson(response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post('/auth/logout');
    } on DioException {
      // Ignore logout errors — clear local state regardless
    }
  }

  Future<TokenResponse> refresh(String __REDACTADO_REFRESH_TOKEN__) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refresh_token': __REDACTADO_REFRESH_TOKEN__},
      );
      return TokenResponse.fromJson(response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<UserResponse> updateProfile({
    String? fullName,
    String? avatarId,
  }) async {
    try {
      final body = <String, dynamic>{};
      if (fullName != null) body['full_name'] = fullName;
      if (avatarId != null) body['avatar_id'] = avatarId;
      final response = await _dio.put<Map<String, dynamic>>(
        '/auth/profile',
        data: body,
      );
      return UserResponse.fromJson(response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<List<DeviceSession>> getDevices() async {
    try {
      final response = await _dio.get<List<dynamic>>('/auth/devices');
      final data = response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0));
      return data
          .map((e) => DeviceSession.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<void> revokeDevice(String deviceId) async {
    try {
      await _dio.delete('/auth/devices/$deviceId');
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<void> changePassword(String currentPassword, String newPassword) async {
    try {
      await _dio.post(
        '/auth/change-password',
        data: {
          'current_password': currentPassword,
          'new_password': newPassword,
        },
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<void> forgotPassword(String email) async {
    try {
      await _dio.post('/auth/forgot-password', data: {'email': email});
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<UserStatsResponse> getStats() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/library/stats');
      return UserStatsResponse.fromJson(response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }
}

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref.watch(dioProvider));
});

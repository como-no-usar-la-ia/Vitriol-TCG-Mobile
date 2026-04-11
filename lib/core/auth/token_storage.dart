import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  static const _keyAccess = 'mtcg_access_token';
  static const _keyRefresh = 'mtcg_refresh_token';
  // JSON del último UserResponse conocido, para restaurar sesión offline
  static const _keyUser = 'mtcg_user_data';

  Future<String?> getAccessToken() async {
    try {
      return await _storage.read(key: _keyAccess);
    } catch (e) {
      debugPrint('[TokenStorage] Error leyendo access token: $e');
      return null;
    }
  }

  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: _keyRefresh);
    } catch (e) {
      debugPrint('[TokenStorage] Error leyendo refresh token: $e');
      return null;
    }
  }

  Future<String?> getUserJson() async {
    try {
      return await _storage.read(key: _keyUser);
    } catch (e) {
      debugPrint('[TokenStorage] Error leyendo user data: $e');
      return null;
    }
  }

  Future<void> saveTokens({
    required String accessToken,
    required String __REDACTADO_REFRESH_TOKEN__,
  }) async {
    try {
      await Future.wait([
        _storage.write(key: _keyAccess, value: accessToken),
        _storage.write(key: _keyRefresh, value: __REDACTADO_REFRESH_TOKEN__),
      ]);
    } catch (e) {
      debugPrint('[TokenStorage] Error guardando tokens: $e');
    }
  }

  Future<void> saveUserJson(String userJson) async {
    try {
      await _storage.write(key: _keyUser, value: userJson);
    } catch (e) {
      debugPrint('[TokenStorage] Error guardando user data: $e');
    }
  }

  Future<void> clearTokens() async {
    try {
      await Future.wait([
        _storage.delete(key: _keyAccess),
        _storage.delete(key: _keyRefresh),
        _storage.delete(key: _keyUser),
      ]);
    } catch (e) {
      debugPrint('[TokenStorage] Error limpiando tokens: $e');
    }
  }
}

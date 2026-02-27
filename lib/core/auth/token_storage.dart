import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  static const _keyAccess = 'mtcg_access_token';
  static const _keyRefresh = 'mtcg_refresh_token';

  Future<String?> getAccessToken() async {
    try {
      return await _storage.read(key: _keyAccess);
    } catch (_) {
      return null;
    }
  }

  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: _keyRefresh);
    } catch (_) {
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
    } catch (_) {
      // Ignore write failures — user will need to __REDACTADO_TOKEN_EXPIRADO__ next time
    }
  }

  Future<void> clearTokens() async {
    try {
      await Future.wait([
        _storage.delete(key: _keyAccess),
        _storage.delete(key: _keyRefresh),
      ]);
    } catch (_) {
      // Ignore delete failures
    }
  }
}

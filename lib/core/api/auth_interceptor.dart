import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../auth/token_storage.dart';
import '../config/app_config.dart';

/// JWT interceptor that:
/// 1. Injects Authorization header on every request
/// 2. On 401: attempts token refresh, retries original request
/// 3. If refresh fails: clears tokens and triggers logout
///
/// Uses QueuedInterceptorsWrapper so concurrent 401s only trigger one refresh.
class AuthInterceptor extends QueuedInterceptorsWrapper {
  final TokenStorage _storage;
  final Ref _ref;

  AuthInterceptor(this._storage, this._ref);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.getAccessToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }

    final __REDACTADO_REFRESH_TOKEN__ = await _storage.getRefreshToken();
    if (__REDACTADO_REFRESH_TOKEN__ == null) {
      _triggerLogout();
      handler.next(err);
      return;
    }

    try {
      // Attempt refresh with a fresh Dio (no interceptors to avoid recursion)
      final refreshDio = Dio(
        BaseOptions(
          baseUrl: AppConfig.baseUrl,
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      final response = await refreshDio.post(
        '/auth/refresh',
        data: {'refresh_token': __REDACTADO_REFRESH_TOKEN__},
      );

      final newAccess = response.data['access_token'] as String;
      final newRefresh = response.data['refresh_token'] as String;

      await _storage.saveTokens(
        accessToken: newAccess,
        __REDACTADO_REFRESH_TOKEN__: newRefresh,
      );

      // Retry original request with new token
      final opts = err.requestOptions;
      opts.headers['Authorization'] = 'Bearer $newAccess';
      final retried = await Dio().fetch(opts);
      handler.resolve(retried);
    } catch (e) {
      debugPrint('[AuthInterceptor] Error refrescando token: $e');
      await _storage.clearTokens();
      _triggerLogout();
      handler.next(err);
    }
  }

  void _triggerLogout() {
    try {
      _ref.read(_logoutCallbackProvider)?.call();
    } catch (e) {
      debugPrint('[AuthInterceptor] Error ejecutando logout callback: $e');
    }
  }
}

/// Callback registered by AuthNotifier so the interceptor can trigger logout
/// without a circular dependency.
final _logoutCallbackProvider = StateProvider<void Function()?>((ref) => null);

/// Exposed so AuthNotifier can register its logout callback
final logoutCallbackProvider = _logoutCallbackProvider;

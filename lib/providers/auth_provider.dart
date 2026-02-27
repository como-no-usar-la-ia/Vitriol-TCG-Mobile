import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../core/auth/token_storage.dart';
import '../core/api/auth_interceptor.dart';
import '../models/auth.dart';
import '../services/auth_service.dart';

part 'auth_provider.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    UserResponse? user,
    String? accessToken,
    String? __REDACTADO_REFRESH_TOKEN__,
    @Default(true) bool isLoading,
    @Default(false) bool initialized,
  }) = _AuthState;
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _authService;
  final TokenStorage _storage;
  final Ref _ref;

  AuthNotifier(this._authService, this._storage, this._ref)
      : super(const AuthState()) {
    // Defer registration to avoid modifying another provider during init
    Future.microtask(() {
      _ref.read(logoutCallbackProvider.notifier).state = _forceLogout;
    });
  }

  Future<void> loadFromStorage() async {
    try {
      final access = await _storage.getAccessToken();
      final refresh = await _storage.getRefreshToken();

      if (access == null || refresh == null) {
        state = const AuthState(isLoading: false, initialized: true);
        return;
      }

      state = state.copyWith(
        accessToken: access,
        __REDACTADO_REFRESH_TOKEN__: refresh,
        isLoading: true,
        initialized: false,
      );

      try {
        // 5s timeout for startup check — avoids hanging on splash if server
        // is unreachable. A DioException (network/timeout) is treated the same
        // as an expired token: clear local state and send user to login.
        final user = await _authService.me()
            .timeout(const Duration(seconds: 5));
        state = AuthState(
          user: user,
          accessToken: access,
          __REDACTADO_REFRESH_TOKEN__: refresh,
          isLoading: false,
          initialized: true,
        );
      } catch (_) {
        // Token expired/invalid OR server unreachable at startup
        await _storage.clearTokens();
        state = const AuthState(isLoading: false, initialized: true);
      }
    } catch (_) {
      // Secure storage or unexpected failure — boot to login
      state = const AuthState(isLoading: false, initialized: true);
    }
  }

  Future<void> login(String email, String password) async {
    final tokens = await _authService.login(email, password);
    await _storage.saveTokens(
      accessToken: tokens.accessToken,
      __REDACTADO_REFRESH_TOKEN__: tokens.__REDACTADO_REFRESH_TOKEN__,
    );

    UserResponse? user;
    try {
      user = await _authService.me();
    } catch (_) {
      // Minimal fallback user (won't block login)
      user = UserResponse(
        id: '',
        userId: '',
        tenantId: '',
        email: email,
        role: 'user',
        isActive: true,
        isVerified: false,
        createdAt: DateTime.now().toIso8601String(),
      );
    }

    state = AuthState(
      user: user,
      accessToken: tokens.accessToken,
      __REDACTADO_REFRESH_TOKEN__: tokens.__REDACTADO_REFRESH_TOKEN__,
      isLoading: false,
      initialized: true,
    );
  }

  Future<void> register(
    String email,
    String password, {
    String? fullName,
  }) async {
    await _authService.register(email, password, fullName: fullName);
    // Registration doesn't auto-login; caller navigates to login
  }

  Future<void> logout() async {
    await _authService.logout();
    await _storage.clearTokens();
    state = const AuthState(isLoading: false, initialized: true);
  }

  /// Called by the auth interceptor when refresh fails
  void _forceLogout() {
    _storage.clearTokens();
    state = const AuthState(isLoading: false, initialized: true);
  }
}

final _tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    ref.watch(authServiceProvider),
    ref.watch(_tokenStorageProvider),
    ref,
  );
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  final auth = ref.watch(authNotifierProvider);
  return auth.user != null && auth.accessToken != null;
});

final currentUserProvider = Provider<UserResponse?>((ref) {
  return ref.watch(authNotifierProvider).user;
});

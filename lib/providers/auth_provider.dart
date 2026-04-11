import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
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

      state = state.copyWith(isLoading: true, initialized: false);

      try {
        final user = await _authService.me()
            .timeout(const Duration(seconds: 5));
        // Persistir para poder restaurar offline en la próxima apertura
        await _storage.saveUserJson(jsonEncode(user.toJson()));
        state = AuthState(user: user, isLoading: false, initialized: true);
      } on DioException catch (e) {
        if (e.response?.statusCode == 401) {
          // Token genuinamente inválido o expirado → limpiar y pedir login
          await _storage.clearTokens();
          state = const AuthState(isLoading: false, initialized: true);
        } else {
          // Error de red / servidor no disponible → restaurar sesión desde cache
          state = AuthState(
            user: await _loadCachedUser(),
            isLoading: false,
            initialized: true,
          );
        }
      } catch (e) {
        // TimeoutException u otro error no-Dio → misma lógica que error de red
        debugPrint('[AuthProvider] Error no-Dio en _restoreSession: $e');
        state = AuthState(
          user: await _loadCachedUser(),
          isLoading: false,
          initialized: true,
        );
      }
    } catch (e) {
      // Fallo de secure storage u otro inesperado → boot a login
      debugPrint('[AuthProvider] Error restaurando sesión: $e');
      state = const AuthState(isLoading: false, initialized: true);
    }
  }

  Future<UserResponse?> _loadCachedUser() async {
    try {
      final userJson = await _storage.getUserJson();
      if (userJson == null) return null;
      return UserResponse.fromJson(
          jsonDecode(userJson) as Map<String, dynamic>);
    } catch (e) {
      debugPrint('[AuthProvider] Error cargando usuario cacheado: $e');
      return null;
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
    } catch (e) {
      // Minimal fallback user (won't block login)
      debugPrint('[AuthProvider] Error obteniendo /me post-login, usando fallback: $e');
      user = UserResponse(
        id: '',
        userId: '',
        tenantId: '',
        email: email,
        role: 'user',
        avatarId: 'mercury',
        isActive: true,
        isVerified: false,
        createdAt: DateTime.now().toIso8601String(),
      );
    }

    // Persistir usuario para restaurar sesión si el servidor no está disponible
    try {
      await _storage.saveUserJson(jsonEncode(user.toJson()));
    } catch (e) {
      debugPrint('[AuthProvider] Error persistiendo usuario post-login: $e');
    }

    state = AuthState(user: user, isLoading: false, initialized: true);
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

  /// Actualiza el usuario en el estado (después de editar el perfil)
  void updateUser(UserResponse user) {
    state = state.copyWith(user: user);
  }

  /// Called by the auth interceptor when refresh fails
  void _forceLogout() {
    _storage.clearTokens();
    state = const AuthState(isLoading: false, initialized: true);
  }

  // ========== Perfil ==========

  Future<UserResponse> updateProfile({
    String? fullName,
    String? avatarId,
  }) async {
    final user = await _authService.updateProfile(
      fullName: fullName,
      avatarId: avatarId,
    );
    state = state.copyWith(user: user);
    return user;
  }

  Future<void> changePassword(String currentPassword, String newPassword) {
    return _authService.changePassword(currentPassword, newPassword);
  }

  Future<void> forgotPassword(String email) {
    return _authService.forgotPassword(email);
  }

  Future<List<DeviceSession>> getDevices() {
    return _authService.getDevices();
  }

  Future<void> revokeDevice(String deviceId) {
    return _authService.revokeDevice(deviceId);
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
  return auth.user != null;
});

final currentUserProvider = Provider<UserResponse?>((ref) {
  return ref.watch(authNotifierProvider).user;
});

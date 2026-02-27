import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/models/auth.dart';
import 'package:mtcg_mobile/providers/auth_provider.dart';

void main() {
  group('AuthState', () {
    test('default values', () {
      const state = AuthState();
      expect(state.user, isNull);
      expect(state.accessToken, isNull);
      expect(state.__REDACTADO_REFRESH_TOKEN__, isNull);
      expect(state.isLoading, isTrue);
      expect(state.initialized, isFalse);
    });

    test('copyWith preserves values', () {
      final state = AuthState(
        accessToken: 'token',
        __REDACTADO_REFRESH_TOKEN__: 'refresh',
        isLoading: false,
        initialized: true,
      );
      final updated = state.copyWith(isLoading: true);
      expect(updated.accessToken, 'token');
      expect(updated.__REDACTADO_REFRESH_TOKEN__, 'refresh');
      expect(updated.isLoading, isTrue);
      expect(updated.initialized, isTrue);
    });

    test('copyWith can set values to null', () {
      final state = AuthState(
        accessToken: 'token',
        __REDACTADO_REFRESH_TOKEN__: 'refresh',
        isLoading: false,
        initialized: true,
        user: UserResponse(
          id: 'u1',
          userId: 'uid1',
          tenantId: 'tid1',
          email: 'test@example.com',
          role: 'user',
          isActive: true,
          isVerified: false,
          createdAt: '2026-01-01T00:00:00Z',
        ),
      );
      final updated = state.copyWith(user: null, accessToken: null);
      expect(updated.user, isNull);
      expect(updated.accessToken, isNull);
      expect(updated.__REDACTADO_REFRESH_TOKEN__, 'refresh');
    });

    test('initialized login state', () {
      final user = UserResponse(
        id: 'u1',
        userId: 'uid1',
        tenantId: 'tid1',
        email: 'test@example.com',
        role: 'user',
        isActive: true,
        isVerified: false,
        createdAt: '2026-01-01T00:00:00Z',
      );
      final state = AuthState(
        user: user,
        accessToken: 'at',
        __REDACTADO_REFRESH_TOKEN__: 'rt',
        isLoading: false,
        initialized: true,
      );
      expect(state.user, isNotNull);
      expect(state.user!.email, 'test@example.com');
      expect(state.user!.id, 'u1');
      expect(state.user!.userId, 'uid1');
      expect(state.user!.tenantId, 'tid1');
      expect(state.user!.role, 'user');
      expect(state.user!.isActive, isTrue);
      expect(state.user!.isVerified, isFalse);
      expect(state.accessToken, 'at');
      expect(state.__REDACTADO_REFRESH_TOKEN__, 'rt');
      expect(state.isLoading, isFalse);
      expect(state.initialized, isTrue);
    });

    test('logged out state', () {
      const state = AuthState(isLoading: false, initialized: true);
      expect(state.user, isNull);
      expect(state.accessToken, isNull);
      expect(state.__REDACTADO_REFRESH_TOKEN__, isNull);
      expect(state.isLoading, isFalse);
      expect(state.initialized, isTrue);
    });

    test('equality', () {
      const state1 = AuthState(isLoading: false, initialized: true);
      const state2 = AuthState(isLoading: false, initialized: true);
      expect(state1, equals(state2));
    });

    test('inequality with different values', () {
      const state1 = AuthState(isLoading: false, initialized: true);
      const state2 = AuthState(isLoading: true, initialized: true);
      expect(state1, isNot(equals(state2)));
    });

    test('UserResponse fields', () {
      final user = UserResponse(
        id: 'u1',
        userId: 'uid1',
        tenantId: 'tid1',
        email: 'admin@example.com',
        fullName: 'Admin User',
        role: 'admin',
        isActive: true,
        isVerified: true,
        createdAt: '2026-01-01T00:00:00Z',
        lastLoginAt: '2026-02-01T10:00:00Z',
      );
      expect(user.fullName, 'Admin User');
      expect(user.lastLoginAt, '2026-02-01T10:00:00Z');
      expect(user.role, 'admin');
      expect(user.isVerified, isTrue);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:mtcg_mobile/core/api/api_error.dart';
import 'package:mtcg_mobile/models/auth.dart';
import 'package:mtcg_mobile/services/auth_service.dart';

void main() {
  late Dio dio;
  late DioAdapter dioAdapter;
  late AuthService authService;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://test.api'));
    dioAdapter = DioAdapter(dio: dio);
    authService = AuthService(dio);
  });

  group('AuthService', () {
    group('login', () {
      test('returns TokenResponse on success', () async {
        dioAdapter.onPost(
          '/auth/login',
          (server) => server.reply(200, {
            'access_token': 'at',
            'refresh_token': 'rt',
            'token_type': 'bearer',
            'expires_in': 3600,
          }),
          data: Matchers.any,
        );

        final result = await authService.login('test@example.com', 'pass');

        expect(result, isA<TokenResponse>());
        expect(result.accessToken, 'at');
        expect(result.__REDACTADO_REFRESH_TOKEN__, 'rt');
        expect(result.tokenType, 'bearer');
        expect(result.expiresIn, 3600);
      });

      test('throws ApiError on 401', () async {
        dioAdapter.onPost(
          '/auth/login',
          (server) => server.reply(401, {
            'detail': {
              'error': 'Invalid credentials',
              'code': 'AUTH_INVALID_CREDENTIALS',
            },
          }),
          data: Matchers.any,
        );

        expect(
          () => authService.login('bad@example.com', 'wrong'),
          throwsA(isA<ApiError>().having(
            (e) => e.statusCode,
            'statusCode',
            401,
          )),
        );
      });
    });

    group('register', () {
      test('completes successfully on 201', () async {
        dioAdapter.onPost(
          '/auth/register',
          (server) => server.reply(201, null),
          data: Matchers.any,
        );

        await authService.register('new@example.com', 'securePass123');
      });

      test('sends full_name when provided', () async {
        dioAdapter.onPost(
          '/auth/register',
          (server) => server.reply(201, null),
          data: Matchers.any,
        );

        await authService.register(
          'new@example.com',
          'securePass123',
          fullName: 'Test User',
        );
      });
    });

    group('me', () {
      test('returns UserResponse with snake_case fields', () async {
        dioAdapter.onGet(
          '/auth/me',
          (server) => server.reply(200, {
            'id': 'u1',
            'user_id': 'uid1',
            'tenant_id': 'tid1',
            'email': 'test@example.com',
            'full_name': 'Test User',
            'role': 'user',
            'is_active': true,
            'is_verified': true,
            'created_at': '2026-01-01T00:00:00Z',
            'last_login_at': '2026-02-24T12:00:00Z',
          }),
        );

        final result = await authService.me();

        expect(result, isA<UserResponse>());
        expect(result.id, 'u1');
        expect(result.userId, 'uid1');
        expect(result.tenantId, 'tid1');
        expect(result.email, 'test@example.com');
        expect(result.fullName, 'Test User');
        expect(result.role, 'user');
        expect(result.isActive, true);
        expect(result.isVerified, true);
        expect(result.createdAt, '2026-01-01T00:00:00Z');
        expect(result.lastLoginAt, '2026-02-24T12:00:00Z');
      });
    });

    group('refresh', () {
      test('returns new TokenResponse', () async {
        dioAdapter.onPost(
          '/auth/refresh',
          (server) => server.reply(200, {
            'access_token': '__REDACTADO_ACCESS_TOKEN__',
            'refresh_token': '__REDACTADO_REFRESH_TOKEN__',
            'token_type': 'bearer',
            'expires_in': 3600,
          }),
          data: Matchers.any,
        );

        final result = await authService.refresh('rt');

        expect(result.accessToken, '__REDACTADO_ACCESS_TOKEN__');
        expect(result.__REDACTADO_REFRESH_TOKEN__, '__REDACTADO_REFRESH_TOKEN__');
      });
    });

    group('logout', () {
      test('completes successfully', () async {
        dioAdapter.onPost(
          '/auth/logout',
          (server) => server.reply(200, null),
          data: Matchers.any,
        );

        await authService.logout();
      });

      test('ignores errors silently', () async {
        dioAdapter.onPost(
          '/auth/logout',
          (server) => server.reply(500, {'error': 'Internal'}),
          data: Matchers.any,
        );

        // Should not throw
        await authService.logout();
      });
    });

    group('getDevices', () {
      test('returns list of DeviceSession on success', () async {
        dioAdapter.onGet(
          '/auth/devices',
          (server) => server.reply(200, [
            {
              'id': 'dev-uuid-1',
              'device_info': 'Mozilla/5.0 (Android)',
              'last_used_at': '2026-03-19T10:00:00Z',
              'last_used_ip': '192.0.2.18',
              'last_used_user_agent': 'Mozilla/5.0 (Android)',
              'created_at': '2026-03-01T00:00:00Z',
            },
          ]),
        );

        final result = await authService.getDevices();

        expect(result, isA<List<DeviceSession>>());
        expect(result.length, 1);
        expect(result.first.id, 'dev-uuid-1');
        expect(result.first.deviceInfo, 'Mozilla/5.0 (Android)');
        expect(result.first.lastUsedIp, '192.0.2.18');
      });

      test('returns empty list when no active sessions', () async {
        dioAdapter.onGet(
          '/auth/devices',
          (server) => server.reply(200, []),
        );

        final result = await authService.getDevices();

        expect(result, isEmpty);
      });
    });

    group('revokeDevice', () {
      test('completes successfully on 204', () async {
        const deviceId = 'dev-uuid-1';
        dioAdapter.onDelete(
          '/auth/devices/$deviceId',
          (server) => server.reply(204, null),
        );

        await authService.revokeDevice(deviceId);
      });

      test('throws ApiError on 404 when device not found', () async {
        const deviceId = 'non-existent-uuid';
        dioAdapter.onDelete(
          '/auth/devices/$deviceId',
          (server) => server.reply(404, {
            'detail': {
              'error': 'Session not found',
              'code': 'session_not_found',
            },
          }),
        );

        expect(
          () => authService.revokeDevice(deviceId),
          throwsA(isA<ApiError>().having(
            (e) => e.statusCode,
            'statusCode',
            404,
          )),
        );
      });
    });

    group('changePassword', () {
      test('completes successfully on 204', () async {
        dioAdapter.onPost(
          '/auth/change-password',
          (server) => server.reply(204, null),
          data: Matchers.any,
        );

        await authService.changePassword('__REDACTADO_PASSWORD__', '__REDACTADO_OLDPASS1__!');
      });

      test('throws ApiError on 401 when current password is wrong', () async {
        dioAdapter.onPost(
          '/auth/change-password',
          (server) => server.reply(401, {
            'detail': {
              'error': 'Invalid current password',
              'code': 'AUTH_INVALID_CREDENTIALS',
            },
          }),
          data: Matchers.any,
        );

        expect(
          () => authService.changePassword('__REDACTADO_PASSWORD__', '__REDACTADO_OLDPASS1__!'),
          throwsA(isA<ApiError>().having(
            (e) => e.statusCode,
            'statusCode',
            401,
          )),
        );
      });

      test('throws ApiError on 422 when new password is too __REDACTADO_PASSWORD__', () async {
        dioAdapter.onPost(
          '/auth/change-password',
          (server) => server.reply(422, {
            'detail': {
              'error': 'Password too __REDACTADO_PASSWORD__',
              'code': 'AUTH_WEAK_PASSWORD',
            },
          }),
          data: Matchers.any,
        );

        expect(
          () => authService.changePassword('__REDACTADO_PASSWORD__', '__REDACTADO_PASSWORD__'),
          throwsA(isA<ApiError>().having(
            (e) => e.statusCode,
            'statusCode',
            422,
          )),
        );
      });
    });

    group('forgotPassword', () {
      test('completes successfully on 202', () async {
        dioAdapter.onPost(
          '/auth/forgot-password',
          (server) => server.reply(202, {
            'message': 'Si el email existe, recibirás un link.',
          }),
          data: Matchers.any,
        );

        await expectLater(
          authService.forgotPassword('user@example.com'),
          completes,
        );
      });

      test('throws ApiError on network failure', () async {
        dioAdapter.onPost(
          '/auth/forgot-password',
          (server) => server.reply(500, {'detail': 'Internal Server Error'}),
          data: Matchers.any,
        );

        expect(
          () => authService.forgotPassword('user@example.com'),
          throwsA(isA<ApiError>().having(
            (e) => e.statusCode,
            'statusCode',
            500,
          )),
        );
      });
    });
  });
}

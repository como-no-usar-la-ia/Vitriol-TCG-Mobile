import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/models/auth.dart';

void main() {
  group('TokenResponse', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'access_token': 'abc',
        'refresh_token': 'def',
        'token_type': 'bearer',
        'expires_in': 3600,
      };

      final result = TokenResponse.fromJson(json);

      expect(result.accessToken, 'abc');
      expect(result.__REDACTADO_REFRESH_TOKEN__, 'def');
      expect(result.tokenType, 'bearer');
      expect(result.expiresIn, 3600);
    });

    test('toJson produces snake_case keys', () {
      const token = TokenResponse(
        accessToken: '__REDACTADO_ACCESSTOKEN__',
        __REDACTADO_REFRESH_TOKEN__: '__REDACTADO__',
        tokenType: 'bearer',
        expiresIn: 7200,
      );

      final json = token.toJson();

      expect(json.containsKey('access_token'), isTrue);
      expect(json.containsKey('refresh_token'), isTrue);
      expect(json.containsKey('token_type'), isTrue);
      expect(json.containsKey('expires_in'), isTrue);
      // Must NOT contain camelCase keys
      expect(json.containsKey('accessToken'), isFalse);
      expect(json.containsKey('__REDACTADO_REFRESH_TOKEN__'), isFalse);
      expect(json.containsKey('tokenType'), isFalse);
      expect(json.containsKey('expiresIn'), isFalse);
    });

    test('round-trips through toJson/fromJson', () {
      const original = TokenResponse(
        accessToken: 'x',
        __REDACTADO_REFRESH_TOKEN__: 'y',
        tokenType: 'bearer',
        expiresIn: 1800,
      );

      final restored = TokenResponse.fromJson(original.toJson());

      expect(restored, original);
    });
  });

  group('UserResponse', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'id': 'u1',
        'user_id': 'uid1',
        'tenant_id': 'tid1',
        'email': 'test@example.com',
        'role': 'user',
        'is_active': true,
        'is_verified': false,
        'created_at': '2026-01-01T00:00:00Z',
        'full_name': 'Test User',
        'last_login_at': null,
      };

      final result = UserResponse.fromJson(json);

      expect(result.id, 'u1');
      expect(result.userId, 'uid1');
      expect(result.tenantId, 'tid1');
      expect(result.email, 'test@example.com');
      expect(result.role, 'user');
      expect(result.isActive, isTrue);
      expect(result.isVerified, isFalse);
      expect(result.createdAt, '2026-01-01T00:00:00Z');
      expect(result.fullName, 'Test User');
      expect(result.lastLoginAt, isNull);
    });

    test('parses nullable fields when present', () {
      final json = {
        'id': 'u2',
        'user_id': 'uid2',
        'tenant_id': 'tid2',
        'email': 'admin@example.com',
        'role': 'admin',
        'is_active': true,
        'is_verified': true,
        'created_at': '2026-01-01T00:00:00Z',
        'full_name': 'Admin User',
        'last_login_at': '2026-02-15T10:30:00Z',
      };

      final result = UserResponse.fromJson(json);

      expect(result.fullName, 'Admin User');
      expect(result.lastLoginAt, '2026-02-15T10:30:00Z');
    });

    test('parses nullable fields when absent from JSON', () {
      final json = {
        'id': 'u3',
        'user_id': 'uid3',
        'tenant_id': 'tid3',
        'email': 'minimal@example.com',
        'role': 'user',
        'is_active': false,
        'is_verified': false,
        'created_at': '2026-01-01T00:00:00Z',
      };

      final result = UserResponse.fromJson(json);

      expect(result.fullName, isNull);
      expect(result.lastLoginAt, isNull);
    });

    test('is_active=false parses correctly', () {
      final json = {
        'id': 'u4',
        'user_id': 'uid4',
        'tenant_id': 'tid4',
        'email': 'inactive@example.com',
        'role': 'user',
        'is_active': false,
        'is_verified': false,
        'created_at': '2026-01-01T00:00:00Z',
      };

      final result = UserResponse.fromJson(json);

      expect(result.isActive, isFalse);
    });
  });

  group('LoginRequest', () {
    test('toJson produces correct keys', () {
      const request = LoginRequest(
        email: 'user@example.com',
        password: '__REDACTADO_PASSWORD__',
      );

      final json = request.toJson();

      expect(json['email'], 'user@example.com');
      expect(json['password'], '__REDACTADO_PASSWORD__');
    });

    test('fromJson parses correctly', () {
      final json = {
        'email': 'user@example.com',
        'password': '__REDACTADO_PASSWORD__',
      };

      final result = LoginRequest.fromJson(json);

      expect(result.email, 'user@example.com');
      expect(result.password, '__REDACTADO_PASSWORD__');
    });
  });

  group('RegisterRequest', () {
    test('toJson produces snake_case keys', () {
      const request = RegisterRequest(
        email: 'new@example.com',
        password: '__REDACTADO_PASSWORD__',
        fullName: 'New User',
      );

      final json = request.toJson();

      expect(json['email'], 'new@example.com');
      expect(json['password'], '__REDACTADO_PASSWORD__');
      expect(json.containsKey('full_name'), isTrue);
      expect(json['full_name'], 'New User');
      // Must NOT contain camelCase
      expect(json.containsKey('fullName'), isFalse);
    });

    test('toJson with null fullName', () {
      const request = RegisterRequest(
        email: 'new@example.com',
        password: '__REDACTADO_PASSWORD__',
      );

      final json = request.toJson();

      expect(json['email'], 'new@example.com');
      expect(json['full_name'], isNull);
    });

    test('fromJson with full_name present', () {
      final json = {
        'email': 'new@example.com',
        'password': '__REDACTADO_PASSWORD__',
        'full_name': 'Another User',
      };

      final result = RegisterRequest.fromJson(json);

      expect(result.fullName, 'Another User');
    });

    test('fromJson with full_name absent', () {
      final json = {
        'email': 'new@example.com',
        'password': '__REDACTADO_PASSWORD__',
      };

      final result = RegisterRequest.fromJson(json);

      expect(result.fullName, isNull);
    });
  });
}

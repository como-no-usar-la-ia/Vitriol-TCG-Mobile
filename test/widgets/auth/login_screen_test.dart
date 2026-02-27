import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtcg_mobile/features/auth/login_screen.dart';
import 'package:mtcg_mobile/models/auth.dart';
import 'package:mtcg_mobile/providers/auth_provider.dart';
import 'package:mtcg_mobile/services/auth_service.dart';
import 'package:mtcg_mobile/core/api/api_error.dart';
import '../../helpers/fake_services.dart';
import '../../helpers/test_app.dart';

void main() {
  late FakeAuthService fakeAuthService;

  setUp(() {
    fakeAuthService = FakeAuthService();
  });

  tearDown(() {
    fakeAuthService.reset();
  });

  group('LoginScreen', () {
    testWidgets('renders email, password fields and login button', (tester) async {
      await tester.pumpWidget(buildTestApp(
        home: const LoginScreen(),
        overrides: [
          authServiceProvider.overrideWithValue(fakeAuthService),
        ],
      ));

      expect(find.byKey(const Key('email-field')), findsOneWidget);
      expect(find.byKey(const Key('password-field')), findsOneWidget);
      expect(find.byKey(const Key('login-button')), findsOneWidget);
      expect(find.text('Iniciar sesión'), findsOneWidget);
    });

    testWidgets('shows validation error with empty email', (tester) async {
      await tester.pumpWidget(buildTestApp(
        home: const LoginScreen(),
        overrides: [
          authServiceProvider.overrideWithValue(fakeAuthService),
        ],
      ));

      // Tap login without entering email
      await tester.tap(find.byKey(const Key('login-button')));
      await tester.pumpAndSettle();

      expect(find.text('Email inválido'), findsOneWidget);
    });

    testWidgets('shows validation error with empty password', (tester) async {
      await tester.pumpWidget(buildTestApp(
        home: const LoginScreen(),
        overrides: [
          authServiceProvider.overrideWithValue(fakeAuthService),
        ],
      ));

      // Enter email but not password
      await tester.enterText(find.byKey(const Key('email-field')), 'test@example.com');
      await tester.tap(find.byKey(const Key('login-button')));
      await tester.pumpAndSettle();

      expect(find.text('Ingresá tu contraseña'), findsOneWidget);
    });

    testWidgets('shows CircularProgressIndicator during login', (tester) async {
      // Stub a pending login
      fakeAuthService.stubLoginPending();
      fakeAuthService.stubLogin(
        const TokenResponse(
          accessToken: 'test-access',
          __REDACTADO_REFRESH_TOKEN__: 'test-refresh',
          tokenType: 'bearer',
          expiresIn: 3600,
        ),
      );

      await tester.pumpWidget(buildTestApp(
        home: const LoginScreen(),
        overrides: [
          authServiceProvider.overrideWithValue(fakeAuthService),
        ],
      ));

      // Enter valid credentials
      await tester.enterText(find.byKey(const Key('email-field')), 'test@example.com');
      await tester.enterText(find.byKey(const Key('password-field')), '__REDACTADO_PASSWORD__');

      // Tap login - this sets _isLoading = true synchronously
      await tester.tap(find.byKey(const Key('login-button')));
      await tester.pump(); // Process the tap

      // Loading indicator should be visible
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Complete the login
      fakeAuthService.completeLoginPending();

      // Pump with a timeout instead of pumpAndSettle to avoid infinite waiting
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('calls authService.login() with correct credentials', (tester) async {
      fakeAuthService.stubLogin(
        const TokenResponse(
          accessToken: 'test-access',
          __REDACTADO_REFRESH_TOKEN__: 'test-refresh',
          tokenType: 'bearer',
          expiresIn: 3600,
        ),
      );
      fakeAuthService.stubMe(UserResponse(
        id: 'user-id',
        userId: 'user-id',
        tenantId: 'tenant-id',
        email: 'test@example.com',
        role: 'user',
        isActive: true,
        isVerified: true,
        createdAt: DateTime.now().toIso8601String(),
      ));

      await tester.pumpWidget(buildTestApp(
        home: const LoginScreen(),
        overrides: [
          authServiceProvider.overrideWithValue(fakeAuthService),
        ],
      ));

      // Enter credentials
      await tester.enterText(find.byKey(const Key('email-field')), 'user@test.com');
      await tester.enterText(find.byKey(const Key('password-field')), 'mypassword');

      // Tap login
      await tester.tap(find.byKey(const Key('login-button')));

      // Pump to process the async login - use a reasonable timeout
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      // Verify login was called with correct credentials
      expect(fakeAuthService.loginCalls.length, 1);
      expect(fakeAuthService.loginCalls.first.$1, 'user@test.com');
      expect(fakeAuthService.loginCalls.first.$2, 'mypassword');
    });

    testWidgets('shows SnackBar error when login fails (401)', (tester) async {
      fakeAuthService.stubLoginError(
        const ApiError(
          message: 'Invalid credentials',
          statusCode: 401,
          code: 'INVALID_CREDENTIALS',
        ),
      );

      await tester.pumpWidget(buildTestApp(
        home: const LoginScreen(),
        overrides: [
          authServiceProvider.overrideWithValue(fakeAuthService),
        ],
      ));

      // Enter valid-format credentials
      await tester.enterText(find.byKey(const Key('email-field')), 'wrong@example.com');
      await tester.enterText(find.byKey(const Key('password-field')), '__REDACTADO_PASSWORD__');

      // Tap login
      await tester.tap(find.byKey(const Key('login-button')));
      await tester.pumpAndSettle();

      // Should show error SnackBar
      expect(find.text('Email o contraseña incorrectos'), findsOneWidget);
    });
  });
}

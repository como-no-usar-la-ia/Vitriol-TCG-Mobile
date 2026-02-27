import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mtcg_mobile/main.dart' as app;
import 'package:mtcg_mobile/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  const testEmail = 'test@example.com';
  const testPassword = '__REDACTADO_PASSWORD__';

  group('Auth Flow', () {
    testWidgets('splash redirects to login when not authenticated', (tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Should end up on login screen (splash redirects quickly)
      expect(find.byKey(const Key('email-field')), findsOneWidget);
      expect(find.byKey(const Key('password-field')), findsOneWidget);
    });

    testWidgets('login with test user navigates to collection', (tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Should be on login screen
      expect(find.byKey(const Key('email-field')), findsOneWidget);

      // Enter test credentials
      await tester.enterText(find.byKey(const Key('email-field')), testEmail);
      await tester.enterText(find.byKey(const Key('password-field')), testPassword);

      // Tap login button
      await tester.tap(find.byKey(const Key('login-button')));

      // Wait for login to complete and navigation
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Should be on collection screen
      expect(find.text('Mi Colección'), findsOneWidget);
      expect(find.byKey(const Key('collection-fab')), findsOneWidget);
    });

    testWidgets('collection screen shows user content', (tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Login first
      await tester.enterText(find.byKey(const Key('email-field')), testEmail);
      await tester.enterText(find.byKey(const Key('password-field')), testPassword);
      await tester.tap(find.byKey(const Key('login-button')));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Verify we're on collection screen
      expect(find.text('Mi Colección'), findsOneWidget);

      // Either shows empty state or items
      final hasEmptyState = find.text('Tu colección está vacía').evaluate().isNotEmpty;
      final hasItems = find.byType(ListView).evaluate().isNotEmpty;

      expect(hasEmptyState || hasItems, isTrue);
    });

    testWidgets('logout returns to login screen', (tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Login first
      await tester.enterText(find.byKey(const Key('email-field')), testEmail);
      await tester.enterText(find.byKey(const Key('password-field')), testPassword);
      await tester.tap(find.byKey(const Key('login-button')));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Verify logged in
      expect(find.text('Mi Colección'), findsOneWidget);

      // Open app bar menu (popup menu)
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();

      // Tap logout
      await tester.tap(find.text('Cerrar sesión'));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Should be back on login screen
      expect(find.byKey(const Key('email-field')), findsOneWidget);
    });

    testWidgets('invalid credentials shows error', (tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Enter wrong credentials
      await tester.enterText(find.byKey(const Key('email-field')), 'wrong@example.com');
      await tester.enterText(find.byKey(const Key('password-field')), '__REDACTADO_PASSWORD__');

      // Tap login button
      await tester.tap(find.byKey(const Key('login-button')));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Should show error snackbar
      expect(find.text('Email o contraseña incorrectos'), findsOneWidget);

      // Should still be on login screen
      expect(find.byKey(const Key('email-field')), findsOneWidget);
    });
  });
}

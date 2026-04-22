import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mtcg_mobile/core/router/app_router.dart';
import 'package:mtcg_mobile/providers/auth_provider.dart';
import 'package:mtcg_mobile/models/auth.dart';

/// Builds a testable widget with ProviderScope and optional overrides.
/// Use this for widget tests that need Riverpod providers.
Widget buildTestApp({
  required Widget home,
  List<Override> overrides = const [],
}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      home: home,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('es'),
    ),
  );
}

/// Builds a testable widget with GoRouter.
/// Use this for tests that need navigation/router functionality.
Widget buildTestAppWithRouter({
  required List<Override> overrides,
  String initialLocation = '/',
}) {
  return ProviderScope(
    overrides: overrides,
    child: const TestAppWithRouter(),
  );
}

class TestAppWithRouter extends ConsumerWidget {
  const TestAppWithRouter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('es'),
    );
  }
}

/// Pre-authenticated state for tests that need an already logged-in user.
AuthState authenticatedState({
  String email = 'test@example.com',
  String userId = 'test-user-id',
}) {
  return AuthState(
    user: UserResponse(
      id: userId,
      userId: userId,
      tenantId: 'test-tenant',
      email: email,
      role: 'user',
      isActive: true,
      isVerified: true,
      createdAt: DateTime.now().toIso8601String(),
    ),
    isLoading: false,
    initialized: true,
  );
}

/// Unauthenticated state for tests that need a logged-out user.
AuthState unauthenticatedState() {
  return const AuthState(
    isLoading: false,
    initialized: true,
  );
}

/// Loading state for tests that need auth in progress.
AuthState loadingAuthState() {
  return const AuthState(
    isLoading: true,
    initialized: false,
  );
}

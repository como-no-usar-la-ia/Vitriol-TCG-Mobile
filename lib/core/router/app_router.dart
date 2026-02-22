import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/register_screen.dart';
import '../../features/collection/collection_screen.dart';
import '../../features/shared/widgets/app_scaffold.dart';
import '../../features/shared/widgets/splash_screen.dart';
import '../../providers/auth_provider.dart';

final _publicRoutes = {'/login', '/register', '/splash'};

/// ChangeNotifier that triggers GoRouter refresh when auth state changes.
final _routerRefreshProvider =
    ChangeNotifierProvider<_RouterRefreshNotifier>((ref) {
  final notifier = _RouterRefreshNotifier();
  ref.listen(authNotifierProvider, (_, __) => notifier.notifyRouterListeners());
  return notifier;
});

class _RouterRefreshNotifier extends ChangeNotifier {
  void notifyRouterListeners() => notifyListeners();
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = ref.watch(_routerRefreshProvider);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final auth = ref.read(authNotifierProvider);

      // Show splash while auth initializes
      if (!auth.initialized) {
        return state.uri.path == '/splash' ? null : '/splash';
      }

      final isAuth = auth.user != null && auth.accessToken != null;
      final path = state.uri.path;

      if (path == '/splash') return isAuth ? '/' : '/login';
      if (!isAuth && !_publicRoutes.contains(path)) return '/login';
      if (isAuth && (path == '/login' || path == '/register')) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppScaffold(child: child),
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const CollectionScreen(),
          ),
        ],
      ),
    ],
  );
});

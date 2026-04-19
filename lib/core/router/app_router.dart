import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/forgot_password_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/register_screen.dart';
import '../../features/collection/collection_screen.dart';
import '../../features/collection/collection_item_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/decks/deck_analysis_screen.dart';
import '../../features/decks/deck_detail_screen.dart';
import '../../features/decks/decks_screen.dart';
import '../../features/locations/location_detail_screen.dart';
import '../../features/locations/locations_screen.dart';
import '../../features/profile/change_password_screen.dart';
import '../../features/profile/devices_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/search/search_screen.dart';
import '../../features/shared/widgets/app_scaffold.dart';
import '../../features/import/import_screen.dart';
import '../../features/scan/scan_screen.dart';
import '../../features/shared/widgets/splash_screen.dart';
import '../../providers/auth_provider.dart';

final _publicRoutes = {'/login', '/register', '/splash', '/forgot-password'};

/// Stores the latest AuthState and notifies GoRouter when it changes.
/// This lets the redirect closure read auth state without using ref,
/// which would throw if Riverpod's dependency graph is mid-update.
class _RouterRefreshNotifier extends ChangeNotifier {
  AuthState _authState = const AuthState();

  AuthState get authState => _authState;

  void update(AuthState? _, AuthState next) {
    _authState = next;
    notifyListeners();
  }
}

final _routerRefreshProvider =
    ChangeNotifierProvider<_RouterRefreshNotifier>((ref) {
  final notifier = _RouterRefreshNotifier();
  ref.listen<AuthState>(authNotifierProvider, notifier.update);
  return notifier;
});

final appRouterProvider = Provider<GoRouter>((ref) {
  // ref.read, not ref.watch — the GoRouter is created once and never rebuilt.
  final refreshNotifier = ref.read(_routerRefreshProvider);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      // Read auth state directly from the notifier — no ref involved.
      final auth = refreshNotifier.authState;

      if (!auth.initialized) {
        return state.uri.path == '/splash' ? null : '/splash';
      }

      final isAuth = auth.user != null;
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
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppScaffold(child: child),
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/collection',
            builder: (context, state) => const CollectionScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => CollectionItemScreen(
                  id: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/locations',
            builder: (context, state) => const LocationsScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => LocationDetailScreen(
                  id: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/decks',
            builder: (context, state) => const DecksScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => DeckDetailScreen(
                  id: state.pathParameters['id']!,
                ),
              ),
              GoRoute(
                path: ':id/analysis',
                builder: (context, state) {
                  final extra = state.extra as Map<String, dynamic>?;
                  return DeckAnalysisScreen(
                    deckId: state.pathParameters['id']!,
                    deckFormatId: extra?['formatId'] as String?,
                    deckGameId: extra?['gameId'] as String?,
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: '/search',
            builder: (context, state) => const SearchScreen(),
          ),
          GoRoute(
            path: '/scan',
            builder: (context, state) => const ScanScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
            routes: [
              GoRoute(
                path: 'change-password',
                builder: (context, state) => const ChangePasswordScreen(),
              ),
              GoRoute(
                path: 'devices',
                builder: (context, state) => const DevicesScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/import',
            builder: (context, state) => const ImportScreen(),
          ),
        ],
      ),
    ],
  );
});

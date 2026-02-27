import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'providers/auth_provider.dart';
import 'providers/library_provider.dart';
import 'services/library_cache_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize cache service
  final cacheService = LibraryCacheService();
  await cacheService.init();

  final container = ProviderContainer(
    overrides: [
      libraryCacheServiceProvider.overrideWithValue(cacheService),
    ],
  );

  // Start the app immediately — auth loads in background.
  // GoRouter shows a blank/redirect while initialized=false,
  // then redirects to /login or / once auth resolves.
  unawaited(
    container.read(authNotifierProvider.notifier).loadFromStorage(),
  );

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const MtcgApp(),
    ),
  );
}

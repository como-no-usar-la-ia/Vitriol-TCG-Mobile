import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/auth.dart';
import '../services/auth_service.dart';

/// Provider de estadísticas de colección del usuario.
/// Se carga una vez al primer acceso y queda cacheado en memoria.
final profileStatsProvider =
    FutureProvider.autoDispose<UserStatsResponse>((ref) async {
  final authService = ref.watch(authServiceProvider);
  return authService.getStats();
});

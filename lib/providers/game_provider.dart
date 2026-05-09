import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game.dart';
import '../services/game_service.dart';

class GameNotifier {
  final GameService _service;

  GameNotifier(this._service);

  Future<List<Game>> loadGames() => _service.getGames();

  Future<List<GameFormat>> loadFormats(String gameId) =>
      _service.getFormats(gameId);

  Future<GameConfig> loadGameConfig(String gameId) =>
      _service.getGameConfig(gameId);
}

final gameNotifierProvider = Provider<GameNotifier>((ref) {
  return GameNotifier(ref.read(gameServiceProvider));
});

/// Lista de juegos activos. Se cachea hasta que el provider se descarte.
/// Uso: ref.watch(gamesListProvider)
final gamesListProvider = FutureProvider<List<Game>>((ref) {
  return ref.read(gameServiceProvider).getGames();
});

/// Provider reactivo con cache automático por gameId.
/// Uso: ref.watch(gameConfigProvider(gameId))
final gameConfigProvider =
    FutureProvider.family<GameConfig, String>((ref, gameId) {
  return ref.read(gameServiceProvider).getGameConfig(gameId);
});

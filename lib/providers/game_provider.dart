import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game.dart';
import '../services/game_service.dart';

class GameNotifier {
  final GameService _service;

  GameNotifier(this._service);

  Future<List<Game>> loadGames() => _service.getGames();

  Future<List<GameFormat>> loadFormats(String gameId) =>
      _service.getFormats(gameId);
}

final gameNotifierProvider = Provider<GameNotifier>((ref) {
  return GameNotifier(ref.read(gameServiceProvider));
});

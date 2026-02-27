import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api/client.dart';
import '../models/game.dart';

class GameService {
  final Dio _dio;

  GameService(this._dio);

  Future<List<Game>> getGames() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/games');
      final items = response.data!['items'] as List<dynamic>;
      return items
          .map((e) => Game.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<List<GameFormat>> getFormats(String gameId) async {
    try {
      final response =
          await _dio.get<Map<String, dynamic>>('/games/$gameId/formats');
      final items = response.data!['items'] as List<dynamic>;
      return items
          .map((e) => GameFormat.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }
}

final gameServiceProvider = Provider<GameService>((ref) {
  return GameService(ref.read(dioProvider));
});

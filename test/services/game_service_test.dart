import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:mtcg_mobile/services/game_service.dart';
import 'package:mtcg_mobile/models/game.dart';

void main() {
  late Dio dio;
  late DioAdapter dioAdapter;
  late GameService gameService;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://test.api'));
    dioAdapter = DioAdapter(dio: dio);
    gameService = GameService(dio);
  });

  group('GameService', () {
    group('getGames', () {
      test('returns list of games from items wrapper', () async {
        dioAdapter.onGet(
          '/games',
          (server) => server.reply(200, {
            'items': [
              {
                'id': 'g1',
                'code': 'mtg',
                'name': 'Magic: The Gathering',
                'is_active': true,
              },
              {
                'id': 'g2',
                'code': 'lairen',
                'name': 'Lairen TCG',
                'is_active': true,
              },
            ],
          }),
        );

        final result = await gameService.getGames();

        expect(result, isA<List<Game>>());
        expect(result.length, 2);
        expect(result[0].id, 'g1');
        expect(result[0].code, 'mtg');
        expect(result[0].name, 'Magic: The Gathering');
        expect(result[0].isActive, true);
        expect(result[1].id, 'g2');
        expect(result[1].code, 'lairen');
      });

      test('returns empty list when no games', () async {
        dioAdapter.onGet(
          '/games',
          (server) => server.reply(200, {'items': []}),
        );

        final result = await gameService.getGames();

        expect(result, isEmpty);
      });
    });

    group('getFormats', () {
      test('returns list of formats for a game', () async {
        dioAdapter.onGet(
          '/games/g1/formats',
          (server) => server.reply(200, {
            'items': [
              {
                'id': 'f1',
                'game_id': 'g1',
                'code': 'standard',
                'name': 'Standard',
                'is_active': true,
              },
              {
                'id': 'f2',
                'game_id': 'g1',
                'code': 'modern',
                'name': 'Modern',
                'is_active': true,
              },
            ],
          }),
        );

        final result = await gameService.getFormats('g1');

        expect(result, isA<List<GameFormat>>());
        expect(result.length, 2);
        expect(result[0].id, 'f1');
        expect(result[0].gameId, 'g1');
        expect(result[0].code, 'standard');
        expect(result[0].name, 'Standard');
        expect(result[0].isActive, true);
        expect(result[1].code, 'modern');
      });

      test('returns empty list when game has no formats', () async {
        dioAdapter.onGet(
          '/games/g2/formats',
          (server) => server.reply(200, {'items': []}),
        );

        final result = await gameService.getFormats('g2');

        expect(result, isEmpty);
      });
    });
  });
}

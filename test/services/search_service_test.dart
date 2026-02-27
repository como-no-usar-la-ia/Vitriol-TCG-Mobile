import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:mtcg_mobile/services/search_service.dart';
import 'package:mtcg_mobile/models/search.dart';

void main() {
  late Dio dio;
  late DioAdapter dioAdapter;
  late SearchService searchService;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://test.api'));
    dioAdapter = DioAdapter(dio: dio);
    searchService = SearchService(dio);
  });

  group('SearchService', () {
    group('getCardNames', () {
      test('returns list of CardSearchResult from items key', () async {
        dioAdapter.onGet(
          '/search/names',
          (server) => server.reply(200, {
            'items': [
              {
                'name': 'Lightning Bolt',
                'print_count': 45,
                'representative_id': 'r1',
                'representative_set': 'LEB',
                'image_uri': 'https://img.example.com/bolt.jpg',
              },
              {
                'name': 'Lightning Strike',
                'print_count': 12,
                'representative_id': 'r2',
                'representative_set': 'M21',
                'image_uri': null,
              },
            ],
          }),
          queryParameters: {'q': 'bolt', 'limit': 10},
        );

        final result = await searchService.getCardNames('bolt');

        expect(result, isA<List<CardSearchResult>>());
        expect(result.length, 2);
        expect(result[0].name, 'Lightning Bolt');
        expect(result[0].printCount, 45);
        expect(result[0].representativeId, 'r1');
        expect(result[0].representativeSet, 'LEB');
        expect(result[0].imageUri, 'https://img.example.com/bolt.jpg');
        expect(result[1].name, 'Lightning Strike');
        expect(result[1].imageUri, isNull);
      });

      test('returns empty list when no matches', () async {
        dioAdapter.onGet(
          '/search/names',
          (server) => server.reply(200, {'items': []}),
          queryParameters: {'q': 'zzzznonexistent', 'limit': 10},
        );

        final result = await searchService.getCardNames('zzzznonexistent');

        expect(result, isEmpty);
      });
    });

    group('getCardVersions', () {
      test('returns list of CardVersion from versions key', () async {
        dioAdapter.onGet(
          '/search/versions',
          (server) => server.reply(200, {
            'versions': [
              {
                'id': 'v1',
                'set_code': 'LEB',
                'set_name': 'Limited Edition Beta',
                'collector_number': '161',
                'rarity': 'common',
                'released_at': '1993-10-01',
                'image_uri': 'https://img.example.com/bolt-leb.jpg',
              },
              {
                'id': 'v2',
                'set_code': 'M21',
                'set_name': 'Core Set 2021',
                'collector_number': '152',
                'rarity': 'uncommon',
                'released_at': '2020-07-03',
                'image_uri': null,
              },
            ],
          }),
          queryParameters: {'name': 'Lightning Bolt'},
        );

        final result = await searchService.getCardVersions('Lightning Bolt');

        expect(result, isA<List<CardVersion>>());
        expect(result.length, 2);
        expect(result[0].id, 'v1');
        expect(result[0].setCode, 'LEB');
        expect(result[0].setName, 'Limited Edition Beta');
        expect(result[0].collectorNumber, '161');
        expect(result[0].rarity, 'common');
        expect(result[0].releasedAt, '1993-10-01');
        expect(result[1].setCode, 'M21');
      });
    });

    group('searchCatalog', () {
      test('returns SemanticSearchResponse', () async {
        dioAdapter.onGet(
          '/search/semantic',
          (server) => server.reply(200, {
            'query': 'red creatures',
            'results': [
              {
                'id': 's1',
                'canonical_name': 'Goblin Guide',
                'set_code': 'ZEN',
                'collector_number': '126',
                'rarity': 'rare',
                'type_line': 'Creature - Goblin Scout',
                'mana_cost': '{R}',
                'image_uri': 'https://img.example.com/goblin.jpg',
                'similarity': 0.92,
              },
            ],
            'total': 1,
          }),
          queryParameters: {'q': 'red creatures', 'limit': 20},
        );

        final result = await searchService.searchCatalog('red creatures');

        expect(result, isA<SemanticSearchResponse>());
        expect(result.query, 'red creatures');
        expect(result.total, 1);
        expect(result.results.length, 1);
        expect(result.results[0].canonicalName, 'Goblin Guide');
        expect(result.results[0].similarity, 0.92);
        expect(result.results[0].typeLine, 'Creature - Goblin Scout');
        expect(result.results[0].manaCost, '{R}');
      });

      test('includes game_id when provided', () async {
        dioAdapter.onGet(
          '/search/semantic',
          (server) => server.reply(200, {
            'query': 'red creatures',
            'results': [],
            'total': 0,
          }),
          queryParameters: {'q': 'red creatures', 'limit': 20, 'game_id': 'g1'},
        );

        final result = await searchService.searchCatalog(
          'red creatures',
          gameId: 'g1',
        );

        expect(result.total, 0);
        expect(result.results, isEmpty);
      });
    });

    group('searchCollection', () {
      test('returns CollectionSearchResponse', () async {
        dioAdapter.onGet(
          '/search/my-collection',
          (server) => server.reply(200, {
            'query': 'bolt',
            'total': 1,
            'results': [
              {
                'canonical_name': 'Lightning Bolt',
                'similarity': 0.95,
                'total_quantity': 8,
                'total_printings': 3,
                'type_line': 'Instant',
                'mana_cost': '{R}',
                'printings': [
                  {
                    'id': 'p1',
                    'set_code': 'LEB',
                    'set_name': 'Limited Edition Beta',
                    'collector_number': '161',
                    'rarity': 'common',
                    'quantity': 4,
                    'is_foil': false,
                    'condition': 'near_mint',
                    'location_id': 'loc1',
                    'location_name': 'Main Binder',
                    'deck_id': null,
                    'deck_name': null,
                    'image_uri': 'https://img.example.com/bolt.jpg',
                  },
                ],
              },
            ],
          }),
          queryParameters: {'q': 'bolt', 'limit': 20},
        );

        final result = await searchService.searchCollection('bolt');

        expect(result, isA<CollectionSearchResponse>());
        expect(result.query, 'bolt');
        expect(result.total, 1);
        expect(result.results.length, 1);

        final card = result.results.first;
        expect(card.canonicalName, 'Lightning Bolt');
        expect(card.similarity, 0.95);
        expect(card.totalQuantity, 8);
        expect(card.totalPrintings, 3);
        expect(card.typeLine, 'Instant');

        final printing = card.printings.first;
        expect(printing.id, 'p1');
        expect(printing.setCode, 'LEB');
        expect(printing.quantity, 4);
        expect(printing.isFoil, false);
        expect(printing.locationName, 'Main Binder');
      });

      test('includes game_id when provided', () async {
        dioAdapter.onGet(
          '/search/my-collection',
          (server) => server.reply(200, {
            'query': 'bolt',
            'total': 0,
            'results': [],
          }),
          queryParameters: {'q': 'bolt', 'limit': 20, 'game_id': 'g1'},
        );

        final result = await searchService.searchCollection(
          'bolt',
          gameId: 'g1',
        );

        expect(result.total, 0);
      });
    });
  });
}

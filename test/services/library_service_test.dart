import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:mtcg_mobile/services/library_service.dart';
import 'package:mtcg_mobile/models/library.dart';

void main() {
  late Dio dio;
  late DioAdapter dioAdapter;
  late LibraryService libraryService;

  final sampleLibraryItemJson = {
    'id': 'li1',
    'catalog_card_id': 'cc1',
    'card_name': 'Lightning Bolt',
    'image_uri': 'https://img.example.com/bolt.jpg',
    'quantity': 4,
    'condition': 'near_mint',
    'language': 'en',
    'is_foil': false,
    'location_id': 'loc1',
    'location_name': 'Main Binder',
    'deck_id': null,
    'deck_name': null,
    'deck_location_name': null,
    'created_at': '2026-01-01T00:00:00Z',
    'updated_at': '2026-01-02T00:00:00Z',
  };

  final sampleLocationJson = {
    'id': 'loc1',
    'name': 'Main Binder',
    'location_type': 'binder',
    'description': 'Blue binder',
    'item_count': 42,
    'created_at': '2026-01-01T00:00:00Z',
    'updated_at': '2026-01-01T00:00:00Z',
  };

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://test.api'));
    dioAdapter = DioAdapter(dio: dio);
    libraryService = LibraryService(dio);
  });

  group('LibraryService', () {
    group('getItems', () {
      test('returns paginated items with default params', () async {
        dioAdapter.onGet(
          '/library/items',
          (server) => server.reply(200, {
            'items': [sampleLibraryItemJson],
            'total': 1,
            'page': 1,
            'limit': 20,
          }),
          queryParameters: {'page': 1, 'limit': 20},
        );

        final result = await libraryService.getItems(page: 1, limit: 20);

        expect(result, isA<LibraryItemListResponse>());
        expect(result.items.length, 1);
        expect(result.total, 1);
        expect(result.page, 1);
        expect(result.limit, 20);

        final item = result.items.first;
        expect(item.id, 'li1');
        expect(item.catalogCardId, 'cc1');
        expect(item.cardName, 'Lightning Bolt');
        expect(item.quantity, 4);
        expect(item.isFoil, false);
      });

      test('sends optional filter query params', () async {
        dioAdapter.onGet(
          '/library/items',
          (server) => server.reply(200, {
            'items': [],
            'total': 0,
            'page': 1,
            'limit': 20,
          }),
          queryParameters: {
            'page': 1,
            'limit': 20,
            'search': 'bolt',
            'condition': 'near_mint',
            'is_foil': true,
            'location_id': 'loc1',
          },
        );

        final result = await libraryService.getItems(
          search: 'bolt',
          condition: 'near_mint',
          isFoil: true,
          locationId: 'loc1',
        );

        expect(result.items, isEmpty);
        expect(result.total, 0);
      });
    });

    group('addItem', () {
      test('returns created LibraryItem', () async {
        dioAdapter.onPost(
          '/library/items',
          (server) => server.reply(201, sampleLibraryItemJson),
          data: Matchers.any,
        );

        final request = AddLibraryItemRequest(
          catalogCardId: 'cc1',
          quantity: 4,
          condition: 'near_mint',
          language: 'en',
          locationId: 'loc1',
        );

        final result = await libraryService.addItem(request);

        expect(result, isA<LibraryItem>());
        expect(result.id, 'li1');
        expect(result.cardName, 'Lightning Bolt');
      });
    });

    group('updateItem', () {
      test('returns updated LibraryItem', () async {
        final updatedJson = {
          ...sampleLibraryItemJson,
          'quantity': 2,
          'condition': 'lightly_played',
        };

        dioAdapter.onPatch(
          '/library/items/li1',
          (server) => server.reply(200, updatedJson),
          data: Matchers.any,
        );

        final request = UpdateLibraryItemRequest(
          quantity: 2,
          condition: 'lightly_played',
        );

        final result = await libraryService.updateItem('li1', request);

        expect(result.quantity, 2);
      });
    });

    group('deleteItem', () {
      test('completes successfully on 204', () async {
        dioAdapter.onDelete(
          '/library/items/li1',
          (server) => server.reply(204, null),
        );

        await libraryService.deleteItem('li1');
      });
    });

    group('getStats', () {
      test('returns LibraryStats', () async {
        dioAdapter.onGet(
          '/library/stats',
          (server) => server.reply(200, {
            'total_items': 150,
            'total_cards': 80,
            'foil_items': 12,
          }),
        );

        final result = await libraryService.getStats();

        expect(result, isA<LibraryStats>());
        expect(result.totalItems, 150);
        expect(result.totalCards, 80);
        expect(result.foilItems, 12);
      });
    });

    group('getLocations', () {
      test('returns plain array of Location objects', () async {
        dioAdapter.onGet(
          '/library/locations',
          (server) => server.reply(200, [
            sampleLocationJson,
            {
              'id': 'loc2',
              'name': 'Trade Box',
              'location_type': 'box',
              'description': null,
              'item_count': 10,
              'created_at': '2026-01-05T00:00:00Z',
              'updated_at': '2026-01-05T00:00:00Z',
            },
          ]),
        );

        final result = await libraryService.getLocations();

        expect(result, isA<List<Location>>());
        expect(result.length, 2);
        expect(result[0].id, 'loc1');
        expect(result[0].name, 'Main Binder');
        expect(result[0].locationType, LocationType.binder);
        expect(result[1].id, 'loc2');
        expect(result[1].locationType, LocationType.box);
      });

      test('returns empty list when no locations', () async {
        dioAdapter.onGet(
          '/library/locations',
          (server) => server.reply(200, []),
        );

        final result = await libraryService.getLocations();

        expect(result, isEmpty);
      });
    });
  });
}

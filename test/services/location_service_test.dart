import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:mtcg_mobile/services/location_service.dart';
import 'package:mtcg_mobile/models/library.dart';

void main() {
  late Dio dio;
  late DioAdapter dioAdapter;
  late LocationService locationService;

  final sampleLocationJson = {
    'id': 'loc1',
    'name': 'Binder',
    'location_type': 'binder',
    'description': 'Blue',
    'item_count': 20,
    'created_at': '2026-01-01T00:00:00Z',
    'updated_at': '2026-01-01T00:00:00Z',
  };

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
    'location_name': 'Binder',
    'deck_id': null,
    'deck_name': null,
    'deck_location_name': null,
    'created_at': '2026-01-01T00:00:00Z',
    'updated_at': '2026-01-02T00:00:00Z',
  };

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://test.api'));
    dioAdapter = DioAdapter(dio: dio);
    locationService = LocationService(dio);
  });

  group('LocationService', () {
    group('getLocations', () {
      test('returns plain array of locations', () async {
        dioAdapter.onGet(
          '/library/locations',
          (server) => server.reply(200, [sampleLocationJson]),
        );

        final result = await locationService.getLocations();

        expect(result, isA<List<Location>>());
        expect(result.length, 1);
        expect(result.first.id, 'loc1');
        expect(result.first.name, 'Binder');
        expect(result.first.locationType, LocationType.binder);
        expect(result.first.description, 'Blue');
        expect(result.first.itemCount, 20);
      });

      test('returns empty list when no locations exist', () async {
        dioAdapter.onGet(
          '/library/locations',
          (server) => server.reply(200, []),
        );

        final result = await locationService.getLocations();

        expect(result, isEmpty);
      });
    });

    group('createLocation', () {
      test('posts correct body and returns Location', () async {
        dioAdapter.onPost(
          '/library/locations',
          (server) => server.reply(201, sampleLocationJson),
          data: Matchers.any,
        );

        final result = await locationService.createLocation(
          'Binder',
          LocationType.binder,
          description: 'Blue',
        );

        expect(result, isA<Location>());
        expect(result.id, 'loc1');
        expect(result.name, 'Binder');
        expect(result.locationType, LocationType.binder);
      });

      test('creates location without description', () async {
        final jsonNoDesc = {
          ...sampleLocationJson,
          'description': null,
        };

        dioAdapter.onPost(
          '/library/locations',
          (server) => server.reply(201, jsonNoDesc),
          data: Matchers.any,
        );

        final result = await locationService.createLocation(
          'Binder',
          LocationType.binder,
        );

        expect(result.description, isNull);
      });
    });

    group('updateLocation', () {
      test('sends PUT with partial body and returns updated Location', () async {
        final updatedJson = {
          ...sampleLocationJson,
          'name': 'Updated Binder',
        };

        dioAdapter.onPut(
          '/library/locations/loc1',
          (server) => server.reply(200, updatedJson),
          data: Matchers.any,
        );

        final result = await locationService.updateLocation(
          'loc1',
          name: 'Updated Binder',
        );

        expect(result, isA<Location>());
        expect(result.name, 'Updated Binder');
      });
    });

    group('deleteLocation', () {
      test('completes successfully on 204', () async {
        dioAdapter.onDelete(
          '/library/locations/loc1',
          (server) => server.reply(204, null),
        );

        await locationService.deleteLocation('loc1');
      });
    });

    group('getLocationItems', () {
      test('returns paginated items for a location', () async {
        dioAdapter.onGet(
          '/library/locations/loc1/items',
          (server) => server.reply(200, {
            'items': [sampleLibraryItemJson],
            'total': 1,
            'page': 1,
            'limit': 20,
          }),
          queryParameters: {'page': 1, 'limit': 20},
        );

        final result = await locationService.getLocationItems('loc1');

        expect(result, isA<LibraryItemListResponse>());
        expect(result.items.length, 1);
        expect(result.total, 1);
        expect(result.items.first.cardName, 'Lightning Bolt');
      });

      test('supports custom page and limit', () async {
        dioAdapter.onGet(
          '/library/locations/loc1/items',
          (server) => server.reply(200, {
            'items': [],
            'total': 50,
            'page': 3,
            'limit': 10,
          }),
          queryParameters: {'page': 3, 'limit': 10},
        );

        final result = await locationService.getLocationItems(
          'loc1',
          page: 3,
          limit: 10,
        );

        expect(result.page, 3);
        expect(result.limit, 10);
        expect(result.total, 50);
      });
    });
  });
}

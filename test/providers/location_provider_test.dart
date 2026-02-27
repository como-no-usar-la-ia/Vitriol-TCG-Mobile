import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mtcg_mobile/models/library.dart';
import 'package:mtcg_mobile/providers/location_provider.dart';
import 'package:mtcg_mobile/services/location_service.dart';

class StubLocationService extends Fake implements LocationService {
  List<Location>? _locationsResult;
  Exception? _locationsError;
  Location? _createResult;
  Location? _updateResult;

  void stubGetLocations(List<Location> l) => _locationsResult = l;
  void stubGetLocationsError(Exception e) => _locationsError = e;
  void stubCreate(Location l) => _createResult = l;
  void stubUpdate(Location l) => _updateResult = l;

  @override
  Future<List<Location>> getLocations() async {
    if (_locationsError != null) throw _locationsError!;
    return _locationsResult ?? [];
  }

  @override
  Future<Location> createLocation(
    String name,
    LocationType type, {
    String? description,
  }) async {
    return _createResult!;
  }

  @override
  Future<Location> updateLocation(
    String id, {
    String? name,
    LocationType? type,
    String? description,
  }) async {
    return _updateResult!;
  }

  @override
  Future<void> deleteLocation(String id) async {}

  @override
  Future<LibraryItemListResponse> getLocationItems(
    String locationId, {
    int page = 1,
    int limit = 20,
  }) async {
    throw UnimplementedError();
  }
}

void main() {
  late StubLocationService stubService;
  late LocationNotifier notifier;

  final loc1 = Location(
    id: 'loc1',
    name: 'Binder 1',
    locationType: LocationType.binder,
    itemCount: 10,
    createdAt: '2026-01-01T00:00:00Z',
    updatedAt: '2026-01-01T00:00:00Z',
  );

  final loc2 = Location(
    id: 'loc2',
    name: 'Box A',
    locationType: LocationType.box,
    description: 'Main storage box',
    itemCount: 25,
    createdAt: '2026-01-01T00:00:00Z',
    updatedAt: '2026-01-01T00:00:00Z',
  );

  setUp(() {
    stubService = StubLocationService();
    notifier = LocationNotifier(stubService);
  });

  group('LocationNotifier', () {
    group('loadAll', () {
      test('success - loads locations into state', () async {
        stubService.stubGetLocations([loc1, loc2]);

        await notifier.loadAll();

        expect(notifier.state.items.length, 2);
        expect(notifier.state.items.first.id, 'loc1');
        expect(notifier.state.isLoading, isFalse);
        expect(notifier.state.error, isNull);
      });

      test('success - empty list', () async {
        stubService.stubGetLocations([]);

        await notifier.loadAll();

        expect(notifier.state.items, isEmpty);
        expect(notifier.state.isLoading, isFalse);
      });

      test('error - sets error message', () async {
        stubService.stubGetLocationsError(Exception('network error'));

        await notifier.loadAll();

        expect(notifier.state.error, isNotNull);
        expect(notifier.state.isLoading, isFalse);
      });

      test('clears previous error on new load', () async {
        stubService.stubGetLocationsError(Exception('first error'));
        await notifier.loadAll();
        expect(notifier.state.error, isNotNull);

        stubService.stubGetLocations([loc1]);
        stubService._locationsError = null;
        await notifier.loadAll();

        expect(notifier.state.error, isNull);
        expect(notifier.state.items.length, 1);
      });
    });

    group('create', () {
      test('calls createLocation and refreshes list', () async {
        stubService.stubCreate(loc1);
        stubService.stubGetLocations([loc1]);

        await notifier.create('Binder 1', LocationType.binder);

        expect(notifier.state.items.length, 1);
        expect(notifier.state.items.first.name, 'Binder 1');
      });

      test('with description', () async {
        final locWithDesc = Location(
          id: 'loc3',
          name: 'My Box',
          locationType: LocationType.box,
          description: 'Blue box',
          itemCount: 0,
          createdAt: '2026-01-01T00:00:00Z',
          updatedAt: '2026-01-01T00:00:00Z',
        );
        stubService.stubCreate(locWithDesc);
        stubService.stubGetLocations([locWithDesc]);

        await notifier.create('My Box', LocationType.box,
            description: 'Blue box');

        expect(notifier.state.items.first.description, 'Blue box');
      });
    });

    group('update', () {
      test('calls updateLocation and refreshes list', () async {
        final updatedLoc = loc1.copyWith(name: 'Updated Binder');
        stubService.stubUpdate(updatedLoc);
        stubService.stubGetLocations([updatedLoc]);

        await notifier.update('loc1', name: 'Updated Binder');

        expect(notifier.state.items.first.name, 'Updated Binder');
      });
    });

    group('delete', () {
      test('calls deleteLocation and refreshes list', () async {
        stubService.stubGetLocations([loc2]);

        await notifier.delete('loc1');

        expect(notifier.state.items.length, 1);
        expect(notifier.state.items.first.id, 'loc2');
      });
    });

    group('LocationState', () {
      test('default values', () {
        const state = LocationState();
        expect(state.items, isEmpty);
        expect(state.isLoading, isFalse);
        expect(state.error, isNull);
      });

      test('equality', () {
        const s1 = LocationState();
        const s2 = LocationState();
        expect(s1, equals(s2));
      });
    });
  });
}

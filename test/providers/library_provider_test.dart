import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/models/library.dart';
import 'package:mtcg_mobile/providers/library_provider.dart';
import 'package:mtcg_mobile/services/library_service.dart';

// Fake stub — no codegen needed, works in null-safe Dart
class StubLibraryService extends Fake implements LibraryService {
  LibraryItemListResponse? _itemsResult;
  Exception? _itemsError;
  LibraryStats? _statsResult;
  List<Location>? _locationsResult;
  final List<String?> searchCalls = [];

  void stubGetItems(LibraryItemListResponse r) => _itemsResult = r;
  void stubGetItemsError(Exception e) => _itemsError = e;
  void stubGetStats(LibraryStats s) => _statsResult = s;
  void stubGetLocations(List<Location> l) => _locationsResult = l;

  @override
  Future<LibraryItemListResponse> getItems({
    int page = 1,
    int limit = 20,
    String? search,
    String? condition,
    bool? isFoil,
    String? locationId,
  }) async {
    searchCalls.add(search);
    if (_itemsError != null) throw _itemsError!;
    return _itemsResult!;
  }

  @override
  Future<void> deleteItem(String itemId) async {}

  @override
  Future<LibraryItem> updateItem(
      String itemId, UpdateLibraryItemRequest request) async {
    throw UnimplementedError();
  }

  @override
  Future<LibraryItem> addItem(AddLibraryItemRequest request) async {
    throw UnimplementedError();
  }

  @override
  Future<LibraryStats> getStats() async {
    if (_statsResult == null) throw Exception('no stub');
    return _statsResult!;
  }

  @override
  Future<List<Location>> getLocations() async {
    if (_locationsResult == null) throw Exception('no stub');
    return _locationsResult!;
  }
}

void main() {
  late StubLibraryService stubService;
  late LibraryNotifier notifier;

  const item1 = LibraryItem(
    id: 'li1',
    catalogCardId: 'cc1',
    cardName: 'Lightning Bolt',
    quantity: 4,
    isFoil: false,
    createdAt: '2026-01-01T00:00:00Z',
    updatedAt: '2026-01-01T00:00:00Z',
  );

  const item2 = LibraryItem(
    id: 'li2',
    catalogCardId: 'cc2',
    cardName: 'Counterspell',
    quantity: 2,
    isFoil: true,
    createdAt: '2026-01-01T00:00:00Z',
    updatedAt: '2026-01-01T00:00:00Z',
  );

  const item3 = LibraryItem(
    id: 'li3',
    catalogCardId: 'cc3',
    cardName: 'Dark Ritual',
    quantity: 1,
    isFoil: false,
    createdAt: '2026-01-01T00:00:00Z',
    updatedAt: '2026-01-01T00:00:00Z',
  );

  setUp(() {
    stubService = StubLibraryService();
    notifier = LibraryNotifier(stubService, null);
  });

  group('LibraryNotifier', () {
    group('loadFirstPage', () {
      test('success - loads items and sets hasMore when more exist', () async {
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [item1, item2],
          total: 5,
          page: 1,
          limit: 20,
        ));

        await notifier.loadFirstPage();

        expect(notifier.state.items.length, 2);
        expect(notifier.state.total, 5);
        expect(notifier.state.hasMore, isTrue);
        expect(notifier.state.isLoading, isFalse);
        expect(notifier.state.error, isNull);
      });

      test('success - hasMore is false when all items loaded', () async {
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [item1, item2],
          total: 2,
          page: 1,
          limit: 20,
        ));

        await notifier.loadFirstPage();

        expect(notifier.state.hasMore, isFalse);
        expect(notifier.state.items.length, 2);
      });

      test('error - sets error message', () async {
        stubService.stubGetItemsError(Exception('network error'));

        await notifier.loadFirstPage();

        expect(notifier.state.error, isNotNull);
        expect(notifier.state.isLoading, isFalse);
        expect(notifier.state.items, isEmpty);
      });

      test('with search query - passes query to service', () async {
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [item1],
          total: 1,
          page: 1,
          limit: 20,
        ));

        await notifier.loadFirstPage(search: 'bolt');

        expect(notifier.state.searchQuery, 'bolt');
        expect(notifier.state.items.length, 1);
      });
    });

    group('loadNextPage', () {
      test('appends items to existing list', () async {
        // First load two items, total=3 means hasMore=true
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [item1, item2],
          total: 3,
          page: 1,
          limit: 20,
        ));
        await notifier.loadFirstPage();
        expect(notifier.state.hasMore, isTrue);

        // Load page 2 with remaining item
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [item3],
          total: 3,
          page: 2,
          limit: 20,
        ));
        await notifier.loadNextPage();

        expect(notifier.state.items.length, 3);
        expect(notifier.state.hasMore, isFalse);
        expect(notifier.state.currentPage, 2);
      });

      test('does nothing when hasMore is false', () async {
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [item1],
          total: 1,
          page: 1,
          limit: 20,
        ));
        await notifier.loadFirstPage();
        expect(notifier.state.hasMore, isFalse);

        // loadNextPage should be a no-op
        await notifier.loadNextPage();
        expect(notifier.state.items.length, 1);
      });
    });

    group('deleteItem', () {
      test('removes item from state and updates total', () async {
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [item1, item2],
          total: 2,
          page: 1,
          limit: 20,
        ));
        stubService.stubGetStats(
            const LibraryStats(totalItems: 1, totalCards: 1, foilItems: 0));
        await notifier.loadFirstPage();

        await notifier.deleteItem('li1');

        expect(notifier.state.items.length, 1);
        expect(notifier.state.items.first.id, 'li2');
        expect(notifier.state.total, 1);
      });
    });

    group('applyFilters', () {
      test('sets filter values in state', () async {
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [],
          total: 0,
          page: 1,
          limit: 20,
        ));

        notifier.applyFilters(
          condition: 'near_mint',
          foil: true,
          locationId: 'loc1',
        );
        // applyFilters calls loadFirstPage internally — wait for it
        await Future.delayed(Duration.zero);

        expect(notifier.state.filterCondition, 'near_mint');
        expect(notifier.state.filterFoil, isTrue);
        expect(notifier.state.filterLocationId, 'loc1');
      });

      test('clearFilters resets all filter values to null', () async {
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [],
          total: 0,
          page: 1,
          limit: 20,
        ));
        notifier.applyFilters(condition: 'near_mint', foil: true);
        await Future.delayed(Duration.zero);

        notifier.clearFilters();
        await Future.delayed(Duration.zero);

        expect(notifier.state.filterCondition, isNull);
        expect(notifier.state.filterFoil, isNull);
        expect(notifier.state.filterLocationId, isNull);
      });
    });

    group('hasActiveFilters', () {
      test('returns false when no filters set', () {
        expect(notifier.hasActiveFilters, isFalse);
      });

      test('returns true when condition filter set', () async {
        stubService.stubGetItems(
            const LibraryItemListResponse(items: [], total: 0, page: 1, limit: 20));
        notifier.applyFilters(condition: 'near_mint');
        expect(notifier.hasActiveFilters, isTrue);
      });

      test('returns true when foil filter set', () async {
        stubService.stubGetItems(
            const LibraryItemListResponse(items: [], total: 0, page: 1, limit: 20));
        notifier.applyFilters(foil: true);
        expect(notifier.hasActiveFilters, isTrue);
      });

      test('returns true when locationId filter set', () async {
        stubService.stubGetItems(
            const LibraryItemListResponse(items: [], total: 0, page: 1, limit: 20));
        notifier.applyFilters(locationId: 'loc1');
        expect(notifier.hasActiveFilters, isTrue);
      });
    });

    group('loadLocations', () {
      const loc1 = Location(
        id: 'loc1',
        name: 'Binder 1',
        locationType: LocationType.binder,
        itemCount: 5,
        createdAt: '2026-01-01T00:00:00Z',
        updatedAt: '2026-01-01T00:00:00Z',
      );

      test('loads locations into state', () async {
        stubService.stubGetLocations([loc1]);

        await notifier.loadLocations();

        expect(notifier.state.locations.length, 1);
        expect(notifier.state.locations.first.id, 'loc1');
      });

      test('silently handles errors', () async {
        // _locationsResult not stubbed → throws internally, should not throw

        await notifier.loadLocations();

        expect(notifier.state.locations, isEmpty);
      });
    });

    group('loadStats', () {
      test('loads stats into state', () async {
        stubService.stubGetStats(
            const LibraryStats(totalItems: 50, totalCards: 40, foilItems: 5));

        await notifier.loadStats();

        expect(notifier.state.stats?.totalItems, 50);
        expect(notifier.state.stats?.totalCards, 40);
      });

      test('silently handles errors', () async {
        // _statsResult not stubbed → throws internally

        await notifier.loadStats();

        expect(notifier.state.stats, isNull);
      });
    });

    group('clearSearch', () {
      test('resets searchQuery a string vacío', () async {
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [item1],
          total: 1,
          page: 1,
          limit: 20,
        ));
        await notifier.loadFirstPage(search: 'bolt');
        expect(notifier.state.searchQuery, 'bolt');

        notifier.clearSearch();

        expect(notifier.state.searchQuery, '');
      });

      test('setea items vacíos e isLoading true', () async {
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [item1, item2],
          total: 2,
          page: 1,
          limit: 20,
        ));
        await notifier.loadFirstPage();
        expect(notifier.state.items, isNotEmpty);

        notifier.clearSearch();

        expect(notifier.state.items, isEmpty);
        expect(notifier.state.isLoading, isTrue);
      });

      test('no dispara una nueva carga al API', () async {
        stubService.stubGetItems(const LibraryItemListResponse(
          items: [item1],
          total: 1,
          page: 1,
          limit: 20,
        ));
        await notifier.loadFirstPage();
        final callsBefore = stubService.searchCalls.length;

        notifier.clearSearch();

        expect(stubService.searchCalls.length, callsBefore); // sin llamada extra
      });
    });
  });
}

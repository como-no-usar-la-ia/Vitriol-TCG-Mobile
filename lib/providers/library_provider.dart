import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../models/library.dart';
import '../models/cached_library_item.dart';
import '../services/library_service.dart';
import '../services/library_cache_service.dart';

part 'library_provider.freezed.dart';

@freezed
class LibraryState with _$LibraryState {
  const factory LibraryState({
    @Default([]) List<LibraryItem> items,
    @Default(0) int total,
    @Default(1) int currentPage,
    @Default(false) bool isLoading,
    @Default(false) bool hasMore,
    String? error,
    @Default([]) List<Location> locations,
    LibraryStats? stats,
    @Default('') String searchQuery,
    String? filterCondition,
    bool? filterFoil,
    String? filterLocationId,
    /// ID of item currently being updated (for loading spinner)
    String? updatingItemId,
  }) = _LibraryState;
}

/// Provider for the cache service
final libraryCacheServiceProvider = Provider<LibraryCacheService?>((ref) {
  return null; // Will be overridden in main.dart
});

class LibraryNotifier extends StateNotifier<LibraryState> {
  final LibraryService _service;
  final LibraryCacheService? _cacheService;
  static const _pageSize = 20;
  static const _maxRamPages = 3; // ~60 items max in RAM

  LibraryNotifier(this._service, this._cacheService) : super(const LibraryState());

  /// Gets the current filter hash for cache lookups
  String get _currentFilterHash => CachedLibraryItem.generateFilterHash(
    searchQuery: state.searchQuery,
    condition: state.filterCondition,
    foil: state.filterFoil,
    locationId: state.filterLocationId,
  );

  Future<void> loadFirstPage({String? search}) async {
    final query = search ?? state.searchQuery;
    final filterHash = CachedLibraryItem.generateFilterHash(
      searchQuery: query,
      condition: state.filterCondition,
      foil: state.filterFoil,
      locationId: state.filterLocationId,
    );

    state = LibraryState(
      isLoading: true,
      locations: state.locations,
      stats: state.stats,
      searchQuery: query,
      filterCondition: state.filterCondition,
      filterFoil: state.filterFoil,
      filterLocationId: state.filterLocationId,
    );

    // Try cache first
    if (_cacheService != null) {
      final cachedItems = _cacheService.getPage(
        pageNumber: 1,
        filterHash: filterHash,
      );
      if (cachedItems != null && cachedItems.isNotEmpty) {
        final cachedTotal = _cacheService.getTotalCount(filterHash) ?? cachedItems.length;
        state = state.copyWith(
          items: cachedItems,
          total: cachedTotal,
          currentPage: 1,
          isLoading: false,
          hasMore: cachedItems.length < cachedTotal,
          error: null,
        );
        // Background refresh
        _backgroundRefresh(page: 1, filterHash: filterHash);
        return;
      }
    }

    // Fetch from API
    try {
      final result = await _service.getItems(
        page: 1,
        limit: _pageSize,
        search: query.isNotEmpty ? query : null,
        condition: state.filterCondition,
        isFoil: state.filterFoil,
        locationId: state.filterLocationId,
      );

      // Store in cache
      if (_cacheService != null) {
        await _cacheService.storePage(
          items: result.items,
          pageNumber: 1,
          filterHash: filterHash,
          totalCount: result.total,
        );
      }

      state = state.copyWith(
        items: result.items,
        total: result.total,
        currentPage: 1,
        isLoading: false,
        hasMore: result.items.length < result.total,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadNextPage() async {
    if (state.isLoading || !state.hasMore) return;

    final nextPage = state.currentPage + 1;
    final filterHash = _currentFilterHash;

    // Try cache first
    if (_cacheService != null) {
      final cachedItems = _cacheService.getPage(
        pageNumber: nextPage,
        filterHash: filterHash,
      );
      if (cachedItems != null && cachedItems.isNotEmpty) {
        final updated = _applySlidingWindow([...state.items, ...cachedItems]);
        state = state.copyWith(
          items: updated,
          currentPage: nextPage,
          hasMore: updated.length < state.total,
        );
        // Background refresh
        _backgroundRefresh(page: nextPage, filterHash: filterHash);
        return;
      }
    }

    // Fetch from API
    state = state.copyWith(isLoading: true);
    try {
      final result = await _service.getItems(
        page: nextPage,
        limit: _pageSize,
        search: state.searchQuery.isNotEmpty ? state.searchQuery : null,
        condition: state.filterCondition,
        isFoil: state.filterFoil,
        locationId: state.filterLocationId,
      );

      // Store in cache
      if (_cacheService != null) {
        await _cacheService.storePage(
          items: result.items,
          pageNumber: nextPage,
          filterHash: filterHash,
          totalCount: result.total,
        );
      }

      final updated = _applySlidingWindow([...state.items, ...result.items]);
      state = state.copyWith(
        items: updated,
        currentPage: nextPage,
        isLoading: false,
        hasMore: updated.length < result.total,
        total: result.total,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Applies sliding window to keep only max pages in RAM
  List<LibraryItem> _applySlidingWindow(List<LibraryItem> items) {
    const maxItems = _maxRamPages * _pageSize;
    if (items.length <= maxItems) return items;
    // Keep the most recent items
    return items.sublist(items.length - maxItems);
  }

  /// Background refresh of a page (silent, doesn't update UI on error)
  Future<void> _backgroundRefresh({required int page, required String filterHash}) async {
    try {
      final result = await _service.getItems(
        page: page,
        limit: _pageSize,
        search: state.searchQuery.isNotEmpty ? state.searchQuery : null,
        condition: state.filterCondition,
        isFoil: state.filterFoil,
        locationId: state.filterLocationId,
      );

      if (_cacheService != null) {
        await _cacheService.storePage(
          items: result.items,
          pageNumber: page,
          filterHash: filterHash,
          totalCount: result.total,
        );
      }

      // Update state if we're still on the same page and filter
      if (state.currentPage == page && _currentFilterHash == filterHash) {
        // Replace items for this page in state
        final startIdx = (page - 1) * _pageSize;
        final newItems = List<LibraryItem>.from(state.items);

        // Only update if we have the items in RAM
        if (startIdx < newItems.length) {
          for (var i = 0; i < result.items.length && startIdx + i < newItems.length; i++) {
            newItems[startIdx + i] = result.items[i];
          }
          state = state.copyWith(items: newItems, total: result.total);
        }
      }
    } catch (e) {
      debugPrint('[LibraryProvider] Error en background refresh: $e');
    }
  }

  Future<void> refresh() => loadFirstPage();

  Future<void> deleteItem(String itemId) async {
    await _service.deleteItem(itemId);
    state = state.copyWith(
      items: state.items.where((i) => i.id != itemId).toList(),
      total: state.total - 1,
    );
    // Invalidate in cache
    if (_cacheService != null) {
      await _cacheService.invalidateItem(itemId);
    }
    await loadStats();
  }

  Future<void> updateItem(String itemId, UpdateLibraryItemRequest request) async {
    final updated = await _service.updateItem(itemId, request);
    state = state.copyWith(
      items: state.items.map((i) => i.id == itemId ? updated : i).toList(),
    );
    // Update in cache
    if (_cacheService != null) {
      await _cacheService.updateItem(updated);
    }
    await loadStats();
  }

  /// Updates only the quantity of an item (for quick +/- updates)
  Future<void> updateItemQuantity(String itemId, int newQuantity) async {
    // Set loading state for this specific item
    state = state.copyWith(updatingItemId: itemId);

    try {
      final request = UpdateLibraryItemRequest(quantity: newQuantity);
      final updated = await _service.updateItem(itemId, request);

      state = state.copyWith(
        items: state.items.map((i) => i.id == itemId ? updated : i).toList(),
        updatingItemId: null,
      );

      // Update in cache
      if (_cacheService != null) {
        await _cacheService.updateItem(updated);
      }

      await loadStats();
    } catch (e) {
      state = state.copyWith(updatingItemId: null);
      rethrow;
    }
  }

  Future<void> addItem(AddLibraryItemRequest request) async {
    await _service.addItem(request);
    // Clear cache for current filter since we added a new item
    if (_cacheService != null) {
      await _cacheService.clearForFilter(_currentFilterHash);
    }
    await loadFirstPage();
    await loadStats();
  }

  Future<void> loadLocations() async {
    try {
      final locations = await _service.getLocations();
      state = state.copyWith(locations: locations);
    } catch (e) {
      debugPrint('[LibraryProvider] Error cargando stats: $e');
    }
  }

  Future<void> loadStats() async {
    try {
      final stats = await _service.getStats();
      state = state.copyWith(stats: stats);
    } catch (e) {
      debugPrint('[LibraryProvider] Error cargando stats (sliding window): $e');
    }
  }

  void applyFilters({
    String? condition,
    bool? foil,
    String? locationId,
  }) {
    state = state.copyWith(
      filterCondition: condition,
      filterFoil: foil,
      filterLocationId: locationId,
    );
    loadFirstPage();
  }

  void clearFilters() {
    state = state.copyWith(
      filterCondition: null,
      filterFoil: null,
      filterLocationId: null,
    );
    loadFirstPage();
  }

  /// Limpia el searchQuery y marca isLoading=true para que el próximo
  /// render muestre el spinner en vez del empty state.
  /// Llamar desde dispose() de pantallas que usan búsqueda local.
  void clearSearch() {
    state = state.copyWith(searchQuery: '', items: [], isLoading: true);
  }

  bool get hasActiveFilters =>
      state.filterCondition != null ||
      state.filterFoil != null ||
      state.filterLocationId != null;
}

final libraryNotifierProvider =
    StateNotifierProvider<LibraryNotifier, LibraryState>((ref) {
  final cacheService = ref.watch(libraryCacheServiceProvider);
  return LibraryNotifier(ref.watch(libraryServiceProvider), cacheService);
});

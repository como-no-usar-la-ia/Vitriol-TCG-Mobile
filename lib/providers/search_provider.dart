import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../models/game.dart';
import '../models/search.dart';
import '../services/game_service.dart';
import '../services/search_service.dart';

part 'search_provider.freezed.dart';

enum SearchScope { catalog, collection }

@freezed
class SearchState with _$SearchState {
  const factory SearchState({
    @Default('') String query,
    @Default(SearchScope.catalog) SearchScope scope,
    String? gameId,
    @Default([]) List<Game> games,
    @Default([]) List<HybridSearchResult> catalogResults,
    @Default([]) List<CollectionSearchResult> collectionResults,
    @Default(false) bool isLoading,
    @Default(false) bool hasSearched,
    String? error,
  }) = _SearchState;
}

class SearchNotifier extends StateNotifier<SearchState> {
  final SearchService _searchService;
  final GameService _gameService;

  SearchNotifier(this._searchService, this._gameService)
      : super(const SearchState());

  Future<void> loadGames() async {
    try {
      final games = await _gameService.getGames();
      state = state.copyWith(games: games);
    } catch (e) {
      debugPrint('[SearchProvider] Error cargando juegos: $e');
    }
  }

  Future<void> search(String query) async {
    state = state.copyWith(query: query);
    if (query.trim().isEmpty) {
      state = state.copyWith(
        catalogResults: [],
        collectionResults: [],
        hasSearched: false,
        error: null,
      );
      return;
    }
    await _doSearch();
  }

  Future<void> setScope(SearchScope scope) async {
    state = state.copyWith(scope: scope);
    if (state.query.trim().isNotEmpty) {
      await _doSearch();
    }
  }

  Future<void> setGameFilter(String? gameId) async {
    state = state.copyWith(gameId: gameId);
    if (state.query.trim().isNotEmpty) {
      await _doSearch();
    }
  }

  void clearResults() {
    state = state.copyWith(
      query: '',
      catalogResults: [],
      collectionResults: [],
      hasSearched: false,
      error: null,
    );
  }

  // ========== Búsquedas puntuales (sin estado) ==========

  Future<List<CardSearchResult>> getCardNames(String query, {int limit = 10}) {
    return _searchService.getCardNames(query, limit: limit);
  }

  Future<List<CardVersion>> getCardVersions(String name) {
    return _searchService.getCardVersions(name);
  }

  Future<CardVersion?> getCardBySet(String setCode, String collectorNumber) {
    return _searchService.getCardBySet(setCode, collectorNumber);
  }

  Future<void> _doSearch() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      if (state.scope == SearchScope.catalog) {
        // Use hybrid search for catalog
        final response = await _searchService.searchHybrid(
          query: state.query,
          gameId: state.gameId,
        );
        state = state.copyWith(
          catalogResults: response.results,
          isLoading: false,
          hasSearched: true,
        );
      } else {
        final response = await _searchService.searchCollection(
          state.query,
          gameId: state.gameId,
        );
        state = state.copyWith(
          collectionResults: response.results,
          isLoading: false,
          hasSearched: true,
        );
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString(), hasSearched: true);
    }
  }
}

final searchNotifierProvider =
    StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  return SearchNotifier(
    ref.watch(searchServiceProvider),
    ref.watch(gameServiceProvider),
  );
});

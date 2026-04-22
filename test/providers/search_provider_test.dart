import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/models/game.dart';
import 'package:mtcg_mobile/models/search.dart';
import 'package:mtcg_mobile/providers/search_provider.dart';
import 'package:mtcg_mobile/services/game_service.dart';
import 'package:mtcg_mobile/services/search_service.dart';

class StubSearchService extends Fake implements SearchService {
  HybridSearchResponse? _catalogResult;
  CollectionSearchResponse? _collectionResult;
  Exception? _searchError;
  String? _lastGameId;

  void stubCatalog(HybridSearchResponse r) => _catalogResult = r;
  void stubCollection(CollectionSearchResponse r) => _collectionResult = r;
  void stubError(Exception e) => _searchError = e;

  @override
  Future<List<CardSearchResult>> getCardNames(String query,
      {int limit = 10}) async =>
      throw UnimplementedError();

  @override
  Future<List<CardVersion>> getCardVersions(String name) async =>
      throw UnimplementedError();

  @override
  Future<SemanticSearchResponse> searchCatalog(
    String query, {
    int limit = 20,
    String? gameId,
  }) async =>
      throw UnimplementedError();

  @override
  Future<HybridSearchResponse> searchHybrid({
    required String query,
    int limit = 20,
    String? gameId,
    String? formatName,
    double minSimilarity = 0.3,
  }) async {
    _lastGameId = gameId;
    if (_searchError != null) throw _searchError!;
    return _catalogResult!;
  }

  @override
  Future<CollectionSearchResponse> searchCollection(
    String query, {
    int limit = 20,
    String? gameId,
  }) async {
    _lastGameId = gameId;
    if (_searchError != null) throw _searchError!;
    return _collectionResult!;
  }
}

class StubGameService extends Fake implements GameService {
  List<Game>? _gamesResult;
  Exception? _gamesError;

  void stubGetGames(List<Game> g) => _gamesResult = g;
  void stubGetGamesError(Exception e) => _gamesError = e;

  @override
  Future<List<Game>> getGames() async {
    if (_gamesError != null) throw _gamesError!;
    return _gamesResult ?? [];
  }

  @override
  Future<List<GameFormat>> getFormats(String gameId) async =>
      throw UnimplementedError();
}

void main() {
  late StubSearchService stubSearch;
  late StubGameService stubGame;
  late SearchNotifier notifier;

  const game1 = Game(
    id: 'g1',
    code: 'mtg',
    name: 'Magic: The Gathering',
    isActive: true,
  );

  const catalogResult1 = HybridSearchResult(
    id: 'c1',
    canonicalName: 'Lightning Bolt',
    hybridScore: 0.95,
    source: 'hybrid',
  );

  const collectionResult1 = CollectionSearchResult(
    canonicalName: 'Lightning Bolt',
    similarity: 0.95,
    totalQuantity: 4,
    totalPrintings: 2,
  );

  const catalogMetadata = HybridSearchMetadata(
    searchType: 'hybrid',
    fulltextCount: 1,
    semanticCount: 1,
    fulltextWeight: 0.5,
    semanticWeight: 0.5,
  );

  setUp(() {
    stubSearch = StubSearchService();
    stubGame = StubGameService();
    notifier = SearchNotifier(stubSearch, stubGame);
  });

  group('SearchNotifier', () {
    group('loadGames', () {
      test('loads games into state', () async {
        stubGame.stubGetGames([game1]);

        await notifier.loadGames();

        expect(notifier.state.games.length, 1);
        expect(notifier.state.games.first.code, 'mtg');
      });

      test('silently ignores errors', () async {
        stubGame.stubGetGamesError(Exception('network error'));

        await notifier.loadGames();

        expect(notifier.state.games, isEmpty);
      });
    });

    group('search', () {
      test('catalog search - returns results and sets hasSearched', () async {
        stubSearch.stubCatalog(const HybridSearchResponse(
          query: 'bolt',
          total: 1,
          results: [catalogResult1],
          metadata: catalogMetadata,
        ));

        await notifier.search('bolt');

        expect(notifier.state.catalogResults.length, 1);
        expect(notifier.state.catalogResults.first.canonicalName,
            'Lightning Bolt');
        expect(notifier.state.hasSearched, isTrue);
        expect(notifier.state.isLoading, isFalse);
        expect(notifier.state.error, isNull);
      });

      test('empty query - clears results without searching', () async {
        // Set up some initial results
        stubSearch.stubCatalog(const HybridSearchResponse(
            query: 'bolt',
            total: 1,
            results: [catalogResult1],
            metadata: catalogMetadata));
        await notifier.search('bolt');
        expect(notifier.state.catalogResults, isNotEmpty);

        // Now clear
        await notifier.search('');

        expect(notifier.state.catalogResults, isEmpty);
        expect(notifier.state.hasSearched, isFalse);
        expect(notifier.state.query, '');
      });

      test('whitespace-only query - clears results', () async {
        await notifier.search('   ');
        expect(notifier.state.hasSearched, isFalse);
      });

      test('error - sets error and hasSearched=true', () async {
        stubSearch.stubError(Exception('search error'));

        await notifier.search('bolt');

        expect(notifier.state.error, isNotNull);
        expect(notifier.state.hasSearched, isTrue);
        expect(notifier.state.isLoading, isFalse);
      });
    });

    group('setScope', () {
      test('switches to collection scope and re-searches', () async {
        stubSearch.stubCatalog(const HybridSearchResponse(
            query: 'bolt',
            total: 1,
            results: [catalogResult1],
            metadata: catalogMetadata));
        await notifier.search('bolt');

        stubSearch.stubCollection(const CollectionSearchResponse(
          query: 'bolt',
          total: 1,
          results: [collectionResult1],
        ));

        await notifier.setScope(SearchScope.collection);

        expect(notifier.state.scope, SearchScope.collection);
        expect(notifier.state.collectionResults.length, 1);
      });

      test('does not re-search when query is empty', () async {
        // query is empty by default
        await notifier.setScope(SearchScope.collection);

        expect(notifier.state.scope, SearchScope.collection);
        expect(notifier.state.hasSearched, isFalse);
      });
    });

    group('setGameFilter', () {
      test('sets gameId and re-searches when query is set', () async {
        stubSearch.stubCatalog(const HybridSearchResponse(
            query: 'bolt',
            total: 1,
            results: [catalogResult1],
            metadata: catalogMetadata));
        await notifier.search('bolt');

        await notifier.setGameFilter('g1');

        expect(notifier.state.gameId, 'g1');
        expect(stubSearch._lastGameId, 'g1');
      });

      test('clears gameId with null', () async {
        stubSearch.stubCatalog(const HybridSearchResponse(
            query: 'bolt',
            total: 1,
            results: [catalogResult1],
            metadata: catalogMetadata));
        await notifier.search('bolt');
        await notifier.setGameFilter('g1');

        await notifier.setGameFilter(null);

        expect(notifier.state.gameId, isNull);
        expect(stubSearch._lastGameId, isNull);
      });
    });

    group('clearResults', () {
      test('resets everything to initial state', () async {
        stubSearch.stubCatalog(const HybridSearchResponse(
            query: 'bolt',
            total: 1,
            results: [catalogResult1],
            metadata: catalogMetadata));
        await notifier.search('bolt');
        expect(notifier.state.hasSearched, isTrue);

        notifier.clearResults();

        expect(notifier.state.query, '');
        expect(notifier.state.catalogResults, isEmpty);
        expect(notifier.state.hasSearched, isFalse);
        expect(notifier.state.error, isNull);
      });
    });

    group('SearchState', () {
      test('default values', () {
        const state = SearchState();
        expect(state.query, '');
        expect(state.scope, SearchScope.catalog);
        expect(state.gameId, isNull);
        expect(state.games, isEmpty);
        expect(state.catalogResults, isEmpty);
        expect(state.collectionResults, isEmpty);
        expect(state.isLoading, isFalse);
        expect(state.hasSearched, isFalse);
        expect(state.error, isNull);
      });
    });
  });
}

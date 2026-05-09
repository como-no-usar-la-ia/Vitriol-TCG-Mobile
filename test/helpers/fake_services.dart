import 'dart:async';
import 'package:dio/dio.dart';
import 'package:mtcg_mobile/models/auth.dart';
import 'package:mtcg_mobile/models/library.dart';
import 'package:mtcg_mobile/models/search.dart';
import 'package:mtcg_mobile/models/game.dart';
import 'package:mtcg_mobile/models/deck.dart';
import 'package:mtcg_mobile/services/auth_service.dart';
import 'package:mtcg_mobile/services/deck_service.dart';
import 'package:mtcg_mobile/services/library_service.dart';
import 'package:mtcg_mobile/services/search_service.dart';
import 'package:mtcg_mobile/services/game_service.dart';

/// Creates a minimal Dio instance for fake services.
/// All methods are overridden so this Dio is never actually used.
Dio _createMockDio() {
  return Dio(BaseOptions(baseUrl: 'http://test.local'));
}

/// Fake AuthService for widget tests.
/// Stub methods to control behavior in tests.
class FakeAuthService extends AuthService {
  TokenResponse? _stubLoginResponse;
  Object? _stubLoginError;
  UserResponse? _stubMeResponse;
  Object? _stubLogoutError;
  Completer<void>? _loginCompleter;

  final List<(String, String)> loginCalls = [];

  FakeAuthService() : super(_createMockDio());

  void stubLogin(TokenResponse response) {
    _stubLoginResponse = response;
    _stubLoginError = null;
  }

  void stubLoginError(Object error) {
    _stubLoginError = error;
    _stubLoginResponse = null;
  }

  void stubLoginPending() {
    _loginCompleter = Completer<void>();
  }

  void completeLoginPending() {
    _loginCompleter?.complete();
  }

  void stubMe(UserResponse user) {
    _stubMeResponse = user;
  }

  void stubLogoutError(Object error) {
    _stubLogoutError = error;
  }

  void reset() {
    _stubLoginResponse = null;
    _stubLoginError = null;
    _stubMeResponse = null;
    _stubLogoutError = null;
    _loginCompleter = null;
    loginCalls.clear();
  }

  @override
  Future<TokenResponse> login(String email, String password) async {
    loginCalls.add((email, password));
    if (_loginCompleter != null && !_loginCompleter!.isCompleted) {
      await _loginCompleter!.future;
    }
    if (_stubLoginError != null) throw _stubLoginError!;
    if (_stubLoginResponse != null) return _stubLoginResponse!;
    throw StateError('FakeAuthService.login not stubbed');
  }

  @override
  Future<UserResponse> me() async {
    if (_stubMeResponse != null) return _stubMeResponse!;
    // Default user when not stubbed
    return UserResponse(
      id: 'fake-user-id',
      userId: 'fake-user-id',
      tenantId: 'fake-tenant',
      email: 'test@example.com',
      role: 'user',
      isActive: true,
      isVerified: true,
      createdAt: DateTime.now().toIso8601String(),
    );
  }

  @override
  Future<void> logout() async {
    if (_stubLogoutError != null) throw _stubLogoutError!;
  }
}

/// Fake LibraryService for widget tests.
class FakeLibraryService extends LibraryService {
  LibraryItemListResponse? _stubGetItemsResponse;
  Object? _stubGetItemsError;
  // Error lanzado solo cuando search != null (simula fallo de red en búsqueda)
  Object? _stubSearchError;
  Completer<void>? _getItemsCompleter;

  LibraryStats? _stubStats;
  List<Location>? _stubLocations;
  Object? _stubDeleteError;

  /// Registra todos los valores de `search` pasados a getItems().
  final List<String?> searchCalls = [];

  FakeLibraryService() : super(_createMockDio());

  void stubGetItems(LibraryItemListResponse response) {
    _stubGetItemsResponse = response;
    _stubGetItemsError = null;
  }

  void stubGetItemsEmpty() {
    stubGetItems(const LibraryItemListResponse(items: [], total: 0, page: 1, limit: 20));
  }

  void stubGetItemsError(Object error) {
    _stubGetItemsError = error;
    _stubGetItemsResponse = null;
  }

  /// Stub que solo falla cuando se pasa un search query (simula offline durante búsqueda).
  void stubSearchError(Object error) {
    _stubSearchError = error;
  }

  void stubGetItemsPending() {
    _getItemsCompleter = Completer<void>();
  }

  void completeGetItemsPending() {
    _getItemsCompleter?.complete();
  }

  void stubStats(LibraryStats stats) {
    _stubStats = stats;
  }

  void stubLocations(List<Location> locations) {
    _stubLocations = locations;
  }

  void stubDeleteError(Object error) {
    _stubDeleteError = error;
  }

  void reset() {
    _stubGetItemsResponse = null;
    _stubGetItemsError = null;
    _stubSearchError = null;
    _getItemsCompleter = null;
    _stubStats = null;
    _stubLocations = null;
    _stubDeleteError = null;
    searchCalls.clear();
  }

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
    if (_getItemsCompleter != null && !_getItemsCompleter!.isCompleted) {
      await _getItemsCompleter!.future;
    }
    if (_stubGetItemsError != null) throw _stubGetItemsError!;
    if (search != null && search.isNotEmpty && _stubSearchError != null) {
      throw _stubSearchError!;
    }
    if (_stubGetItemsResponse != null) return _stubGetItemsResponse!;
    // Default empty response
    return const LibraryItemListResponse(items: [], total: 0, page: 1, limit: 20);
  }

  @override
  Future<LibraryStats> getStats() async {
    if (_stubStats != null) return _stubStats!;
    return const LibraryStats(totalItems: 0, totalCards: 0, foilItems: 0);
  }

  @override
  Future<List<Location>> getLocations() async {
    if (_stubLocations != null) return _stubLocations!;
    return [];
  }

  @override
  Future<void> deleteItem(String itemId) async {
    if (_stubDeleteError != null) throw _stubDeleteError!;
  }
}

/// Fake SearchService for widget tests.
class FakeSearchService extends SearchService {
  List<CardSearchResult>? _stubCardNames;
  List<CardVersion>? _stubCardVersions;
  HybridSearchResponse? _stubCatalogSearch;
  CollectionSearchResponse? _stubCollectionSearch;
  CardVersion? _stubCardBySet;
  Object? _stubError;

  FakeSearchService() : super(_createMockDio());

  void stubCardNames(List<CardSearchResult> results) {
    _stubCardNames = results;
  }

  void stubCardVersions(List<CardVersion> versions) {
    _stubCardVersions = versions;
  }

  void stubCatalogSearch(HybridSearchResponse response) {
    _stubCatalogSearch = response;
  }

  void stubCollectionSearch(CollectionSearchResponse response) {
    _stubCollectionSearch = response;
  }

  void stubCardBySet(CardVersion? version) {
    _stubCardBySet = version;
  }

  void stubError(Object error) {
    _stubError = error;
  }

  void reset() {
    _stubCardNames = null;
    _stubCardVersions = null;
    _stubCatalogSearch = null;
    _stubCollectionSearch = null;
    _stubCardBySet = null;
    _stubError = null;
  }

  @override
  Future<List<CardSearchResult>> getCardNames(String query, {int limit = 10}) async {
    if (_stubError != null) throw _stubError!;
    if (_stubCardNames != null) return _stubCardNames!;
    return [];
  }

  @override
  Future<List<CardVersion>> getCardVersions(String name) async {
    if (_stubError != null) throw _stubError!;
    if (_stubCardVersions != null) return _stubCardVersions!;
    return [];
  }

  @override
  Future<SemanticSearchResponse> searchCatalog(String query, {int limit = 20, String? gameId}) async {
    throw UnimplementedError('Use searchHybrid instead');
  }

  @override
  Future<HybridSearchResponse> searchHybrid({
    required String query,
    int limit = 20,
    String? gameId,
    String? formatName,
    double minSimilarity = 0.3,
  }) async {
    if (_stubError != null) throw _stubError!;
    if (_stubCatalogSearch != null) return _stubCatalogSearch!;
    return HybridSearchResponse(
      query: query,
      results: [],
      total: 0,
      metadata: const HybridSearchMetadata(
        searchType: 'hybrid',
        fulltextCount: 0,
        semanticCount: 0,
        fulltextWeight: 0.5,
        semanticWeight: 0.5,
      ),
    );
  }

  @override
  Future<CollectionSearchResponse> searchCollection(String query, {int limit = 20, String? gameId}) async {
    if (_stubError != null) throw _stubError!;
    if (_stubCollectionSearch != null) return _stubCollectionSearch!;
    return CollectionSearchResponse(query: query, total: 0, results: []);
  }

  @override
  Future<CardVersion?> getCardBySet(String setCode, String collectorNumber) async {
    if (_stubError != null) throw _stubError!;
    return _stubCardBySet;
  }
}

/// Fake GameService for widget tests.
class FakeDeckService extends DeckService {
  List<Deck> _stubDecks = [];
  Object? _stubError;

  FakeDeckService() : super(_createMockDio());

  void stubDecks(List<Deck> decks) {
    _stubDecks = decks;
    _stubError = null;
  }

  void stubError(Object error) {
    _stubError = error;
  }

  void reset() {
    _stubDecks = [];
    _stubError = null;
  }

  @override
  Future<List<Deck>> getDecks({
    bool includeArchived = false,
    String? locationId,
  }) async {
    if (_stubError != null) throw _stubError!;
    return includeArchived
        ? _stubDecks
        : _stubDecks.where((d) => !d.isArchived).toList();
  }
}

class FakeGameService extends GameService {
  List<Game>? _stubGames;
  List<GameFormat>? _stubFormats;
  GameConfig? _stubConfig;
  Object? _stubConfigError;

  FakeGameService() : super(_createMockDio());

  void stubGames(List<Game> games) {
    _stubGames = games;
  }

  void stubFormats(List<GameFormat> formats) {
    _stubFormats = formats;
  }

  void stubGameConfig(GameConfig config) {
    _stubConfig = config;
    _stubConfigError = null;
  }

  void stubGameConfigError(Object error) {
    _stubConfigError = error;
    _stubConfig = null;
  }

  void reset() {
    _stubGames = null;
    _stubFormats = null;
    _stubConfig = null;
    _stubConfigError = null;
  }

  @override
  Future<List<Game>> getGames() async {
    if (_stubGames != null) return _stubGames!;
    return [];
  }

  @override
  Future<List<GameFormat>> getFormats(String gameId) async {
    if (_stubFormats != null) return _stubFormats!;
    return [];
  }

  @override
  Future<GameConfig> getGameConfig(String gameId) async {
    if (_stubConfigError != null) throw _stubConfigError!;
    if (_stubConfig != null) return _stubConfig!;
    throw StateError('FakeGameService.getGameConfig not stubbed');
  }
}

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api/api_error.dart';
import '../core/api/client.dart';
import '../models/deck.dart';
import '../models/deck_analysis.dart';
import '../models/deck_card.dart';
import '../models/deck_suggestions.dart';
import '../models/deck_validation.dart';
import '../models/library.dart';

class DeckService {
  final Dio _dio;

  DeckService(this._dio);

  Future<List<Deck>> getDecks({
    bool includeArchived = false,
    String? locationId,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/decks',
        queryParameters: {
          'include_archived': includeArchived,
          if (locationId != null) 'location_id': locationId,
        },
      );
      final data = response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0));
      final items = data['items'] as List<dynamic>;
      return items
          .map((e) => Deck.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<Deck> createDeck(CreateDeckRequest req) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/decks',
        data: req.toJson(),
      );
      return Deck.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<Deck> updateDeck(String id, UpdateDeckRequest req) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '/decks/$id',
        data: req.toJson(),
      );
      return Deck.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<void> deleteDeck(String id) async {
    try {
      await _dio.delete('/decks/$id');
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<Deck> getDeck(String id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/decks/$id');
      return Deck.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<LibraryItemListResponse> getDeckItems(
    String deckId, {
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/decks/$deckId/items',
        queryParameters: {'page': page, 'limit': limit},
      );
      return LibraryItemListResponse.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<DeckStats> getDeckStats(String deckId) async {
    try {
      final response =
          await _dio.get<Map<String, dynamic>>('/decks/$deckId/stats');
      return DeckStats.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  // ========== Deckbuilder Methods ==========

  /// POST /decks/:id/validate?format_name=X
  Future<DeckValidation> validateDeck(String deckId, String formatName) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/decks/$deckId/validate',
        queryParameters: {'format_name': formatName},
      );
      return DeckValidation.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  /// GET /decks/:id/analyze
  Future<DeckAnalysis> analyzeDeck(String deckId) async {
    try {
      final response =
          await _dio.get<Map<String, dynamic>>('/decks/$deckId/analyze');
      return DeckAnalysis.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  /// GET /rules/{gameCode}/legality/{cardName}
  /// Retorna Map<formatCode, status> ej: {"commander": "banned", "standard": "legal"}
  Future<Map<String, String>> getCardLegality(
      String gameCode, String cardName) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/rules/$gameCode/legality/${Uri.encodeComponent(cardName)}',
      );
      final data = response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0));
      final legalities = data['legalities'] as List<dynamic>;
      return Map.fromEntries(
        legalities.map((l) => MapEntry(
              l['format_code'] as String,
              l['status'] as String,
            )),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  // ========== DeckCard Methods — lista abstracta del mazo ==========

  Future<DeckCardListResponse> getDeckCards(
    String deckId, {
    int page = 1,
    int limit = 200,
    bool? isSideboard,
    bool onlyProxies = false,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/decks/$deckId/cards',
        queryParameters: {
          'page': page,
          'limit': limit,
          if (isSideboard != null) 'is_sideboard': isSideboard,
          if (onlyProxies) 'only_proxies': true,
        },
      );
      return DeckCardListResponse.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<DeckCard> addDeckCard(String deckId, DeckCardCreateRequest req) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/decks/$deckId/cards',
        data: req.toJson(),
      );
      return DeckCard.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<DeckCard> updateDeckCard(
      String deckId, String cardId, DeckCardUpdateRequest req) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '/decks/$deckId/cards/$cardId',
        data: req.toJson(),
      );
      return DeckCard.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<void> deleteDeckCard(String deckId, String cardId) async {
    try {
      await _dio.delete('/decks/$deckId/cards/$cardId');
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  /// Descarga el PDF de proxies del mazo y retorna los bytes.
  Future<List<int>> downloadProxyPdf(
    String deckId, {
    bool includeSideboard = false,
  }) async {
    try {
      final response = await _dio.get<List<int>>(
        '/decks/$deckId/proxy-pdf',
        queryParameters: {
          if (includeSideboard) 'include_sideboard': true,
        },
        options: Options(responseType: ResponseType.bytes),
      );
      return response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  /// GET /decks/:id/suggestions?limit=X
  Future<DeckSuggestions> getDeckSuggestions(String deckId,
      {int limit = 10}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/decks/$deckId/suggestions',
        queryParameters: {'limit': limit},
      );
      return DeckSuggestions.fromJson(response.data ??
          (throw const ApiError(
              message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }
}

final deckServiceProvider = Provider<DeckService>((ref) {
  return DeckService(ref.read(dioProvider));
});

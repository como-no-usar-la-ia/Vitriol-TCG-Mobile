import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api/api_error.dart';
import '../core/api/client.dart';
import '../models/search.dart';

class SearchService {
  final Dio _dio;

  SearchService(this._dio);

  Future<List<CardSearchResult>> getCardNames(String query, {int limit = 10}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/search/names',
        queryParameters: {'q': query, 'limit': limit},
      );
      final data = response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0));
      final items = data['items'] as List<dynamic>;
      return items
          .map((e) => CardSearchResult.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<List<CardVersion>> getCardVersions(String name) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/search/versions',
        queryParameters: {'name': name},
      );
      final data = response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0));
      final items = data['versions'] as List<dynamic>;
      return items
          .map((e) => CardVersion.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<SemanticSearchResponse> searchCatalog(
    String query, {
    int limit = 20,
    String? gameId,
  }) async {
    try {
      final params = <String, dynamic>{'q': query, 'limit': limit};
      if (gameId != null) params['game_id'] = gameId;
      final response = await _dio.get<Map<String, dynamic>>(
        '/search/semantic',
        queryParameters: params,
      );
      return SemanticSearchResponse.fromJson(
        response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  /// POST /search/hybrid - Combines full-text + semantic search
  Future<HybridSearchResponse> searchHybrid({
    required String query,
    int limit = 20,
    String? gameId,
    String? formatName,
    double minSimilarity = 0.3,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/search/hybrid',
        data: {
          'query': query,
          'limit': limit,
          if (gameId != null) 'game_id': gameId,
          if (formatName != null) 'format_name': formatName,
          'min_similarity': minSimilarity,
        },
      );
      return HybridSearchResponse.fromJson(
        response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  /// GET /search/by-set?set_code=X&collector_number=Y
  /// Retorna null si no se encuentra (404)
  Future<CardVersion?> getCardBySet(
    String setCode,
    String collectorNumber,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/search/by-set',
        queryParameters: {
          'set_code': setCode,
          'collector_number': collectorNumber,
        },
      );
      return CardVersion.fromJson(
        response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw parseDioError(e);
    }
  }

  Future<CollectionSearchResponse> searchCollection(
    String query, {
    int limit = 20,
    String? gameId,
  }) async {
    try {
      final params = <String, dynamic>{'q': query, 'limit': limit};
      if (gameId != null) params['game_id'] = gameId;
      final response = await _dio.get<Map<String, dynamic>>(
        '/search/my-collection',
        queryParameters: params,
      );
      return CollectionSearchResponse.fromJson(
        response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }
}

final searchServiceProvider = Provider<SearchService>((ref) {
  return SearchService(ref.read(dioProvider));
});

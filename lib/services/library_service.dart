import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api/api_error.dart';
import '../core/api/client.dart';
import '../models/library.dart';

class LibraryService {
  final Dio _dio;

  LibraryService(this._dio);

  Future<LibraryItemListResponse> getItems({
    int page = 1,
    int limit = 20,
    String? search,
    String? condition,
    bool? isFoil,
    String? locationId,
  }) async {
    try {
      final params = <String, dynamic>{
        'page': page,
        'limit': limit,
      };
      if (search != null && search.isNotEmpty) params['search'] = search;
      if (condition != null) params['condition'] = condition;
      if (isFoil != null) params['is_foil'] = isFoil;
      if (locationId != null) params['location_id'] = locationId;

      final response = await _dio.get<Map<String, dynamic>>(
        '/library/items',
        queryParameters: params,
      );
      return LibraryItemListResponse.fromJson(
        response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<LibraryItem> addItem(AddLibraryItemRequest request) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/library/items',
        data: request.toJson(),
      );
      return LibraryItem.fromJson(
        response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<LibraryItem> updateItem(
    String itemId,
    UpdateLibraryItemRequest request,
  ) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        '/library/items/$itemId',
        data: request.toJson(),
      );
      return LibraryItem.fromJson(
        response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<void> deleteItem(String itemId) async {
    try {
      await _dio.delete('/library/items/$itemId');
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<LibraryStats> getStats() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/library/stats');
      return LibraryStats.fromJson(
        response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<List<Location>> getLocations() async {
    try {
      final response = await _dio.get<List<dynamic>>('/library/locations');
      final data = response.data ?? [];
      return data
          .map((e) => Location.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }
}

final libraryServiceProvider = Provider<LibraryService>((ref) {
  return LibraryService(ref.watch(dioProvider));
});

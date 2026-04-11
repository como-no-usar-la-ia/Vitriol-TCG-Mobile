import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api/api_error.dart';
import '../core/api/client.dart';
import '../models/library.dart';

class LocationService {
  final Dio _dio;

  LocationService(this._dio);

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

  Future<Location> createLocation(
    String name,
    LocationType type, {
    String? description,
  }) async {
    try {
      final body = <String, dynamic>{
        'name': name,
        'location_type': type.name,
      };
      if (description != null && description.isNotEmpty) {
        body['description'] = description;
      }
      final response = await _dio.post<Map<String, dynamic>>(
        '/library/locations',
        data: body,
      );
      return Location.fromJson(
        response.data ??
            (throw const ApiError(
                message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<Location> updateLocation(
    String id, {
    String? name,
    LocationType? type,
    String? description,
  }) async {
    try {
      final body = <String, dynamic>{};
      if (name != null) body['name'] = name;
      if (type != null) body['location_type'] = type.name;
      if (description != null) body['description'] = description;
      final response = await _dio.put<Map<String, dynamic>>(
        '/library/locations/$id',
        data: body,
      );
      return Location.fromJson(
        response.data ??
            (throw const ApiError(
                message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<void> deleteLocation(String id) async {
    try {
      await _dio.delete('/library/locations/$id');
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<LibraryItemListResponse> getLocationItems(
    String locationId, {
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/library/locations/$locationId/items',
        queryParameters: {'page': page, 'limit': limit},
      );
      return LibraryItemListResponse.fromJson(
        response.data ??
            (throw const ApiError(
                message: 'Respuesta vacía del servidor', statusCode: 0)),
      );
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }
}

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService(ref.read(dioProvider));
});

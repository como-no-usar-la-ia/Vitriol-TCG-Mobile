import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../models/library.dart';
import '../services/location_service.dart';

part 'location_provider.freezed.dart';

@freezed
class LocationState with _$LocationState {
  const factory LocationState({
    @Default([]) List<Location> items,
    @Default(false) bool isLoading,
    String? error,
  }) = _LocationState;
}

class LocationNotifier extends StateNotifier<LocationState> {
  final LocationService _service;

  LocationNotifier(this._service) : super(const LocationState());

  Future<void> loadAll() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final locations = await _service.getLocations();
      state = state.copyWith(items: locations, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> create(
    String name,
    LocationType type, {
    String? description,
  }) async {
    await _service.createLocation(name, type, description: description);
    await loadAll();
  }

  Future<void> update(
    String id, {
    String? name,
    LocationType? type,
    String? description,
  }) async {
    await _service.updateLocation(id,
        name: name, type: type, description: description);
    await loadAll();
  }

  Future<void> delete(String id) async {
    await _service.deleteLocation(id);
    await loadAll();
  }

  Future<LibraryItemListResponse> getLocationItems(String locationId) {
    return _service.getLocationItems(locationId);
  }
}

final locationNotifierProvider =
    StateNotifierProvider<LocationNotifier, LocationState>((ref) {
  return LocationNotifier(ref.watch(locationServiceProvider));
});

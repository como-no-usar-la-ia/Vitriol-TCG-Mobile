import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../models/library.dart';
import '../services/library_service.dart';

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
  }) = _LibraryState;
}

class LibraryNotifier extends StateNotifier<LibraryState> {
  final LibraryService _service;
  static const _pageSize = 20;

  LibraryNotifier(this._service) : super(const LibraryState());

  Future<void> loadFirstPage({String? search}) async {
    state = const LibraryState(isLoading: true);
    try {
      final result = await _service.getItems(page: 1, limit: _pageSize, search: search);
      state = LibraryState(
        items: result.items,
        total: result.total,
        currentPage: 1,
        isLoading: false,
        hasMore: result.items.length < result.total,
      );
    } catch (e) {
      state = LibraryState(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadNextPage() async {
    if (state.isLoading || !state.hasMore) return;
    final nextPage = state.currentPage + 1;
    state = state.copyWith(isLoading: true);
    try {
      final result = await _service.getItems(page: nextPage, limit: _pageSize);
      final updated = [...state.items, ...result.items];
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

  Future<void> refresh() => loadFirstPage();

  Future<void> deleteItem(String itemId) async {
    await _service.deleteItem(itemId);
    state = state.copyWith(
      items: state.items.where((i) => i.id != itemId).toList(),
      total: state.total - 1,
    );
  }

  Future<void> updateItem(String itemId, UpdateLibraryItemRequest request) async {
    final updated = await _service.updateItem(itemId, request);
    state = state.copyWith(
      items: state.items.map((i) => i.id == itemId ? updated : i).toList(),
    );
  }
}

final libraryNotifierProvider =
    StateNotifierProvider<LibraryNotifier, LibraryState>((ref) {
  return LibraryNotifier(ref.watch(libraryServiceProvider));
});

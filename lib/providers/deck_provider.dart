import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../models/deck.dart';
import '../services/deck_service.dart';

part 'deck_provider.freezed.dart';

@freezed
class DeckState with _$DeckState {
  const factory DeckState({
    @Default([]) List<Deck> items,
    @Default(false) bool isLoading,
    @Default(false) bool showArchived,
    String? error,
  }) = _DeckState;
}

class DeckNotifier extends StateNotifier<DeckState> {
  final DeckService _service;

  DeckNotifier(this._service) : super(const DeckState());

  Future<void> loadAll() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final decks = await _service.getDecks(includeArchived: state.showArchived);
      state = state.copyWith(items: decks, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> create(CreateDeckRequest req) async {
    await _service.createDeck(req);
    await loadAll();
  }

  Future<void> update(String id, UpdateDeckRequest req) async {
    final updated = await _service.updateDeck(id, req);
    state = state.copyWith(
      items: state.items.map((d) => d.id == id ? updated : d).toList(),
    );
  }

  Future<void> delete(String id) async {
    await _service.deleteDeck(id);
    await loadAll();
  }

  Future<void> toggleShowArchived() async {
    state = state.copyWith(showArchived: !state.showArchived);
    await loadAll();
  }
}

final deckNotifierProvider =
    StateNotifierProvider<DeckNotifier, DeckState>((ref) {
  return DeckNotifier(ref.watch(deckServiceProvider));
});

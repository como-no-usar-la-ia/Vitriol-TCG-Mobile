import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../models/deck.dart';
import '../models/deck_analysis.dart';
import '../models/deck_card.dart';
import '../models/deck_suggestions.dart';
import '../models/deck_validation.dart';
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

  // ========== Card-level ==========

  Future<DeckCardListResponse> loadDeckCards(String deckId, {int limit = 200}) {
    return _service.getDeckCards(deckId, limit: limit);
  }

  Future<DeckCard> addDeckCard(String deckId, DeckCardCreateRequest req) {
    return _service.addDeckCard(deckId, req);
  }

  Future<DeckCard> updateDeckCard(
    String deckId,
    String cardId,
    DeckCardUpdateRequest req,
  ) {
    return _service.updateDeckCard(deckId, cardId, req);
  }

  Future<void> deleteDeckCard(String deckId, String cardId) {
    return _service.deleteDeckCard(deckId, cardId);
  }

  // ========== Analysis ==========

  Future<DeckStats> getDeckStats(String deckId) {
    return _service.getDeckStats(deckId);
  }

  Future<DeckAnalysis> analyzeDeck(String deckId) {
    return _service.analyzeDeck(deckId);
  }

  Future<DeckValidation> validateDeck(String deckId, String format) {
    return _service.validateDeck(deckId, format);
  }

  Future<DeckSuggestions> getDeckSuggestions(String deckId) {
    return _service.getDeckSuggestions(deckId);
  }

  // ========== Proxy PDF ==========

  Future<List<int>> downloadProxyPdf(String deckId, {bool includeSideboard = false}) {
    return _service.downloadProxyPdf(deckId, includeSideboard: includeSideboard);
  }

  // ========== Legality ==========

  Future<Map<String, String>> getCardLegality(String gameCode, String cardName) {
    return _service.getCardLegality(gameCode, cardName);
  }

  // ========== Location-filtered ==========

  Future<List<Deck>> getDecksForLocation(String locationId) {
    return _service.getDecks(locationId: locationId);
  }
}

final deckNotifierProvider =
    StateNotifierProvider<DeckNotifier, DeckState>((ref) {
  return DeckNotifier(ref.watch(deckServiceProvider));
});

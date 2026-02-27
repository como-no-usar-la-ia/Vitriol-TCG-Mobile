import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mtcg_mobile/models/deck.dart';
import 'package:mtcg_mobile/models/library.dart';
import 'package:mtcg_mobile/providers/deck_provider.dart';
import 'package:mtcg_mobile/services/deck_service.dart';

class StubDeckService extends Fake implements DeckService {
  List<Deck>? _decksResult;
  Exception? _decksError;
  Deck? _updateResult;
  bool _includeArchivedSeen = false;

  void stubGetDecks(List<Deck> d) => _decksResult = d;
  void stubGetDecksError(Exception e) => _decksError = e;
  void stubUpdate(Deck d) => _updateResult = d;

  @override
  Future<List<Deck>> getDecks({bool includeArchived = false, String? locationId}) async {
    _includeArchivedSeen = includeArchived;
    if (_decksError != null) throw _decksError!;
    return _decksResult ?? [];
  }

  @override
  Future<Deck> createDeck(CreateDeckRequest req) async {
    // just return a placeholder; loadAll() is called after
    return _decksResult!.first;
  }

  @override
  Future<Deck> updateDeck(String id, UpdateDeckRequest req) async {
    return _updateResult!;
  }

  @override
  Future<void> deleteDeck(String id) async {}

  @override
  Future<Deck> getDeck(String id) async => throw UnimplementedError();

  @override
  Future<LibraryItemListResponse> getDeckItems(String deckId,
      {int page = 1, int limit = 20}) async =>
      throw UnimplementedError();

  @override
  Future<DeckStats> getDeckStats(String deckId) async =>
      throw UnimplementedError();
}

void main() {
  late StubDeckService stubService;
  late DeckNotifier notifier;

  final deck1 = Deck(
    id: 'd1',
    name: 'Mono Red',
    gameId: 'g1',
    cardCount: 60,
    isArchived: false,
    createdAt: '2026-01-01T00:00:00Z',
    updatedAt: '2026-01-01T00:00:00Z',
  );

  final deck2 = Deck(
    id: 'd2',
    name: 'UW Control',
    gameId: 'g1',
    cardCount: 60,
    isArchived: false,
    createdAt: '2026-01-01T00:00:00Z',
    updatedAt: '2026-01-01T00:00:00Z',
  );

  final archivedDeck = Deck(
    id: 'd3',
    name: 'Old Deck',
    gameId: 'g1',
    cardCount: 40,
    isArchived: true,
    createdAt: '2026-01-01T00:00:00Z',
    updatedAt: '2026-01-01T00:00:00Z',
  );

  setUp(() {
    stubService = StubDeckService();
    notifier = DeckNotifier(stubService);
  });

  group('DeckNotifier', () {
    group('loadAll', () {
      test('success - loads decks into state', () async {
        stubService.stubGetDecks([deck1, deck2]);

        await notifier.loadAll();

        expect(notifier.state.items.length, 2);
        expect(notifier.state.isLoading, isFalse);
        expect(notifier.state.error, isNull);
      });

      test('error - sets error message', () async {
        stubService.stubGetDecksError(Exception('network error'));

        await notifier.loadAll();

        expect(notifier.state.error, isNotNull);
        expect(notifier.state.isLoading, isFalse);
      });

      test('calls service with includeArchived=false by default', () async {
        stubService.stubGetDecks([deck1]);

        await notifier.loadAll();

        expect(stubService._includeArchivedSeen, isFalse);
      });
    });

    group('create', () {
      test('calls createDeck and reloads list', () async {
        stubService.stubGetDecks([deck1]);

        final req = CreateDeckRequest(name: 'Mono Red', gameId: 'g1');
        await notifier.create(req);

        expect(notifier.state.items.length, 1);
        expect(notifier.state.items.first.name, 'Mono Red');
      });
    });

    group('update', () {
      test('replaces deck in state without full reload', () async {
        stubService.stubGetDecks([deck1, deck2]);
        await notifier.loadAll();

        final updatedDeck = deck1.copyWith(name: 'Updated Mono Red');
        stubService.stubUpdate(updatedDeck);

        await notifier.update('d1', UpdateDeckRequest(name: 'Updated Mono Red'));

        expect(notifier.state.items.length, 2);
        expect(notifier.state.items.first.name, 'Updated Mono Red');
        expect(notifier.state.items[1].id, 'd2');
      });
    });

    group('delete', () {
      test('calls deleteDeck and reloads list', () async {
        stubService.stubGetDecks([deck2]);

        await notifier.delete('d1');

        expect(notifier.state.items.length, 1);
        expect(notifier.state.items.first.id, 'd2');
      });
    });

    group('toggleShowArchived', () {
      test('toggles showArchived and reloads', () async {
        expect(notifier.state.showArchived, isFalse);

        stubService.stubGetDecks([deck1, deck2, archivedDeck]);
        await notifier.toggleShowArchived();

        expect(notifier.state.showArchived, isTrue);
        expect(stubService._includeArchivedSeen, isTrue);
        expect(notifier.state.items.length, 3);
      });

      test('toggles back to false', () async {
        stubService.stubGetDecks([deck1, deck2, archivedDeck]);
        await notifier.toggleShowArchived();
        expect(notifier.state.showArchived, isTrue);

        stubService.stubGetDecks([deck1, deck2]);
        await notifier.toggleShowArchived();

        expect(notifier.state.showArchived, isFalse);
        expect(stubService._includeArchivedSeen, isFalse);
        expect(notifier.state.items.length, 2);
      });
    });

    group('DeckState', () {
      test('default values', () {
        const state = DeckState();
        expect(state.items, isEmpty);
        expect(state.isLoading, isFalse);
        expect(state.showArchived, isFalse);
        expect(state.error, isNull);
      });

      test('copyWith preserves showArchived', () {
        const state = DeckState(showArchived: true);
        final updated = state.copyWith(isLoading: true);
        expect(updated.showArchived, isTrue);
        expect(updated.isLoading, isTrue);
      });
    });
  });
}

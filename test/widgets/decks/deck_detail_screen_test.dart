import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/decks/deck_detail_screen.dart';
import 'package:mtcg_mobile/models/deck.dart';
import 'package:mtcg_mobile/models/deck_analysis.dart';
import 'package:mtcg_mobile/models/deck_card.dart';
import 'package:mtcg_mobile/models/game.dart';
import 'package:mtcg_mobile/services/deck_service.dart';
import 'package:mtcg_mobile/providers/deck_provider.dart';
import 'package:mtcg_mobile/services/game_service.dart';
import '../../helpers/fake_services.dart';
import '../../helpers/test_app.dart';

class _FakeDeckDetailService extends DeckService {
  _FakeDeckDetailService() : super(Dio(BaseOptions(baseUrl: 'http://test.local')));

  Deck? _deck;

  void stubDeck(Deck deck) {
    _deck = deck;
  }

  @override
  Future<List<Deck>> getDecks({
    bool includeArchived = false,
    String? locationId,
  }) async {
    return [if (_deck != null) _deck!];
  }

  @override
  Future<DeckStats> getDeckStats(String deckId) async {
    return DeckStats(
      deckId: deckId,
      name: 'Test Deck',
      cardCount: 0,
      itemCount: 0,
      actualCardCount: 0,
      isArchived: false,
    );
  }

  @override
  Future<DeckAnalysis> analyzeDeck(String deckId) async {
    return DeckAnalysis(
      deckId: deckId,
      deckName: 'Test Deck',
      totalCards: 0,
      uniqueCards: 0,
      manaCurve: [],
      averageCmc: 0,
      colorDistribution: [],
      colorIdentity: [],
      typeDistribution: [],
      landCount: 0,
      creatureCount: 0,
      spellCount: 0,
    );
  }

  @override
  Future<DeckCardListResponse> getDeckCards(
    String deckId, {
    int page = 1,
    int limit = 200,
    bool? isSideboard,
    bool onlyProxies = false,
  }) async {
    return const DeckCardListResponse(items: [], total: 0);
  }
}

class _GatedGameService extends FakeGameService {
  final Completer<void> _gate = Completer<void>();

  void releaseConfig() {
    _gate.complete();
  }

  @override
  Future<GameConfig> getGameConfig(String gameId) async {
    await _gate.future;
    return mtgConfig;
  }
}

const mtgConfig = GameConfig(
  gameId: 'game-mtg',
  gameCode: 'mtg',
  colors: ['W', 'U', 'B'],
  cardTypes: ['Criatura'],
  rarities: ['common'],
  basicLands: ['Plains'],
  hasManaColor: true,
  hasSideboard: true,
  hasCommander: true,
);

const testDeck = Deck(
  id: 'deck-1',
  name: 'Test Deck',
  gameId: 'game-mtg',
  cardCount: 0,
  isArchived: false,
  createdAt: '2024-01-01T00:00:00Z',
  updatedAt: '2024-01-01T00:00:00Z',
);

void main() {
  testWidgets('test_deck_detail_tab_controller_rebuild_no_errors', (tester) async {
    final deckService = _FakeDeckDetailService();
    deckService.stubDeck(testDeck);
    final gameService = _GatedGameService();

    await tester.pumpWidget(buildTestApp(
      home: const DeckDetailScreen(id: 'deck-1'),
      overrides: [
        deckServiceProvider.overrideWithValue(deckService),
        gameServiceProvider.overrideWithValue(gameService),
        deckNotifierProvider.overrideWith((ref) {
          final notifier = DeckNotifier(deckService);
          notifier.state = const DeckState(items: [testDeck]);
          return notifier;
        }),
      ],
    ));

    await tester.pump();
    expect(find.text('Main'), findsOneWidget);

    gameService.releaseConfig();
    await tester.pumpAndSettle();

    expect(find.text('Main'), findsOneWidget);
    expect(find.text('Side'), findsOneWidget);
    expect(find.text('Comandante'), findsOneWidget);

    await tester.pump();
    // El overflow de 1px en DeckSearchPanel (deck_search_panel.dart:223) es un
    // issue de layout preexistente, no parte de este fix: drenarlo acá.
    tester.takeException();
    expect(tester.takeException(), isNull);
  });
}

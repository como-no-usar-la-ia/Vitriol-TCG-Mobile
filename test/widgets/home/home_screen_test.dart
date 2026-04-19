import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/home/home_screen.dart';
import 'package:mtcg_mobile/features/shared/widgets/kpi_card.dart';
import 'package:mtcg_mobile/models/deck.dart';
import 'package:mtcg_mobile/models/library.dart';
import 'package:mtcg_mobile/services/deck_service.dart';
import 'package:mtcg_mobile/services/library_service.dart';
import '../../helpers/fake_services.dart';
import '../../helpers/test_app.dart';

// ──────────────────────────────────────────────────────────────────────────────
// Helpers de construcción de fixtures
// ──────────────────────────────────────────────────────────────────────────────

LibraryStats _makeStats({
  int totalItems = 42,
  int totalCards = 30,
  int foilItems = 5,
}) =>
    LibraryStats(
      totalItems: totalItems,
      totalCards: totalCards,
      foilItems: foilItems,
    );

LibraryItemListResponse _emptyResponse() =>
    const LibraryItemListResponse(items: [], total: 0, page: 1, limit: 20);

Deck _makeDeck(String id, String name, {int cardCount = 60}) => Deck(
      id: id,
      name: name,
      gameId: 'mtg',
      cardCount: cardCount,
      isArchived: false,
      createdAt: '2026-01-01T00:00:00Z',
      updatedAt: '2026-01-02T00:00:00Z',
    );

// ──────────────────────────────────────────────────────────────────────────────
// Tests
// ──────────────────────────────────────────────────────────────────────────────

void main() {
  late FakeLibraryService fakeLibrary;
  late FakeDeckService fakeDeck;

  setUp(() {
    fakeLibrary = FakeLibraryService();
    fakeDeck = FakeDeckService();
  });

  tearDown(() {
    fakeLibrary.reset();
    fakeDeck.reset();
  });

  List<Override> buildOverrides() => [
        libraryServiceProvider.overrideWithValue(fakeLibrary),
        deckServiceProvider.overrideWithValue(fakeDeck),
      ];

  Widget buildHome() => buildTestApp(
        home: const HomeScreen(),
        overrides: buildOverrides(),
      );

  group('HomeScreen', () {
    testWidgets('muestra 4 KpiCards cuando hay stats', (tester) async {
      fakeLibrary
        ..stubGetItems(_emptyResponse())
        ..stubStats(_makeStats(totalItems: 42, totalCards: 30, foilItems: 5));
      fakeDeck.stubDecks([]);

      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();

      expect(find.byType(KpiCard), findsNWidgets(4));
    });

    testWidgets('muestra los valores de stats en las KpiCards', (tester) async {
      fakeLibrary
        ..stubGetItems(_emptyResponse())
        ..stubStats(_makeStats(totalItems: 42, totalCards: 30, foilItems: 5));
      fakeDeck.stubDecks([]);

      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();

      expect(find.text('42'), findsOneWidget); // totalItems
      expect(find.text('30'), findsOneWidget); // totalCards
      expect(find.text('5'), findsOneWidget);  // foilItems
    });

    testWidgets('muestra mazos recientes cuando hay decks', (tester) async {
      fakeLibrary
        ..stubGetItems(_emptyResponse())
        ..stubStats(_makeStats());
      fakeDeck.stubDecks([
        _makeDeck('d1', 'Mono Red Burn'),
        _makeDeck('d2', 'Sultai Control'),
      ]);

      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();

      expect(find.text('Mono Red Burn'), findsOneWidget);
      expect(find.text('Sultai Control'), findsOneWidget);
    });

    testWidgets('muestra "Últimas cartas agregadas" como título de sección',
        (tester) async {
      fakeLibrary
        ..stubGetItems(_emptyResponse())
        ..stubStats(_makeStats());
      fakeDeck.stubDecks([]);

      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();

      expect(find.text('Últimas cartas agregadas'), findsOneWidget);
    });

    testWidgets('FAB de escanear está presente', (tester) async {
      fakeLibrary
        ..stubGetItems(_emptyResponse())
        ..stubStats(_makeStats());
      fakeDeck.stubDecks([]);

      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();

      expect(find.text('Escanear'), findsOneWidget);
      expect(find.byIcon(Icons.camera_alt_outlined), findsOneWidget);
    });

    testWidgets('título VITRIOL está presente en el AppBar', (tester) async {
      fakeLibrary
        ..stubGetItems(_emptyResponse())
        ..stubStats(_makeStats());
      fakeDeck.stubDecks([]);

      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();

      expect(find.text('VITRIOL'), findsOneWidget);
    });

    testWidgets('no muestra mazos archivados', (tester) async {
      fakeLibrary
        ..stubGetItems(_emptyResponse())
        ..stubStats(_makeStats());
      fakeDeck.stubDecks([
        _makeDeck('d1', 'Activo'),
        const Deck(
          id: 'd2',
          name: 'Archivado',
          gameId: 'mtg',
          cardCount: 60,
          isArchived: true,
          createdAt: '2026-01-01T00:00:00Z',
          updatedAt: '2026-01-02T00:00:00Z',
        ),
      ]);

      await tester.pumpWidget(buildHome());
      await tester.pumpAndSettle();

      expect(find.text('Activo'), findsOneWidget);
      expect(find.text('Archivado'), findsNothing);
    });
  });
}

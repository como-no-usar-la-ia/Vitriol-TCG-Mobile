import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/decks/widgets/deck_search_panel.dart';
import 'package:mtcg_mobile/models/deck.dart';
import 'package:mtcg_mobile/models/game.dart';
import 'package:mtcg_mobile/services/game_service.dart';
import 'package:mtcg_mobile/services/search_service.dart';
import '../../helpers/fake_services.dart';
import '../../helpers/test_app.dart';

void main() {
  late FakeGameService fakeGameService;
  late FakeSearchService fakeSearchService;

  const fakeMtgDeck = Deck(
    id: 'deck-mtg',
    name: 'My MTG Deck',
    gameId: 'game-mtg',
    cardCount: 0,
    isArchived: false,
    createdAt: '2024-01-01T00:00:00Z',
    updatedAt: '2024-01-01T00:00:00Z',
  );

  const fakeLairenDeck = Deck(
    id: 'deck-lairen',
    name: 'My Lairen Deck',
    gameId: 'game-lairen',
    cardCount: 0,
    isArchived: false,
    createdAt: '2024-01-01T00:00:00Z',
    updatedAt: '2024-01-01T00:00:00Z',
  );

  const mtgConfig = GameConfig(
    gameId: 'game-mtg',
    gameCode: 'mtg',
    colors: ['W', 'U', 'B', 'R', 'G'],
    cardTypes: ['Creature', 'Instant', 'Sorcery'],
    rarities: ['common', 'uncommon', 'rare', 'mythic'],
    basicLands: ['Plains', 'Island', 'Swamp', 'Mountain', 'Forest'],
    hasManaColor: true,
    hasSideboard: true,
    hasCommander: true,
  );

  const lairenConfig = GameConfig(
    gameId: 'game-lairen',
    gameCode: 'lairen',
    colors: [],
    cardTypes: ['criatura', 'hechizo', 'artefacto'],
    rarities: ['common', 'uncommon', 'rare', 'legendary'],
    basicLands: [],
    hasManaColor: false,
    hasSideboard: false,
    hasCommander: false,
  );

  setUp(() {
    fakeGameService = FakeGameService();
    fakeSearchService = FakeSearchService();
  });

  tearDown(() {
    fakeGameService.reset();
    fakeSearchService.reset();
  });

  Widget buildPanel({
    required Deck deck,
    bool isExpanded = false,
    ValueChanged<bool>? onExpansionChanged,
  }) {
    return buildTestApp(
      home: Scaffold(
        body: DeckSearchPanel(
          deck: deck,
          isExpanded: isExpanded,
          onExpansionChanged: onExpansionChanged ?? (_) {},
          onCardAdded: () {},
        ),
      ),
      overrides: [
        gameServiceProvider.overrideWithValue(fakeGameService),
        searchServiceProvider.overrideWithValue(fakeSearchService),
      ],
    );
  }

  group('DeckSearchPanel — estado colapsado', () {
    testWidgets('test_collapsed_shows_search_bar', (tester) async {
      fakeGameService.stubGameConfig(mtgConfig);

      await tester.pumpWidget(buildPanel(deck: fakeMtgDeck));
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Buscar carta para agregar...'), findsOneWidget);
    });

    testWidgets('test_collapsed_hides_color_and_type_filters', (tester) async {
      fakeGameService.stubGameConfig(mtgConfig);

      await tester.pumpWidget(buildPanel(deck: fakeMtgDeck));
      await tester.pumpAndSettle();

      expect(find.text('Blanco'), findsNothing);
      expect(find.text('Creature'), findsNothing);
    });
  });

  group('DeckSearchPanel — estado expandido con MTG', () {
    testWidgets('test_expanded_shows_five_colors_plus_colorless', (tester) async {
      fakeGameService.stubGameConfig(mtgConfig);

      await tester.pumpWidget(buildPanel(deck: fakeMtgDeck, isExpanded: true));
      await tester.pumpAndSettle();

      expect(find.text('Blanco'), findsOneWidget);
      expect(find.text('Azul'), findsOneWidget);
      expect(find.text('Negro'), findsOneWidget);
      expect(find.text('Rojo'), findsOneWidget);
      expect(find.text('Verde'), findsOneWidget);
      // 'C' se añade automáticamente cuando hasManaColor==true
      expect(find.text('Incoloro'), findsOneWidget);
    });

    testWidgets('test_expanded_shows_type_chips_capitalized', (tester) async {
      fakeGameService.stubGameConfig(mtgConfig);

      await tester.pumpWidget(buildPanel(deck: fakeMtgDeck, isExpanded: true));
      await tester.pumpAndSettle();

      expect(find.text('Creature'), findsOneWidget);
      expect(find.text('Instant'), findsOneWidget);
      expect(find.text('Sorcery'), findsOneWidget);
    });

    testWidgets('test_expanded_shows_search_input', (tester) async {
      fakeGameService.stubGameConfig(mtgConfig);

      await tester.pumpWidget(buildPanel(deck: fakeMtgDeck, isExpanded: true));
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      // Botón de cierre visible cuando está expandido
      expect(find.byIcon(Icons.keyboard_arrow_down), findsOneWidget);
    });

    testWidgets('test_toggle_color_chip_does_not_crash', (tester) async {
      fakeGameService.stubGameConfig(mtgConfig);

      await tester.pumpWidget(buildPanel(deck: fakeMtgDeck, isExpanded: true));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Rojo'));
      await tester.pumpAndSettle();

      // El chip sigue visible después del toggle (sin crash)
      expect(find.text('Rojo'), findsOneWidget);
    });

    testWidgets('test_toggle_type_chip_does_not_crash', (tester) async {
      fakeGameService.stubGameConfig(mtgConfig);

      await tester.pumpWidget(buildPanel(deck: fakeMtgDeck, isExpanded: true));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Creature'));
      await tester.pumpAndSettle();

      expect(find.text('Creature'), findsOneWidget);
    });
  });

  group('DeckSearchPanel — estado expandido con Lairen', () {
    testWidgets('test_lairen_hides_all_color_chips', (tester) async {
      fakeGameService.stubGameConfig(lairenConfig);

      await tester.pumpWidget(buildPanel(deck: fakeLairenDeck, isExpanded: true));
      await tester.pumpAndSettle();

      // Lairen no tiene colores → ningún chip de color
      expect(find.text('Blanco'), findsNothing);
      expect(find.text('Azul'), findsNothing);
      expect(find.text('Incoloro'), findsNothing);
    });

    testWidgets('test_lairen_shows_type_chips_capitalized', (tester) async {
      fakeGameService.stubGameConfig(lairenConfig);

      await tester.pumpWidget(buildPanel(deck: fakeLairenDeck, isExpanded: true));
      await tester.pumpAndSettle();

      // Tipos en minúscula en config → capitalizados en UI
      expect(find.text('Criatura'), findsOneWidget);
      expect(find.text('Hechizo'), findsOneWidget);
      expect(find.text('Artefacto'), findsOneWidget);
    });
  });

  group('DeckSearchPanel — interacción colapso', () {
    testWidgets('test_collapse_button_calls_onExpansionChanged_false',
        (tester) async {
      fakeGameService.stubGameConfig(mtgConfig);
      bool? changedTo;

      await tester.pumpWidget(buildPanel(
        deck: fakeMtgDeck,
        isExpanded: true,
        onExpansionChanged: (v) => changedTo = v,
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.keyboard_arrow_down));
      await tester.pumpAndSettle();

      expect(changedTo, isFalse);
    });
  });
}

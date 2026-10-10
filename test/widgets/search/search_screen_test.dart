import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/search/search_screen.dart';
import 'package:mtcg_mobile/models/game.dart';
import 'package:mtcg_mobile/models/search.dart';
import 'package:mtcg_mobile/providers/search_provider.dart';
import 'package:mtcg_mobile/services/search_service.dart';
import 'package:mtcg_mobile/services/game_service.dart';
import '../../helpers/fake_services.dart';
import '../../helpers/test_app.dart';

/// Juego MTG stubbeado para que la pantalla muestre el chip de juego.
const _mtgGame = Game(
  id: 'game-mtg',
  code: 'mtg',
  name: 'Magic: The Gathering',
  isActive: true,
);

/// Config MTG completa: habilita secciones COLOR, RAREZA, TIPO y CMC.
const _mtgConfig = GameConfig(
  gameId: 'game-mtg',
  gameCode: 'mtg',
  colors: ['W', 'U', 'B', 'R', 'G'],
  cardTypes: ['Creature', 'Sorcery', 'Instant', 'Artifact', 'Enchantment'],
  rarities: ['common', 'uncommon', 'rare', 'mythic'],
  basicLands: ['Plains', 'Island', 'Swamp', 'Mountain', 'Forest'],
  hasManaColor: true,
  hasSideboard: true,
  hasCommander: true,
);

void main() {
  late FakeSearchService fakeSearchService;
  late FakeGameService fakeGameService;

  setUp(() {
    fakeSearchService = FakeSearchService();
    fakeGameService = FakeGameService();
  });

  tearDown(() {
    fakeSearchService.reset();
    fakeGameService.reset();
  });

  Widget buildSearch() => buildTestApp(
        home: const SearchScreen(),
        overrides: [
          searchServiceProvider.overrideWithValue(fakeSearchService),
          gameServiceProvider.overrideWithValue(fakeGameService),
        ],
      );

  /// Pump con el juego MTG stubbeado y su chip seleccionado.
  /// Sin juego seleccionado la pantalla no muestra COLOR/RAREZA/TIPO/CMC
  /// (las secciones dependen de la config del juego elegido).
  Future<void> pumpWithMtg(WidgetTester tester) async {
    fakeGameService.stubGames([_mtgGame]);
    fakeGameService.stubGameConfig(_mtgConfig);
    await tester.pumpWidget(buildSearch());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Magic: The Gathering'));
    await tester.pumpAndSettle();
  }

  group('SearchScreen — UI básica', () {
    testWidgets('muestra el campo de búsqueda', (tester) async {
      await tester.pumpWidget(buildSearch());
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
    });

    testWidgets('muestra toggle Catálogo / Mi Colección', (tester) async {
      await tester.pumpWidget(buildSearch());
      await tester.pumpAndSettle();

      expect(find.text('Catálogo'), findsOneWidget);
      expect(find.text('Mi Colección'), findsOneWidget);
      expect(find.byType(SegmentedButton<SearchScope>), findsOneWidget);
    });

    testWidgets('muestra empty state antes de buscar', (tester) async {
      await tester.pumpWidget(buildSearch());
      await tester.pumpAndSettle();

      expect(find.textContaining('Buscá con lenguaje natural'), findsOneWidget);
      expect(
        find.textContaining('criaturas rojas con haste'),
        findsOneWidget,
      );
    });
  });

  group('SearchScreen — resultados', () {
    testWidgets('muestra resultados tras búsqueda (debounced)', (tester) async {
      fakeSearchService.stubCatalogSearch(
        const HybridSearchResponse(
          query: 'lightning',
          results: [
            HybridSearchResult(
              id: 'card-1',
              canonicalName: 'Lightning Bolt',
              hybridScore: 0.95,
              source: 'hybrid',
            ),
          ],
          total: 1,
          metadata: HybridSearchMetadata(
            searchType: 'hybrid',
            fulltextCount: 1,
            semanticCount: 1,
            fulltextWeight: 0.5,
            semanticWeight: 0.5,
          ),
        ),
      );

      await tester.pumpWidget(buildSearch());
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'lightning');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.text('Lightning Bolt'), findsOneWidget);
    });
  });

  group('SearchScreen — filtros avanzados', () {
    testWidgets('el header de filtros es visible', (tester) async {
      await tester.pumpWidget(buildSearch());
      await tester.pumpAndSettle();

      expect(find.text('FILTROS AVANZADOS'), findsOneWidget);
    });

    testWidgets('expandir filtros muestra secciones COLOR, RAREZA, TIPO y CMC',
        (tester) async {
      // Pantalla más alta para que el panel expandido y el EmptyState quepan juntos
      await tester.binding.setSurfaceSize(const Size(400, 1100));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await pumpWithMtg(tester);

      await tester.tap(find.text('FILTROS AVANZADOS'));
      await tester.pumpAndSettle();

      expect(find.text('COLOR'), findsOneWidget);
      expect(find.text('RAREZA'), findsOneWidget);
      expect(find.text('TIPO'), findsOneWidget);
      expect(find.text('CMC'), findsOneWidget);
    });

    testWidgets('las pills de CMC 0-6 y 7+ están presentes al expandir',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 1100));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await pumpWithMtg(tester);

      await tester.tap(find.text('FILTROS AVANZADOS'));
      await tester.pumpAndSettle();

      for (final label in ['0', '1', '2', '3', '4', '5', '6', '7+']) {
        expect(find.text(label), findsOneWidget,
            reason: 'Falta pill CMC "$label"');
      }
    });

    testWidgets('filtro CMC oculta cartas que no coinciden', (tester) async {
      // Pantalla más alta: chips de juego + panel expandido no caben en 800x600
      await tester.binding.setSurfaceSize(const Size(400, 1100));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      fakeSearchService.stubCatalogSearch(
        const HybridSearchResponse(
          query: 'creature',
          results: [
            HybridSearchResult(
              id: 'card-bolt',
              canonicalName: 'Lightning Bolt',
              hybridScore: 0.95,
              source: 'hybrid',
              manaCost: '{R}', // CMC 1
            ),
            HybridSearchResult(
              id: 'card-counter',
              canonicalName: 'Counterspell',
              hybridScore: 0.90,
              source: 'hybrid',
              manaCost: '{U}{U}', // CMC 2
            ),
          ],
          total: 2,
          metadata: HybridSearchMetadata(
            searchType: 'hybrid',
            fulltextCount: 2,
            semanticCount: 0,
            fulltextWeight: 0.5,
            semanticWeight: 0.5,
          ),
        ),
      );

      await pumpWithMtg(tester);

      await tester.enterText(find.byType(TextField), 'creature');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      // Ambas cartas visibles inicialmente
      expect(find.text('Lightning Bolt'), findsOneWidget);
      expect(find.text('Counterspell'), findsOneWidget);

      // Expandir filtros y seleccionar CMC=1
      await tester.tap(find.text('FILTROS AVANZADOS'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('1'));
      await tester.pumpAndSettle();

      // Solo CMC=1 visible
      expect(find.text('Lightning Bolt'), findsOneWidget);
      expect(find.text('Counterspell'), findsNothing);
    });

    testWidgets('filtro CMC 7+ incluye cartas con CMC >= 7', (tester) async {
      // Pantalla más alta: chips de juego + panel expandido no caben en 800x600
      await tester.binding.setSurfaceSize(const Size(400, 1100));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      fakeSearchService.stubCatalogSearch(
        const HybridSearchResponse(
          query: 'big',
          results: [
            HybridSearchResult(
              id: 'card-emrakul',
              canonicalName: 'Emrakul, the Aeons Torn',
              hybridScore: 0.99,
              source: 'hybrid',
              manaCost: '{15}', // CMC 15
            ),
            HybridSearchResult(
              id: 'card-bolt',
              canonicalName: 'Lightning Bolt',
              hybridScore: 0.50,
              source: 'hybrid',
              manaCost: '{R}', // CMC 1
            ),
          ],
          total: 2,
          metadata: HybridSearchMetadata(
            searchType: 'hybrid',
            fulltextCount: 2,
            semanticCount: 0,
            fulltextWeight: 0.5,
            semanticWeight: 0.5,
          ),
        ),
      );

      await pumpWithMtg(tester);

      await tester.enterText(find.byType(TextField), 'big');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      await tester.tap(find.text('FILTROS AVANZADOS'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('7+'));
      await tester.pumpAndSettle();

      expect(find.text('Emrakul, the Aeons Torn'), findsOneWidget);
      expect(find.text('Lightning Bolt'), findsNothing);
    });

    testWidgets('limpiar filtros restablece CMC', (tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 1100));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      fakeSearchService.stubCatalogSearch(
        const HybridSearchResponse(
          query: 'test',
          results: [
            HybridSearchResult(
              id: 'card-1',
              canonicalName: 'Giant Growth',
              hybridScore: 0.8,
              source: 'hybrid',
              manaCost: '{G}', // CMC 1
            ),
            HybridSearchResult(
              id: 'card-2',
              canonicalName: 'Wrath of God',
              hybridScore: 0.7,
              source: 'hybrid',
              manaCost: '{2}{W}{W}', // CMC 4
            ),
          ],
          total: 2,
          metadata: HybridSearchMetadata(
            searchType: 'hybrid',
            fulltextCount: 2,
            semanticCount: 0,
            fulltextWeight: 0.5,
            semanticWeight: 0.5,
          ),
        ),
      );

      await pumpWithMtg(tester);

      await tester.enterText(find.byType(TextField), 'test');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      // Seleccionar CMC=1 → Wrath oculta
      await tester.tap(find.text('FILTROS AVANZADOS'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('1'));
      await tester.pumpAndSettle();
      expect(find.text('Wrath of God'), findsNothing);

      // Limpiar filtros → ambas visibles
      await tester.tap(find.text('Limpiar filtros'));
      await tester.pumpAndSettle();
      expect(find.text('Giant Growth'), findsOneWidget);
      expect(find.text('Wrath of God'), findsOneWidget);
    });
  });
}

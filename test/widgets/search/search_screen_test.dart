import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/search/search_screen.dart';
import 'package:mtcg_mobile/models/search.dart';
import 'package:mtcg_mobile/models/game.dart';
import 'package:mtcg_mobile/providers/search_provider.dart';
import 'package:mtcg_mobile/services/search_service.dart';
import 'package:mtcg_mobile/services/game_service.dart';
import '../../helpers/fake_services.dart';
import '../../helpers/test_app.dart';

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

  group('SearchScreen', () {
    testWidgets('renders search field', (tester) async {
      await tester.pumpWidget(buildTestApp(
        home: const SearchScreen(),
        overrides: [
          searchServiceProvider.overrideWithValue(fakeSearchService),
          gameServiceProvider.overrideWithValue(fakeGameService),
        ],
      ));

      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Buscá con lenguaje natural...'), findsOneWidget);
    });

    testWidgets('shows results after typing (debounced)', (tester) async {
      fakeSearchService.stubCatalogSearch(
        SemanticSearchResponse(
          query: 'lightning',
          results: [
            SemanticSearchResult(
              id: 'card-1',
              canonicalName: 'Lightning Bolt',
              similarity: 0.95,
            ),
          ],
          total: 1,
        ),
      );

      await tester.pumpWidget(buildTestApp(
        home: const SearchScreen(),
        overrides: [
          searchServiceProvider.overrideWithValue(fakeSearchService),
          gameServiceProvider.overrideWithValue(fakeGameService),
        ],
      ));

      await tester.pumpAndSettle();

      // Enter search query
      await tester.enterText(find.byType(TextField), 'lightning');

      // Wait for debounce (400ms)
      await tester.pump(const Duration(milliseconds: 500));

      // Allow async search to complete
      await tester.pumpAndSettle();

      // Results should appear
      expect(find.text('Lightning Bolt'), findsOneWidget);
    });

    testWidgets('SegmentedButton Catálogo/Colección is visible', (tester) async {
      await tester.pumpWidget(buildTestApp(
        home: const SearchScreen(),
        overrides: [
          searchServiceProvider.overrideWithValue(fakeSearchService),
          gameServiceProvider.overrideWithValue(fakeGameService),
        ],
      ));

      await tester.pumpAndSettle();

      expect(find.text('Catálogo'), findsOneWidget);
      expect(find.text('Mi Colección'), findsOneWidget);
      expect(find.byType(SegmentedButton<SearchScope>), findsOneWidget);
    });

    testWidgets('shows empty state before searching', (tester) async {
      await tester.pumpWidget(buildTestApp(
        home: const SearchScreen(),
        overrides: [
          searchServiceProvider.overrideWithValue(fakeSearchService),
          gameServiceProvider.overrideWithValue(fakeGameService),
        ],
      ));

      await tester.pumpAndSettle();

      // Should show initial placeholder
      expect(find.text('Buscá con lenguaje natural'), findsOneWidget);
      expect(
        find.textContaining('Ejemplo: "criaturas rojas con haste"'),
        findsOneWidget,
      );
    });
  });
}

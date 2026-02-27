import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/collection/collection_screen.dart';
import 'package:mtcg_mobile/models/library.dart';
import 'package:mtcg_mobile/services/library_service.dart';
import '../../helpers/fake_services.dart';
import '../../helpers/test_app.dart';

void main() {
  late FakeLibraryService fakeLibraryService;

  setUp(() {
    fakeLibraryService = FakeLibraryService();
  });

  tearDown(() {
    fakeLibraryService.reset();
  });

  group('CollectionScreen', () {
    testWidgets('shows loading indicator while loading', (tester) async {
      // Stub pending getItems to keep isLoading = true
      fakeLibraryService.stubGetItemsPending();

      await tester.pumpWidget(buildTestApp(
        home: const CollectionScreen(),
        overrides: [
          libraryServiceProvider.overrideWithValue(fakeLibraryService),
        ],
      ));

      // Initial frame
      await tester.pump();

      // PostFrameCallback fires
      await tester.pump();

      // Should show loading indicator
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Cleanup: complete the pending future
      fakeLibraryService.completeGetItemsPending();
      await tester.pumpAndSettle();
    });

    testWidgets('shows empty state when no items', (tester) async {
      fakeLibraryService.stubGetItemsEmpty();

      await tester.pumpWidget(buildTestApp(
        home: const CollectionScreen(),
        overrides: [
          libraryServiceProvider.overrideWithValue(fakeLibraryService),
        ],
      ));

      await tester.pumpAndSettle();

      expect(find.text('Tu colección está vacía'), findsOneWidget);
      expect(find.text('Tocá "Agregar" para empezar'), findsOneWidget);
    });

    testWidgets('shows list of items when loadFirstPage returns data', (tester) async {
      fakeLibraryService.stubGetItems(
        LibraryItemListResponse(
          items: [
            LibraryItem(
              id: 'item-1',
              catalogCardId: 'card-1',
              cardName: 'Lightning Bolt',
              quantity: 4,
              isFoil: false,
              createdAt: DateTime.now().toIso8601String(),
              updatedAt: DateTime.now().toIso8601String(),
            ),
            LibraryItem(
              id: 'item-2',
              catalogCardId: 'card-2',
              cardName: 'Counterspell',
              quantity: 2,
              isFoil: true,
              createdAt: DateTime.now().toIso8601String(),
              updatedAt: DateTime.now().toIso8601String(),
            ),
          ],
          total: 2,
          page: 1,
          limit: 20,
        ),
      );

      await tester.pumpWidget(buildTestApp(
        home: const CollectionScreen(),
        overrides: [
          libraryServiceProvider.overrideWithValue(fakeLibraryService),
        ],
      ));

      await tester.pumpAndSettle();

      expect(find.text('Lightning Bolt'), findsOneWidget);
      expect(find.text('Counterspell'), findsOneWidget);
    });

    testWidgets('FAB "Agregar" is present in the scaffold', (tester) async {
      fakeLibraryService.stubGetItemsEmpty();

      await tester.pumpWidget(buildTestApp(
        home: const CollectionScreen(),
        overrides: [
          libraryServiceProvider.overrideWithValue(fakeLibraryService),
        ],
      ));

      await tester.pumpAndSettle();

      expect(find.byKey(const Key('collection-fab')), findsOneWidget);
      expect(find.text('Agregar'), findsOneWidget);
    });

    testWidgets('has RefreshIndicator for pull-to-refresh', (tester) async {
      // Need items for RefreshIndicator to work (empty state uses Center, not CustomScrollView)
      fakeLibraryService.stubGetItems(
        LibraryItemListResponse(
          items: [
            LibraryItem(
              id: 'item-1',
              catalogCardId: 'card-1',
              cardName: 'Test Card',
              quantity: 1,
              isFoil: false,
              createdAt: DateTime.now().toIso8601String(),
              updatedAt: DateTime.now().toIso8601String(),
            ),
          ],
          total: 1,
          page: 1,
          limit: 20,
        ),
      );

      await tester.pumpWidget(buildTestApp(
        home: const CollectionScreen(),
        overrides: [
          libraryServiceProvider.overrideWithValue(fakeLibraryService),
        ],
      ));

      await tester.pumpAndSettle();

      // Verify RefreshIndicator exists (pull-to-refresh is available)
      expect(find.byType(RefreshIndicator), findsOneWidget);
      // Changed from ListView to CustomScrollView with SliverGrid
      expect(find.byType(CustomScrollView), findsOneWidget);
    });
  });
}

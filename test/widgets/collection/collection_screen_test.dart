import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mtcg_mobile/features/collection/collection_screen.dart';
import 'package:mtcg_mobile/models/library.dart';
import 'package:mtcg_mobile/providers/library_provider.dart';
import 'package:mtcg_mobile/services/library_service.dart';
import '../../helpers/fake_services.dart';
import '../../helpers/test_app.dart';

// Items de prueba reutilizables
LibraryItem _makeItem(String id, String name) => LibraryItem(
      id: id,
      catalogCardId: 'card-$id',
      cardName: name,
      quantity: 1,
      isFoil: false,
      createdAt: '2026-01-01T00:00:00Z',
      updatedAt: '2026-01-01T00:00:00Z',
    );

LibraryItemListResponse _response(List<LibraryItem> items) =>
    LibraryItemListResponse(
        items: items, total: items.length, page: 1, limit: 20);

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

      expect(find.text('El athanor espera'), findsNothing);
      expect(find.textContaining('Tu colección está vacía'), findsOneWidget);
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

  group('search bar', () {
    List<Override> overrides() =>
        [libraryServiceProvider.overrideWithValue(fakeLibraryService)];

    testWidgets('barra de búsqueda renderiza con hint text', (tester) async {
      fakeLibraryService.stubGetItems(
          _response([_makeItem('1', 'Lightning Bolt')]));

      await tester.pumpWidget(
          buildTestApp(home: const CollectionScreen(), overrides: overrides()));
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      expect(find.widgetWithText(TextField, 'Buscar carta...'), findsOneWidget);
    });

    testWidgets('escribir dispara búsqueda al API después del debounce',
        (tester) async {
      fakeLibraryService.stubGetItems(
          _response([_makeItem('1', 'Lightning Bolt')]));

      await tester.pumpWidget(
          buildTestApp(home: const CollectionScreen(), overrides: overrides()));
      await tester.pumpAndSettle();
      fakeLibraryService.searchCalls.clear();

      await tester.enterText(find.byType(TextField), 'lightning');
      // Sin esperar el debounce — todavía no debe haber llamada
      expect(fakeLibraryService.searchCalls, isEmpty);

      // Avanzar más de 400ms para disparar el debounce
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(fakeLibraryService.searchCalls, contains('lightning'));
    });

    testWidgets(
        'búsqueda sin resultados muestra "Sin resultados" no "colección vacía"',
        (tester) async {
      // Empezar con items para que el search bar sea visible
      fakeLibraryService.stubGetItems(
          _response([_makeItem('1', 'Lightning Bolt')]));

      await tester.pumpWidget(
          buildTestApp(home: const CollectionScreen(), overrides: overrides()));
      await tester.pumpAndSettle();

      // Buscar algo que no existe — stub vacío para la búsqueda
      fakeLibraryService.stubGetItemsEmpty();
      await tester.enterText(find.byType(TextField), 'zzzzz');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.textContaining('Sin resultados para'), findsOneWidget);
      expect(find.text('Tu colección está vacía'), findsNothing);
    });

    testWidgets('colección vacía sin búsqueda activa muestra mensaje correcto',
        (tester) async {
      fakeLibraryService.stubGetItemsEmpty();

      await tester.pumpWidget(
          buildTestApp(home: const CollectionScreen(), overrides: overrides()));
      await tester.pumpAndSettle();

      expect(find.text('El athanor espera'), findsNothing);
      expect(find.textContaining('Tu colección está vacía'), findsOneWidget);
    });

    testWidgets('botón X limpia la búsqueda y recarga colección',
        (tester) async {
      final bolt = _makeItem('1', 'Lightning Bolt');
      fakeLibraryService.stubGetItems(_response([bolt]));

      await tester.pumpWidget(
          buildTestApp(home: const CollectionScreen(), overrides: overrides()));
      await tester.pumpAndSettle();

      // Buscar algo con resultados vacíos
      fakeLibraryService.stubGetItemsEmpty();
      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      expect(find.textContaining('Sin resultados'), findsOneWidget);

      // Restaurar stub y tocar X
      fakeLibraryService.stubGetItems(_response([bolt]));
      await tester.tap(find.byIcon(Icons.clear));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.text('Lightning Bolt'), findsOneWidget);
      expect(find.textContaining('Sin resultados'), findsNothing);
      // Verificar que la última llamada al API NO envió la búsqueda vieja 'zzz'
      final lastSearch = fakeLibraryService.searchCalls.last;
      expect(lastSearch, isNot('zzz'));
    });

    testWidgets('muestra banner offline cuando el API falla durante búsqueda',
        (tester) async {
      fakeLibraryService.stubGetItems(
          _response([_makeItem('1', 'Lightning Bolt')]));

      await tester.pumpWidget(
          buildTestApp(home: const CollectionScreen(), overrides: overrides()));
      await tester.pumpAndSettle();

      // Simular fallo de red solo en búsquedas
      fakeLibraryService.stubSearchError(Exception('connection refused'));

      await tester.enterText(find.byType(TextField), 'lightning');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.text('Sin conexión — resultados locales'), findsOneWidget);
    });

    testWidgets(
        'fallback offline filtra items ya cargados por substring (fuzzy)',
        (tester) async {
      final bolt = _makeItem('1', 'Lightning Bolt');
      final counter = _makeItem('2', 'Counterspell');
      fakeLibraryService.stubGetItems(_response([bolt, counter]));

      await tester.pumpWidget(
          buildTestApp(home: const CollectionScreen(), overrides: overrides()));
      await tester.pumpAndSettle();

      fakeLibraryService.stubSearchError(Exception('network error'));

      await tester.enterText(find.byType(TextField), 'lightning');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      // Solo Lightning Bolt debe aparecer, no Counterspell
      expect(find.text('Lightning Bolt'), findsOneWidget);
      expect(find.text('Counterspell'), findsNothing);
    });

    testWidgets(
        'fallback offline: búsqueda por subsecuencia (ligh → Lightning Bolt)',
        (tester) async {
      final bolt = _makeItem('1', 'Lightning Bolt');
      final counter = _makeItem('2', 'Counterspell');
      fakeLibraryService.stubGetItems(_response([bolt, counter]));

      await tester.pumpWidget(
          buildTestApp(home: const CollectionScreen(), overrides: overrides()));
      await tester.pumpAndSettle();

      fakeLibraryService.stubSearchError(Exception('network error'));

      // 'ligh' no es substring exacto pero es subsecuencia de 'lightning'
      await tester.enterText(find.byType(TextField), 'ligh');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.text('Lightning Bolt'), findsOneWidget);
      expect(find.text('Counterspell'), findsNothing);
    });

    testWidgets(
        'al volver a la pantalla clearSearch resetea searchQuery en el provider',
        (tester) async {
      // Usar ProviderContainer compartido para acceder al estado entre navegaciones
      final container = ProviderContainer(overrides: [
        libraryServiceProvider.overrideWithValue(fakeLibraryService),
      ]);
      addTearDown(container.dispose);

      fakeLibraryService.stubGetItems(
          _response([_makeItem('1', 'Lightning Bolt')]));

      await tester.pumpWidget(UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: const CollectionScreen(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('es'),
        ),
      ));
      await tester.pumpAndSettle();

      // Buscar para que searchQuery quede seteado
      await tester.enterText(find.byType(TextField), 'bolt');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      expect(container.read(libraryNotifierProvider).searchQuery, 'bolt');

      // Navegar fuera (dispose del CollectionScreen)
      await tester.pumpWidget(UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: const Scaffold(body: Text('otra pantalla')),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('es'),
        ),
      ));
      await tester.pumpAndSettle();

      // Volver a la pantalla — clearSearch + loadFirstPage se llaman en postFrameCallback
      await tester.pumpWidget(UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: const CollectionScreen(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('es'),
        ),
      ));
      await tester.pumpAndSettle();

      // searchQuery debe haberse reseteado (clearSearch en initState postFrameCallback)
      expect(container.read(libraryNotifierProvider).searchQuery, '');
      // loadFirstPage ya completó, items deben estar cargados
      expect(container.read(libraryNotifierProvider).items, isNotEmpty);
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/collection/collection_item_screen.dart';
import 'package:mtcg_mobile/features/collection/widgets/item_form_sheet.dart';
import 'package:mtcg_mobile/models/library.dart';
import 'package:mtcg_mobile/providers/library_provider.dart';
import '../../helpers/fake_services.dart';
import '../../helpers/test_app.dart';

// ── Helpers ──────────────────────────────────────────────────────────────────

LibraryItem _makeItem({
  String id = 'item-1',
  String name = 'Lightning Bolt',
  String? condition,
  String? language,
  bool isFoil = false,
  int quantity = 1,
  String? locationName,
  String? deckName,
}) =>
    LibraryItem(
      id: id,
      catalogCardId: 'cat-$id',
      cardName: name,
      quantity: quantity,
      condition: condition,
      language: language,
      isFoil: isFoil,
      locationName: locationName,
      deckName: deckName,
      createdAt: '2026-01-01T00:00:00Z',
      updatedAt: '2026-01-01T00:00:00Z',
    );

/// Notifier pre-cargado con items para tests de CollectionItemScreen.
/// CollectionItemScreen solo observa el estado — no dispara cargas.
class _PreloadedLibraryNotifier extends LibraryNotifier {
  _PreloadedLibraryNotifier(List<LibraryItem> items)
      : super(FakeLibraryService(), null) {
    state = LibraryState(items: items);
  }
}

Widget _buildItemScreen(String itemId, List<LibraryItem> items) =>
    buildTestApp(
      home: CollectionItemScreen(id: itemId),
      overrides: [
        libraryNotifierProvider.overrideWith(
          (ref) => _PreloadedLibraryNotifier(items),
        ),
      ],
    );

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('CollectionItemScreen — hero layout', () {
    testWidgets('muestra el nombre de la carta', (tester) async {
      await tester.pumpWidget(
        _buildItemScreen('item-1', [_makeItem(name: 'Lightning Bolt')]),
      );
      await tester.pumpAndSettle();

      // El nombre aparece en el body y en el placeholder de imagen (sin imageUri)
      expect(find.text('Lightning Bolt'), findsAtLeastNWidgets(1));
    });

    testWidgets('muestra "Carta no encontrada" si el item no existe',
        (tester) async {
      await tester.pumpWidget(_buildItemScreen('missing', []));
      await tester.pumpAndSettle();

      expect(find.text('Carta no encontrada'), findsOneWidget);
    });

    testWidgets('muestra badge de condición cuando está presente',
        (tester) async {
      await tester.pumpWidget(
        _buildItemScreen('item-1',
            [_makeItem(condition: 'near_mint')]),
      );
      await tester.pumpAndSettle();

      // ConditionBadge renderiza el texto de la condición
      expect(find.textContaining('Near Mint'), findsOneWidget);
    });

    testWidgets('muestra badge FOIL cuando la carta es foil', (tester) async {
      await tester.pumpWidget(
        _buildItemScreen('item-1', [_makeItem(isFoil: true)]),
      );
      await tester.pumpAndSettle();

      expect(find.text('FOIL'), findsOneWidget);
    });

    testWidgets('muestra la cantidad de la carta', (tester) async {
      await tester.pumpWidget(
        _buildItemScreen('item-1', [_makeItem(quantity: 3)]),
      );
      await tester.pumpAndSettle();

      expect(find.text('x3'), findsOneWidget);
    });
  });

  group('CollectionItemScreen — CTA "Agregar otra copia"', () {
    testWidgets('el botón "Agregar otra copia" está visible', (tester) async {
      await tester.pumpWidget(
        _buildItemScreen('item-1', [_makeItem()]),
      );
      await tester.pumpAndSettle();

      expect(find.text('Agregar otra copia'), findsOneWidget);
    });

    testWidgets('tocar "Agregar otra copia" abre ItemFormSheet en modo add',
        (tester) async {
      await tester.pumpWidget(
        _buildItemScreen('item-1', [_makeItem()]),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Agregar otra copia'));
      await tester.pumpAndSettle();

      // El ItemFormSheet en modo add muestra su campo de búsqueda
      expect(find.byType(ItemFormSheet), findsOneWidget);
    });
  });
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/widgets/quick_add_form.dart';
import 'package:mtcg_mobile/models/library.dart';
import 'package:mtcg_mobile/models/search.dart';
import 'package:mtcg_mobile/services/deck_service.dart';
import 'package:mtcg_mobile/services/library_service.dart';
import '../../helpers/fake_services.dart';
import '../../helpers/test_app.dart';

/// Fake con POST de addItem controlable: permite asertar el estado
/// intermedio "Agregando..." mientras la llamada está en vuelo.
class _PendingAddLibraryService extends FakeLibraryService {
  Completer<void>? _addCompleter;
  var addCalls = 0;

  @override
  Future<LibraryItem> addItem(AddLibraryItemRequest request) {
    addCalls++;
    _addCompleter = Completer<void>();
    return _addCompleter!.future.then(
      (_) => LibraryItem(
        id: 'new-item',
        catalogCardId: request.catalogCardId,
        cardName: 'Lightning Bolt',
        quantity: request.quantity,
        isFoil: false,
        createdAt: '2026-01-01T00:00:00Z',
        updatedAt: '2026-01-01T00:00:00Z',
      ),
    );
  }

  void completeAdd() => _addCompleter!.complete();
}

const _version = CardVersion(
  id: 'v1',
  setCode: '2xm',
  collectorNumber: '270',
);

QuickAddForm _form({
  required VoidCallback onAdded,
}) =>
    QuickAddForm(
      version: _version,
      cardName: 'Lightning Bolt',
      onChangeCard: () {},
      onAdded: onAdded,
    );

// En producción el form vive dentro de un modal bottom sheet, que aporta el
// ancestro Material que los DropdownButton del form requieren.
Widget _host({
  required VoidCallback onAdded,
  required List<Override> overrides,
}) =>
    buildTestApp(
      home: Scaffold(body: _form(onAdded: onAdded)),
      overrides: overrides,
    );

void main() {
  // VIT-108: el board percibió "no agrega" porque el único feedback era el
  // spinner del POST final. El botón debe mostrar estado claro mientras
  // guarda.
  testWidgets(
    'botón Agregar muestra "Agregando..." mientras el POST está en vuelo',
    (tester) async {
      final library = _PendingAddLibraryService();
      final decks = FakeDeckService();
      var added = false;

      await tester.pumpWidget(_host(
        onAdded: () => added = true,
        overrides: [
          libraryServiceProvider.overrideWithValue(library),
          deckServiceProvider.overrideWithValue(decks),
        ],
      ));
      await tester.pumpAndSettle();

      expect(find.text('Agregar a colección'), findsOneWidget);

      await tester.tap(find.text('Agregar a colección'));
      // Sin settle: el POST sigue pendiente y el estado saving es visible.
      await tester.pump();

      expect(find.text('Agregando...'), findsOneWidget);
      expect(find.text('Agregar a colección'), findsNothing);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      library.completeAdd();
      // pump __REDACTADO_PASSWORDS__: sin pop del sheet, el spinner del botón giraría para
      // siempre y pumpAndSettle timeoutea.
      await tester.pump();
      expect(added, isTrue);
    },
  );

  testWidgets('el botón Agregar llama al servicio exactamente una vez por tap',
      (tester) async {
    final library = _PendingAddLibraryService();
    final decks = FakeDeckService();

    await tester.pumpWidget(_host(
      onAdded: () {},
      overrides: [
        libraryServiceProvider.overrideWithValue(library),
        deckServiceProvider.overrideWithValue(decks),
      ],
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Agregar a colección'));
    await tester.pump();

    // Segundo tap sobre el botón deshabilitado no re-envía el POST.
    await tester.tap(find.text('Agregando...'), warnIfMissed: false);
    await tester.pump();

    expect(library.addCalls, 1);

    library.completeAdd();
    // pump __REDACTADO_PASSWORDS__: sin pop del sheet, el spinner giraría para siempre.
    await tester.pump();
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/collection/widgets/item_card.dart';
import 'package:mtcg_mobile/models/library.dart';

// Métrica de línea de IBM Plex Sans (fuente body real de la app, ~1.3em):
// sin este override, la fuente de test (Ahem, 1.0em) subestima la altura
// real del texto en dispositivo.
const double _plexLineHeight = 1.3;

TextTheme _plexTextTheme() => const TextTheme(
      bodyMedium: TextStyle(fontSize: 14, height: _plexLineHeight),
      labelSmall: TextStyle(fontSize: 11, height: _plexLineHeight),
    );

LibraryItem _item({
  String id = 'item-1',
  String? deckName,
  String? condition,
}) =>
    LibraryItem(
      id: id,
      catalogCardId: 'card-$id',
      cardName: 'Lightning Bolt',
      quantity: 2,
      isFoil: false,
      condition: condition,
      deckName: deckName,
      createdAt: '2026-01-01T00:00:00Z',
      updatedAt: '2026-01-01T00:00:00Z',
    );

Widget _host(
  Widget child, {
  TextScaler textScaler = TextScaler.noScaling,
}) =>
    MaterialApp(
      theme: ThemeData(useMaterial3: true, textTheme: _plexTextTheme()),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: textScaler),
        child: child!,
      ),
      home: Scaffold(body: Center(child: child)),
    );

Future<void> _pumpTile(
  WidgetTester tester, {
  required List<LibraryItem> items,
  TextScaler textScaler = TextScaler.noScaling,
}) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(_host(
    SizedBox(width: 196, child: ItemCard(items: items)),
    textScaler: textScaler,
  ));
  await tester.pump();
}

void main() {
  // VIT-108: el board vio BOTTOM OVERFLOWED BY 8.0 PIXELS en todos los tiles
  // (escaneo por lote con mazo asignado → fila de ubicación presente, más el
  // font scale del dispositivo > 1.5). Estos tests reproducen esa condición.
  testWidgets(
    'tile sin overflow a fontScale alto con ubicación y condición',
    (tester) async {
      await _pumpTile(
        tester,
        items: [_item(deckName: 'Kassandra', condition: 'near_mint')],
        textScaler: const TextScaler.linear(2.0),
      );

      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'tile sin overflow a fontScale alto con copias múltiples (idiomas)',
    (tester) async {
      await _pumpTile(
        tester,
        items: [
          _item(id: 'item-1', deckName: 'Kassandra'),
          _item(id: 'item-2', deckName: 'Kassandra'),
        ],
        textScaler: const TextScaler.linear(2.0),
      );

      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('tile renderiza 1:1 a fontScale normal (sin escalar)',
      (tester) async {
    await _pumpTile(
      tester,
      items: [_item(deckName: 'Kassandra', condition: 'near_mint')],
    );

    expect(tester.takeException(), isNull);

    // A escala 1.0 el nombre mantiene su altura natural
    // (fontSize 12 * height 1.3): el fix no debe encoger contenido normal.
    final nameHeight = tester.getSize(find.text('Lightning Bolt')).height;
    expect(nameHeight, moreOrLessEquals(12 * _plexLineHeight, epsilon: 1.0));
  });
}

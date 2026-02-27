import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/models/search.dart';

void main() {
  group('CollectionPrinting', () {
    test('parses JSON with all fields present', () {
      final json = {
        'id': 'item-1',
        'set_code': 'LAI-001',
        'set_name': 'Lairen Primera Edición',
        'collector_number': '001',
        'rarity': 'rare',
        'quantity': 2,
        'is_foil': true,
        'condition': 'near_mint',
        'location_id': 'loc-1',
        'location_name': 'Binder Principal',
        'image_uri': 'https://example.com/image.jpg',
      };

      final printing = CollectionPrinting.fromJson(json);

      expect(printing.id, 'item-1');
      expect(printing.setCode, 'LAI-001');
      expect(printing.setName, 'Lairen Primera Edición');
      expect(printing.collectorNumber, '001');
      expect(printing.rarity, 'rare');
      expect(printing.quantity, 2);
      expect(printing.isFoil, true);
      expect(printing.condition, 'near_mint');
      expect(printing.locationId, 'loc-1');
      expect(printing.locationName, 'Binder Principal');
      expect(printing.imageUri, 'https://example.com/image.jpg');
    });

    test('parses JSON with null set_name and rarity (Lairen cards)', () {
      // This is the case that caused the bug - Lairen TCG cards may not have
      // set_name or rarity populated in the database
      final json = {
        'id': 'item-2',
        'set_code': 'LAI-001',
        'set_name': null,
        'collector_number': '042',
        'rarity': null,
        'quantity': 1,
        'is_foil': false,
        'condition': null,
        'location_id': null,
        'location_name': null,
        'deck_id': null,
        'deck_name': null,
        'image_uri': null,
      };

      // This should NOT throw "Type 'Null' is not a subtype of type 'String'"
      final printing = CollectionPrinting.fromJson(json);

      expect(printing.id, 'item-2');
      expect(printing.setCode, 'LAI-001');
      expect(printing.setName, isNull);
      expect(printing.collectorNumber, '042');
      expect(printing.rarity, isNull);
      expect(printing.quantity, 1);
      expect(printing.isFoil, false);
      expect(printing.condition, isNull);
      expect(printing.locationId, isNull);
      expect(printing.locationName, isNull);
      expect(printing.deckId, isNull);
      expect(printing.deckName, isNull);
      expect(printing.imageUri, isNull);
    });

    test('parses JSON with missing set_name and rarity keys', () {
      // API might omit the keys entirely instead of sending null
      final json = {
        'id': 'item-3',
        'set_code': 'LAI-002',
        'collector_number': '123',
        'quantity': 3,
        'is_foil': true,
      };

      final printing = CollectionPrinting.fromJson(json);

      expect(printing.id, 'item-3');
      expect(printing.setCode, 'LAI-002');
      expect(printing.setName, isNull);
      expect(printing.collectorNumber, '123');
      expect(printing.rarity, isNull);
      expect(printing.quantity, 3);
      expect(printing.isFoil, true);
    });
  });

  group('CollectionSearchResult', () {
    test('parses search result with Lairen printings that have null rarity', () {
      final json = {
        'canonical_name': 'Dragón Ancestral',
        'similarity': 0.89,
        'total_quantity': 5,
        'total_printings': 2,
        'type_line': 'Creature — Dragon',
        'mana_cost': '{4}{R}{R}',
        'printings': [
          {
            'id': 'p1',
            'set_code': 'LAI-001',
            'set_name': null,
            'collector_number': '001',
            'rarity': null,
            'quantity': 3,
            'is_foil': false,
          },
          {
            'id': 'p2',
            'set_code': 'LAI-002',
            'set_name': 'Expansión Fuego',
            'collector_number': '015',
            'rarity': 'mythic',
            'quantity': 2,
            'is_foil': true,
          },
        ],
      };

      final result = CollectionSearchResult.fromJson(json);

      expect(result.canonicalName, 'Dragón Ancestral');
      expect(result.similarity, 0.89);
      expect(result.totalQuantity, 5);
      expect(result.totalPrintings, 2);
      expect(result.printings.length, 2);

      // First printing has null values
      expect(result.printings[0].setName, isNull);
      expect(result.printings[0].rarity, isNull);

      // Second printing has values
      expect(result.printings[1].setName, 'Expansión Fuego');
      expect(result.printings[1].rarity, 'mythic');
    });
  });
}

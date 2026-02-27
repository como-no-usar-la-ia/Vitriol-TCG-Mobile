import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/models/search.dart';

void main() {
  group('SemanticSearchResult', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'id': 'sr1',
        'canonical_name': 'Lightning Bolt',
        'set_code': 'LEA',
        'collector_number': '161',
        'rarity': 'common',
        'type_line': 'Instant',
        'mana_cost': '{R}',
        'image_uri': 'https://img.example.com/bolt.jpg',
        'similarity': 0.95,
      };

      final result = SemanticSearchResult.fromJson(json);

      expect(result.id, 'sr1');
      expect(result.canonicalName, 'Lightning Bolt');
      expect(result.setCode, 'LEA');
      expect(result.collectorNumber, '161');
      expect(result.rarity, 'common');
      expect(result.typeLine, 'Instant');
      expect(result.manaCost, '{R}');
      expect(result.imageUri, 'https://img.example.com/bolt.jpg');
      expect(result.similarity, 0.95);
    });

    test('parses with nullable fields absent from JSON', () {
      final json = {
        'id': 'sr2',
        'canonical_name': 'Unknown Card',
        'similarity': 0.5,
      };

      final result = SemanticSearchResult.fromJson(json);

      expect(result.setCode, isNull);
      expect(result.collectorNumber, isNull);
      expect(result.rarity, isNull);
      expect(result.typeLine, isNull);
      expect(result.manaCost, isNull);
      expect(result.imageUri, isNull);
    });

    test('toJson produces snake_case keys', () {
      const result = SemanticSearchResult(
        id: 'sr1',
        canonicalName: 'Lightning Bolt',
        setCode: 'LEA',
        collectorNumber: '161',
        rarity: 'common',
        typeLine: 'Instant',
        manaCost: '{R}',
        imageUri: 'https://img.example.com/bolt.jpg',
        similarity: 0.95,
      );

      final json = result.toJson();

      expect(json.containsKey('canonical_name'), isTrue);
      expect(json.containsKey('set_code'), isTrue);
      expect(json.containsKey('collector_number'), isTrue);
      expect(json.containsKey('type_line'), isTrue);
      expect(json.containsKey('mana_cost'), isTrue);
      expect(json.containsKey('image_uri'), isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('canonicalName'), isFalse);
      expect(json.containsKey('setCode'), isFalse);
      expect(json.containsKey('collectorNumber'), isFalse);
      expect(json.containsKey('typeLine'), isFalse);
      expect(json.containsKey('manaCost'), isFalse);
      expect(json.containsKey('imageUri'), isFalse);
    });
  });

  group('SemanticSearchResponse', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'query': 'red burn spell',
        'results': [
          {
            'id': 'sr1',
            'canonical_name': 'Lightning Bolt',
            'similarity': 0.95,
          },
          {
            'id': 'sr2',
            'canonical_name': 'Shock',
            'similarity': 0.85,
          },
        ],
        'total': 2,
      };

      final result = SemanticSearchResponse.fromJson(json);

      expect(result.query, 'red burn spell');
      expect(result.results.length, 2);
      expect(result.results[0].canonicalName, 'Lightning Bolt');
      expect(result.results[1].canonicalName, 'Shock');
      expect(result.total, 2);
    });

    test('parses empty results list', () {
      final json = {
        'query': 'nonexistent card',
        'results': <Map<String, dynamic>>[],
        'total': 0,
      };

      final result = SemanticSearchResponse.fromJson(json);

      expect(result.results, isEmpty);
      expect(result.total, 0);
    });
  });

  group('CardSearchResult', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'name': 'Lightning Bolt',
        'print_count': 42,
        'representative_id': 'rep1',
        'representative_set': 'LEA',
        'image_uri': 'https://img.example.com/bolt.jpg',
      };

      final result = CardSearchResult.fromJson(json);

      expect(result.name, 'Lightning Bolt');
      expect(result.printCount, 42);
      expect(result.representativeId, 'rep1');
      expect(result.representativeSet, 'LEA');
      expect(result.imageUri, 'https://img.example.com/bolt.jpg');
    });

    test('parses with nullable fields absent from JSON', () {
      final json = {
        'name': 'Basic Land',
        'print_count': 100,
        'representative_id': 'rep2',
      };

      final result = CardSearchResult.fromJson(json);

      expect(result.representativeSet, isNull);
      expect(result.imageUri, isNull);
    });

    test('toJson produces snake_case keys', () {
      const result = CardSearchResult(
        name: 'Lightning Bolt',
        printCount: 42,
        representativeId: 'rep1',
        representativeSet: 'LEA',
        imageUri: 'https://img.example.com/bolt.jpg',
      );

      final json = result.toJson();

      expect(json.containsKey('print_count'), isTrue);
      expect(json.containsKey('representative_id'), isTrue);
      expect(json.containsKey('representative_set'), isTrue);
      expect(json.containsKey('image_uri'), isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('printCount'), isFalse);
      expect(json.containsKey('representativeId'), isFalse);
      expect(json.containsKey('representativeSet'), isFalse);
      expect(json.containsKey('imageUri'), isFalse);
    });
  });

  group('CardVersion', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'id': 'v1',
        'set_code': 'LEA',
        'set_name': 'Limited Edition Alpha',
        'collector_number': '161',
        'rarity': 'common',
        'released_at': '1993-08-05',
        'image_uri': 'https://img.example.com/bolt-lea.jpg',
      };

      final result = CardVersion.fromJson(json);

      expect(result.id, 'v1');
      expect(result.setCode, 'LEA');
      expect(result.setName, 'Limited Edition Alpha');
      expect(result.collectorNumber, '161');
      expect(result.rarity, 'common');
      expect(result.releasedAt, '1993-08-05');
      expect(result.imageUri, 'https://img.example.com/bolt-lea.jpg');
    });

    test('parses with nullable image_uri absent', () {
      final json = {
        'id': 'v2',
        'set_code': 'M21',
        'set_name': 'Core Set 2021',
        'collector_number': '200',
        'rarity': 'uncommon',
        'released_at': '2020-07-03',
      };

      final result = CardVersion.fromJson(json);

      expect(result.imageUri, isNull);
    });

    test('toJson produces snake_case keys', () {
      const version = CardVersion(
        id: 'v1',
        setCode: 'LEA',
        setName: 'Limited Edition Alpha',
        collectorNumber: '161',
        rarity: 'common',
        releasedAt: '1993-08-05',
        imageUri: 'https://img.example.com/bolt-lea.jpg',
      );

      final json = version.toJson();

      expect(json.containsKey('set_code'), isTrue);
      expect(json.containsKey('set_name'), isTrue);
      expect(json.containsKey('collector_number'), isTrue);
      expect(json.containsKey('released_at'), isTrue);
      expect(json.containsKey('image_uri'), isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('setCode'), isFalse);
      expect(json.containsKey('setName'), isFalse);
      expect(json.containsKey('collectorNumber'), isFalse);
      expect(json.containsKey('releasedAt'), isFalse);
      expect(json.containsKey('imageUri'), isFalse);
    });
  });

  group('CollectionPrinting', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'id': 'cp1',
        'set_code': 'LEA',
        'set_name': 'Limited Edition Alpha',
        'collector_number': '161',
        'rarity': 'common',
        'quantity': 2,
        'is_foil': false,
        'condition': 'near_mint',
        'location_id': 'loc1',
        'location_name': 'Main Binder',
        'deck_id': 'd1',
        'deck_name': 'Burn Deck',
        'image_uri': 'https://img.example.com/bolt.jpg',
      };

      final result = CollectionPrinting.fromJson(json);

      expect(result.id, 'cp1');
      expect(result.setCode, 'LEA');
      expect(result.setName, 'Limited Edition Alpha');
      expect(result.collectorNumber, '161');
      expect(result.rarity, 'common');
      expect(result.quantity, 2);
      expect(result.isFoil, isFalse);
      expect(result.condition, 'near_mint');
      expect(result.locationId, 'loc1');
      expect(result.locationName, 'Main Binder');
      expect(result.deckId, 'd1');
      expect(result.deckName, 'Burn Deck');
      expect(result.imageUri, 'https://img.example.com/bolt.jpg');
    });

    test('parses with nullable fields absent from JSON', () {
      final json = {
        'id': 'cp2',
        'set_code': 'M21',
        'set_name': 'Core Set 2021',
        'collector_number': '200',
        'rarity': 'uncommon',
        'quantity': 1,
        'is_foil': true,
      };

      final result = CollectionPrinting.fromJson(json);

      expect(result.condition, isNull);
      expect(result.locationId, isNull);
      expect(result.locationName, isNull);
      expect(result.deckId, isNull);
      expect(result.deckName, isNull);
      expect(result.imageUri, isNull);
      expect(result.isFoil, isTrue);
    });

    test('toJson produces snake_case keys', () {
      const printing = CollectionPrinting(
        id: 'cp1',
        setCode: 'LEA',
        setName: 'Limited Edition Alpha',
        collectorNumber: '161',
        rarity: 'common',
        quantity: 2,
        isFoil: false,
        condition: 'near_mint',
        locationId: 'loc1',
        locationName: 'Main Binder',
      );

      final json = printing.toJson();

      expect(json.containsKey('set_code'), isTrue);
      expect(json.containsKey('set_name'), isTrue);
      expect(json.containsKey('collector_number'), isTrue);
      expect(json.containsKey('is_foil'), isTrue);
      expect(json.containsKey('location_id'), isTrue);
      expect(json.containsKey('location_name'), isTrue);
      expect(json.containsKey('deck_id'), isTrue);
      expect(json.containsKey('deck_name'), isTrue);
      expect(json.containsKey('image_uri'), isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('setCode'), isFalse);
      expect(json.containsKey('isFoil'), isFalse);
      expect(json.containsKey('locationId'), isFalse);
    });
  });

  group('CollectionSearchResult', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'canonical_name': 'Lightning Bolt',
        'similarity': 0.95,
        'total_quantity': 6,
        'total_printings': 3,
        'type_line': 'Instant',
        'mana_cost': '{R}',
        'printings': [
          {
            'id': 'cp1',
            'set_code': 'LEA',
            'set_name': 'Limited Edition Alpha',
            'collector_number': '161',
            'rarity': 'common',
            'quantity': 2,
            'is_foil': false,
          },
          {
            'id': 'cp2',
            'set_code': 'M21',
            'set_name': 'Core Set 2021',
            'collector_number': '200',
            'rarity': 'uncommon',
            'quantity': 4,
            'is_foil': true,
          },
        ],
      };

      final result = CollectionSearchResult.fromJson(json);

      expect(result.canonicalName, 'Lightning Bolt');
      expect(result.similarity, 0.95);
      expect(result.totalQuantity, 6);
      expect(result.totalPrintings, 3);
      expect(result.typeLine, 'Instant');
      expect(result.manaCost, '{R}');
      expect(result.printings.length, 2);
      expect(result.printings[0].setCode, 'LEA');
      expect(result.printings[1].isFoil, isTrue);
    });

    test('@Default([]) for printings works when field is absent', () {
      final json = {
        'canonical_name': 'Dark Ritual',
        'similarity': 0.8,
        'total_quantity': 1,
        'total_printings': 1,
      };

      final result = CollectionSearchResult.fromJson(json);

      expect(result.printings, isEmpty);
      expect(result.typeLine, isNull);
      expect(result.manaCost, isNull);
    });

    test('toJson produces snake_case keys', () {
      const result = CollectionSearchResult(
        canonicalName: 'Lightning Bolt',
        similarity: 0.95,
        totalQuantity: 6,
        totalPrintings: 3,
        typeLine: 'Instant',
        manaCost: '{R}',
      );

      final json = result.toJson();

      expect(json.containsKey('canonical_name'), isTrue);
      expect(json.containsKey('total_quantity'), isTrue);
      expect(json.containsKey('total_printings'), isTrue);
      expect(json.containsKey('type_line'), isTrue);
      expect(json.containsKey('mana_cost'), isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('canonicalName'), isFalse);
      expect(json.containsKey('totalQuantity'), isFalse);
      expect(json.containsKey('totalPrintings'), isFalse);
      expect(json.containsKey('typeLine'), isFalse);
      expect(json.containsKey('manaCost'), isFalse);
    });
  });

  group('CollectionSearchResponse', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'query': 'bolt',
        'total': 1,
        'results': [
          {
            'canonical_name': 'Lightning Bolt',
            'similarity': 0.95,
            'total_quantity': 6,
            'total_printings': 3,
            'printings': <Map<String, dynamic>>[],
          },
        ],
      };

      final result = CollectionSearchResponse.fromJson(json);

      expect(result.query, 'bolt');
      expect(result.total, 1);
      expect(result.results.length, 1);
      expect(result.results[0].canonicalName, 'Lightning Bolt');
    });

    test('@Default([]) for results works when field is absent', () {
      final json = {
        'query': 'nothing',
        'total': 0,
      };

      final result = CollectionSearchResponse.fromJson(json);

      expect(result.results, isEmpty);
      expect(result.total, 0);
    });

    test('parses empty results list', () {
      final json = {
        'query': 'nonexistent',
        'total': 0,
        'results': <Map<String, dynamic>>[],
      };

      final result = CollectionSearchResponse.fromJson(json);

      expect(result.results, isEmpty);
    });
  });
}

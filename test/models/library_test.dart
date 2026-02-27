import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/models/library.dart';

void main() {
  group('LibraryItem', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'id': 'li1',
        'catalog_card_id': 'cc1',
        'card_name': 'Lightning Bolt',
        'image_uri': 'https://img.example.com/bolt.jpg',
        'quantity': 4,
        'condition': 'near_mint',
        'language': 'en',
        'is_foil': false,
        'location_id': 'loc1',
        'location_name': 'Binder 1',
        'deck_id': null,
        'deck_name': null,
        'deck_location_name': null,
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-01-01T00:00:00Z',
      };

      final result = LibraryItem.fromJson(json);

      expect(result.id, 'li1');
      expect(result.catalogCardId, 'cc1');
      expect(result.cardName, 'Lightning Bolt');
      expect(result.imageUri, 'https://img.example.com/bolt.jpg');
      expect(result.quantity, 4);
      expect(result.condition, 'near_mint');
      expect(result.language, 'en');
      expect(result.isFoil, isFalse);
      expect(result.locationId, 'loc1');
      expect(result.locationName, 'Binder 1');
      expect(result.deckId, isNull);
      expect(result.deckName, isNull);
      expect(result.deckLocationName, isNull);
      expect(result.createdAt, '2026-01-01T00:00:00Z');
      expect(result.updatedAt, '2026-01-01T00:00:00Z');
    });

    test('parses with nullable fields absent from JSON', () {
      final json = {
        'id': 'li2',
        'catalog_card_id': 'cc2',
        'card_name': 'Dark Ritual',
        'quantity': 1,
        'is_foil': true,
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-01-01T00:00:00Z',
      };

      final result = LibraryItem.fromJson(json);

      expect(result.imageUri, isNull);
      expect(result.condition, isNull);
      expect(result.language, isNull);
      expect(result.locationId, isNull);
      expect(result.locationName, isNull);
      expect(result.deckId, isNull);
      expect(result.deckName, isNull);
      expect(result.deckLocationName, isNull);
      expect(result.isFoil, isTrue);
    });

    test('parses with deck fields populated', () {
      final json = {
        'id': 'li3',
        'catalog_card_id': 'cc3',
        'card_name': 'Counterspell',
        'quantity': 2,
        'is_foil': false,
        'deck_id': 'd1',
        'deck_name': 'Blue Control',
        'deck_location_name': 'Shelf A',
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-01-01T00:00:00Z',
      };

      final result = LibraryItem.fromJson(json);

      expect(result.deckId, 'd1');
      expect(result.deckName, 'Blue Control');
      expect(result.deckLocationName, 'Shelf A');
    });

    test('toJson produces snake_case keys', () {
      const item = LibraryItem(
        id: 'li1',
        catalogCardId: 'cc1',
        cardName: 'Lightning Bolt',
        imageUri: 'https://img.example.com/bolt.jpg',
        quantity: 4,
        condition: 'near_mint',
        language: 'en',
        isFoil: false,
        locationId: 'loc1',
        locationName: 'Binder 1',
        createdAt: '2026-01-01T00:00:00Z',
        updatedAt: '2026-01-01T00:00:00Z',
      );

      final json = item.toJson();

      expect(json.containsKey('catalog_card_id'), isTrue);
      expect(json.containsKey('card_name'), isTrue);
      expect(json.containsKey('image_uri'), isTrue);
      expect(json.containsKey('is_foil'), isTrue);
      expect(json.containsKey('location_id'), isTrue);
      expect(json.containsKey('location_name'), isTrue);
      expect(json.containsKey('deck_id'), isTrue);
      expect(json.containsKey('deck_name'), isTrue);
      expect(json.containsKey('deck_location_name'), isTrue);
      expect(json.containsKey('created_at'), isTrue);
      expect(json.containsKey('updated_at'), isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('catalogCardId'), isFalse);
      expect(json.containsKey('cardName'), isFalse);
      expect(json.containsKey('isFoil'), isFalse);
    });
  });

  group('LibraryItemListResponse', () {
    test('parses snake_case JSON with nested LibraryItems', () {
      final json = {
        'items': [
          {
            'id': 'li1',
            'catalog_card_id': 'cc1',
            'card_name': 'Lightning Bolt',
            'quantity': 4,
            'is_foil': false,
            'created_at': '2026-01-01T00:00:00Z',
            'updated_at': '2026-01-01T00:00:00Z',
          },
          {
            'id': 'li2',
            'catalog_card_id': 'cc2',
            'card_name': 'Dark Ritual',
            'quantity': 1,
            'is_foil': true,
            'created_at': '2026-01-01T00:00:00Z',
            'updated_at': '2026-01-01T00:00:00Z',
          },
        ],
        'total': 50,
        'page': 1,
        'limit': 20,
      };

      final result = LibraryItemListResponse.fromJson(json);

      expect(result.items.length, 2);
      expect(result.items[0].cardName, 'Lightning Bolt');
      expect(result.items[1].cardName, 'Dark Ritual');
      expect(result.total, 50);
      expect(result.page, 1);
      expect(result.limit, 20);
    });

    test('parses empty items list', () {
      final json = {
        'items': <Map<String, dynamic>>[],
        'total': 0,
        'page': 1,
        'limit': 20,
      };

      final result = LibraryItemListResponse.fromJson(json);

      expect(result.items, isEmpty);
      expect(result.total, 0);
    });
  });

  group('AddLibraryItemRequest', () {
    test('toJson produces snake_case keys', () {
      const request = AddLibraryItemRequest(
        catalogCardId: 'cc1',
        quantity: 2,
        condition: 'near_mint',
        language: 'en',
        isFoil: true,
        locationId: 'loc1',
      );

      final json = request.toJson();

      expect(json['catalog_card_id'], 'cc1');
      expect(json['quantity'], 2);
      expect(json['condition'], 'near_mint');
      expect(json['language'], 'en');
      expect(json['is_foil'], isTrue);
      expect(json['location_id'], 'loc1');
      // Must NOT contain camelCase
      expect(json.containsKey('catalogCardId'), isFalse);
      expect(json.containsKey('isFoil'), isFalse);
      expect(json.containsKey('locationId'), isFalse);
    });

    test('@Default(false) for isFoil works when field is absent', () {
      final json = {
        'catalog_card_id': 'cc1',
        'quantity': 1,
      };

      final result = AddLibraryItemRequest.fromJson(json);

      expect(result.isFoil, isFalse);
    });

    test('isFoil=true overrides default', () {
      final json = {
        'catalog_card_id': 'cc1',
        'quantity': 1,
        'is_foil': true,
      };

      final result = AddLibraryItemRequest.fromJson(json);

      expect(result.isFoil, isTrue);
    });

    test('toJson with minimal required fields', () {
      const request = AddLibraryItemRequest(
        catalogCardId: 'cc1',
        quantity: 1,
      );

      final json = request.toJson();

      expect(json['catalog_card_id'], 'cc1');
      expect(json['quantity'], 1);
      expect(json['is_foil'], isFalse); // default
      expect(json['condition'], isNull);
      expect(json['language'], isNull);
      expect(json['location_id'], isNull);
      expect(json['deck_id'], isNull);
    });
  });

  group('UpdateLibraryItemRequest', () {
    test('toJson produces snake_case keys', () {
      const request = UpdateLibraryItemRequest(
        quantity: 3,
        condition: 'lightly_played',
        isFoil: true,
        locationId: 'loc2',
      );

      final json = request.toJson();

      expect(json['quantity'], 3);
      expect(json['condition'], 'lightly_played');
      expect(json['is_foil'], isTrue);
      expect(json['location_id'], 'loc2');
      // Must NOT contain camelCase
      expect(json.containsKey('isFoil'), isFalse);
      expect(json.containsKey('locationId'), isFalse);
    });

    test('toJson with all fields null', () {
      const request = UpdateLibraryItemRequest();

      final json = request.toJson();

      expect(json['quantity'], isNull);
      expect(json['condition'], isNull);
      expect(json['language'], isNull);
      expect(json['is_foil'], isNull);
      expect(json['location_id'], isNull);
      expect(json['deck_id'], isNull);
    });
  });

  group('Location', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'id': 'loc1',
        'name': 'My Binder',
        'location_type': 'binder',
        'description': 'Blue binder',
        'item_count': 42,
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-01-01T00:00:00Z',
      };

      final result = Location.fromJson(json);

      expect(result.id, 'loc1');
      expect(result.name, 'My Binder');
      expect(result.locationType, LocationType.binder);
      expect(result.description, 'Blue binder');
      expect(result.itemCount, 42);
      expect(result.createdAt, '2026-01-01T00:00:00Z');
      expect(result.updatedAt, '2026-01-01T00:00:00Z');
    });

    test('@Default(0) for itemCount works when field is absent', () {
      final json = {
        'id': 'loc2',
        'name': 'Empty Box',
        'location_type': 'box',
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-01-01T00:00:00Z',
      };

      final result = Location.fromJson(json);

      expect(result.itemCount, 0);
    });

    test('parses all location types', () {
      for (final typeStr in ['binder', 'box', 'sleeve', 'deck', 'other']) {
        final json = {
          'id': 'loc-$typeStr',
          'name': 'Test $typeStr',
          'location_type': typeStr,
          'created_at': '2026-01-01T00:00:00Z',
          'updated_at': '2026-01-01T00:00:00Z',
        };

        final result = Location.fromJson(json);
        expect(result.locationType.name, typeStr);
      }
    });

    test('nullable description when absent', () {
      final json = {
        'id': 'loc3',
        'name': 'No Desc',
        'location_type': 'other',
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-01-01T00:00:00Z',
      };

      final result = Location.fromJson(json);

      expect(result.description, isNull);
    });

    test('toJson produces snake_case keys', () {
      const location = Location(
        id: 'loc1',
        name: 'My Binder',
        locationType: LocationType.binder,
        description: 'Blue binder',
        itemCount: 42,
        createdAt: '2026-01-01T00:00:00Z',
        updatedAt: '2026-01-01T00:00:00Z',
      );

      final json = location.toJson();

      expect(json.containsKey('location_type'), isTrue);
      expect(json.containsKey('item_count'), isTrue);
      expect(json.containsKey('created_at'), isTrue);
      expect(json.containsKey('updated_at'), isTrue);
      expect(json.containsKey('locationType'), isFalse);
      expect(json.containsKey('itemCount'), isFalse);
    });
  });

  group('LibraryStats', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'total_items': 100,
        'total_cards': 75,
        'foil_items': 10,
      };

      final result = LibraryStats.fromJson(json);

      expect(result.totalItems, 100);
      expect(result.totalCards, 75);
      expect(result.foilItems, 10);
    });

    test('toJson produces snake_case keys', () {
      const stats = LibraryStats(
        totalItems: 100,
        totalCards: 75,
        foilItems: 10,
      );

      final json = stats.toJson();

      expect(json.containsKey('total_items'), isTrue);
      expect(json.containsKey('total_cards'), isTrue);
      expect(json.containsKey('foil_items'), isTrue);
      expect(json.containsKey('totalItems'), isFalse);
      expect(json.containsKey('totalCards'), isFalse);
      expect(json.containsKey('foilItems'), isFalse);
    });

    test('parses zero values correctly', () {
      final json = {
        'total_items': 0,
        'total_cards': 0,
        'foil_items': 0,
      };

      final result = LibraryStats.fromJson(json);

      expect(result.totalItems, 0);
      expect(result.totalCards, 0);
      expect(result.foilItems, 0);
    });
  });

  group('CardCondition', () {
    test('all enum values have displayName', () {
      expect(CardCondition.mint.displayName, 'Mint');
      expect(CardCondition.nearMint.displayName, 'Near Mint');
      expect(CardCondition.lightlyPlayed.displayName, 'Lightly Played');
      expect(CardCondition.moderatelyPlayed.displayName, 'Moderately Played');
      expect(CardCondition.heavilyPlayed.displayName, 'Heavily Played');
      expect(CardCondition.damaged.displayName, 'Damaged');
    });

    test('enum has correct number of values', () {
      expect(CardCondition.values.length, 6);
    });
  });

  group('LocationType', () {
    test('all enum values have displayName', () {
      expect(LocationType.binder.displayName, 'Binder');
      expect(LocationType.box.displayName, 'Caja');
      expect(LocationType.sleeve.displayName, 'Sleeve');
      expect(LocationType.deck.displayName, 'Mazo');
      expect(LocationType.other.displayName, 'Otro');
    });

    test('enum has correct number of values', () {
      expect(LocationType.values.length, 5);
    });
  });
}

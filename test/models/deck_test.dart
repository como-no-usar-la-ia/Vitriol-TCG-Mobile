import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/models/deck.dart';

void main() {
  group('Deck', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'id': 'd1',
        'name': 'Mono Red Aggro',
        'game_id': 'g1',
        'format_id': 'f1',
        'description': 'Fast aggro',
        'location_id': 'loc1',
        'commander_id': null,
        'card_count': 60,
        'is_archived': false,
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-01-01T00:00:00Z',
      };

      final result = Deck.fromJson(json);

      expect(result.id, 'd1');
      expect(result.name, 'Mono Red Aggro');
      expect(result.gameId, 'g1');
      expect(result.formatId, 'f1');
      expect(result.description, 'Fast aggro');
      expect(result.locationId, 'loc1');
      expect(result.commanderId, isNull);
      expect(result.cardCount, 60);
      expect(result.isArchived, isFalse);
      expect(result.createdAt, '2026-01-01T00:00:00Z');
      expect(result.updatedAt, '2026-01-01T00:00:00Z');
    });

    test('parses with nullable fields absent from JSON', () {
      final json = {
        'id': 'd2',
        'name': 'Simple Deck',
        'game_id': 'g1',
        'card_count': 40,
        'is_archived': false,
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-01-01T00:00:00Z',
      };

      final result = Deck.fromJson(json);

      expect(result.formatId, isNull);
      expect(result.description, isNull);
      expect(result.locationId, isNull);
      expect(result.commanderId, isNull);
    });

    test('is_archived=true parses correctly', () {
      final json = {
        'id': 'd3',
        'name': 'Old Deck',
        'game_id': 'g1',
        'card_count': 60,
        'is_archived': true,
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-01-01T00:00:00Z',
      };

      final result = Deck.fromJson(json);

      expect(result.isArchived, isTrue);
    });

    test('toJson produces snake_case keys', () {
      const deck = Deck(
        id: 'd1',
        name: 'Mono Red Aggro',
        gameId: 'g1',
        formatId: 'f1',
        description: 'Fast aggro',
        locationId: 'loc1',
        cardCount: 60,
        isArchived: false,
        createdAt: '2026-01-01T00:00:00Z',
        updatedAt: '2026-01-01T00:00:00Z',
      );

      final json = deck.toJson();

      expect(json.containsKey('game_id'), isTrue);
      expect(json.containsKey('format_id'), isTrue);
      expect(json.containsKey('location_id'), isTrue);
      expect(json.containsKey('commander_id'), isTrue);
      expect(json.containsKey('card_count'), isTrue);
      expect(json.containsKey('is_archived'), isTrue);
      expect(json.containsKey('created_at'), isTrue);
      expect(json.containsKey('updated_at'), isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('gameId'), isFalse);
      expect(json.containsKey('formatId'), isFalse);
      expect(json.containsKey('cardCount'), isFalse);
      expect(json.containsKey('isArchived'), isFalse);
    });
  });

  group('CreateDeckRequest', () {
    test('toJson produces snake_case keys', () {
      const request = CreateDeckRequest(
        name: 'New Deck',
        gameId: 'g1',
        formatId: 'f1',
        description: 'A new deck',
        locationId: 'loc1',
      );

      final json = request.toJson();

      expect(json['name'], 'New Deck');
      expect(json['game_id'], 'g1');
      expect(json['format_id'], 'f1');
      expect(json['description'], 'A new deck');
      expect(json['location_id'], 'loc1');
      // Must NOT contain camelCase
      expect(json.containsKey('gameId'), isFalse);
      expect(json.containsKey('formatId'), isFalse);
      expect(json.containsKey('locationId'), isFalse);
    });

    test('toJson with minimal required fields', () {
      const request = CreateDeckRequest(
        name: 'Minimal Deck',
        gameId: 'g1',
      );

      final json = request.toJson();

      expect(json['name'], 'Minimal Deck');
      expect(json['game_id'], 'g1');
      expect(json['format_id'], isNull);
      expect(json['description'], isNull);
      expect(json['location_id'], isNull);
    });

    test('fromJson parses snake_case correctly', () {
      final json = {
        'name': 'Parsed Deck',
        'game_id': 'g2',
        'format_id': 'f3',
        'description': 'desc',
        'location_id': 'loc5',
      };

      final result = CreateDeckRequest.fromJson(json);

      expect(result.name, 'Parsed Deck');
      expect(result.gameId, 'g2');
      expect(result.formatId, 'f3');
      expect(result.description, 'desc');
      expect(result.locationId, 'loc5');
    });
  });

  group('UpdateDeckRequest', () {
    test('toJson produces snake_case keys', () {
      const request = UpdateDeckRequest(
        name: 'Updated Deck',
        description: 'Updated desc',
        locationId: 'loc2',
        formatId: 'f2',
        isArchived: true,
      );

      final json = request.toJson();

      expect(json['name'], 'Updated Deck');
      expect(json['description'], 'Updated desc');
      expect(json['location_id'], 'loc2');
      expect(json['format_id'], 'f2');
      expect(json['is_archived'], isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('locationId'), isFalse);
      expect(json.containsKey('formatId'), isFalse);
      expect(json.containsKey('isArchived'), isFalse);
    });

    test('toJson with all fields null', () {
      const request = UpdateDeckRequest();

      final json = request.toJson();

      expect(json['name'], isNull);
      expect(json['description'], isNull);
      expect(json['location_id'], isNull);
      expect(json['format_id'], isNull);
      expect(json['is_archived'], isNull);
    });

    test('fromJson parses snake_case correctly', () {
      final json = {
        'name': 'Renamed',
        'is_archived': false,
      };

      final result = UpdateDeckRequest.fromJson(json);

      expect(result.name, 'Renamed');
      expect(result.isArchived, isFalse);
      expect(result.description, isNull);
    });
  });

  group('DeckStats', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'deck_id': 'd1',
        'name': 'Mono Red Aggro',
        'card_count': 60,
        'item_count': 75,
        'actual_card_count': 62,
        'is_archived': false,
        'location_id': 'loc1',
      };

      final result = DeckStats.fromJson(json);

      expect(result.deckId, 'd1');
      expect(result.name, 'Mono Red Aggro');
      expect(result.cardCount, 60);
      expect(result.itemCount, 75);
      expect(result.actualCardCount, 62);
      expect(result.isArchived, isFalse);
      expect(result.locationId, 'loc1');
    });

    test('parses with nullable location_id absent', () {
      final json = {
        'deck_id': 'd2',
        'name': 'No Location',
        'card_count': 40,
        'item_count': 50,
        'actual_card_count': 42,
        'is_archived': true,
      };

      final result = DeckStats.fromJson(json);

      expect(result.locationId, isNull);
      expect(result.isArchived, isTrue);
    });

    test('toJson produces snake_case keys', () {
      const stats = DeckStats(
        deckId: 'd1',
        name: 'Test Deck',
        cardCount: 60,
        itemCount: 75,
        actualCardCount: 62,
        isArchived: false,
        locationId: 'loc1',
      );

      final json = stats.toJson();

      expect(json.containsKey('deck_id'), isTrue);
      expect(json.containsKey('card_count'), isTrue);
      expect(json.containsKey('item_count'), isTrue);
      expect(json.containsKey('actual_card_count'), isTrue);
      expect(json.containsKey('is_archived'), isTrue);
      expect(json.containsKey('location_id'), isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('deckId'), isFalse);
      expect(json.containsKey('cardCount'), isFalse);
      expect(json.containsKey('itemCount'), isFalse);
      expect(json.containsKey('actualCardCount'), isFalse);
      expect(json.containsKey('isArchived'), isFalse);
      expect(json.containsKey('locationId'), isFalse);
    });
  });
}

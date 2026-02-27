import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/models/game.dart';

void main() {
  group('Game', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'id': 'g1',
        'code': 'mtg',
        'name': 'Magic: The Gathering',
        'is_active': true,
      };

      final result = Game.fromJson(json);

      expect(result.id, 'g1');
      expect(result.code, 'mtg');
      expect(result.name, 'Magic: The Gathering');
      expect(result.isActive, isTrue);
    });

    test('is_active=false parses correctly (production bug regression)', () {
      final json = {
        'id': 'g2',
        'code': 'retired',
        'name': 'Retired Game',
        'is_active': false,
      };

      final result = Game.fromJson(json);

      expect(result.isActive, isFalse);
    });

    test('toJson produces snake_case keys', () {
      const game = Game(
        id: 'g1',
        code: 'mtg',
        name: 'Magic: The Gathering',
        isActive: true,
      );

      final json = game.toJson();

      expect(json.containsKey('is_active'), isTrue);
      expect(json['is_active'], isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('isActive'), isFalse);
    });

    test('round-trips through toJson/fromJson', () {
      const original = Game(
        id: 'g1',
        code: 'mtg',
        name: 'Magic: The Gathering',
        isActive: true,
      );

      final restored = Game.fromJson(original.toJson());

      expect(restored, original);
    });

    test('round-trips with is_active=false', () {
      const original = Game(
        id: 'g2',
        code: 'old',
        name: 'Old Game',
        isActive: false,
      );

      final restored = Game.fromJson(original.toJson());

      expect(restored, original);
      expect(restored.isActive, isFalse);
    });
  });

  group('GameFormat', () {
    test('parses snake_case JSON from API correctly', () {
      final json = {
        'id': 'f1',
        'game_id': 'g1',
        'code': 'standard',
        'name': 'Standard',
        'is_active': true,
      };

      final result = GameFormat.fromJson(json);

      expect(result.id, 'f1');
      expect(result.gameId, 'g1');
      expect(result.code, 'standard');
      expect(result.name, 'Standard');
      expect(result.isActive, isTrue);
    });

    test('is_active=false parses correctly (production bug regression)', () {
      final json = {
        'id': 'f2',
        'game_id': 'g1',
        'code': 'extended',
        'name': 'Extended',
        'is_active': false,
      };

      final result = GameFormat.fromJson(json);

      expect(result.isActive, isFalse);
    });

    test('toJson produces snake_case keys', () {
      const format = GameFormat(
        id: 'f1',
        gameId: 'g1',
        code: 'standard',
        name: 'Standard',
        isActive: true,
      );

      final json = format.toJson();

      expect(json.containsKey('game_id'), isTrue);
      expect(json.containsKey('is_active'), isTrue);
      expect(json['game_id'], 'g1');
      expect(json['is_active'], isTrue);
      // Must NOT contain camelCase
      expect(json.containsKey('gameId'), isFalse);
      expect(json.containsKey('isActive'), isFalse);
    });

    test('round-trips through toJson/fromJson', () {
      const original = GameFormat(
        id: 'f1',
        gameId: 'g1',
        code: 'standard',
        name: 'Standard',
        isActive: true,
      );

      final restored = GameFormat.fromJson(original.toJson());

      expect(restored, original);
    });
  });
}

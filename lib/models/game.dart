import 'package:freezed_annotation/freezed_annotation.dart';

part 'game.freezed.dart';
part 'game.g.dart';

@freezed
class Game with _$Game {
  const factory Game({
    required String id,
    required String code,
    required String name,
    @JsonKey(name: 'is_active') required bool isActive,
  }) = _Game;

  factory Game.fromJson(Map<String, dynamic> json) => _$GameFromJson(json);
}

@freezed
class GameFormat with _$GameFormat {
  const factory GameFormat({
    required String id,
    @JsonKey(name: 'game_id') required String gameId,
    required String code,
    required String name,
    @JsonKey(name: 'is_active') required bool isActive,
  }) = _GameFormat;

  factory GameFormat.fromJson(Map<String, dynamic> json) =>
      _$GameFormatFromJson(json);
}

@freezed
class GameConfig with _$GameConfig {
  const factory GameConfig({
    @JsonKey(name: 'game_id') required String gameId,
    @JsonKey(name: 'game_code') required String gameCode,
    required List<String> colors,
    @JsonKey(name: 'card_types') required List<String> cardTypes,
    required List<String> rarities,
    @JsonKey(name: 'basic_lands') required List<String> basicLands,
    @JsonKey(name: 'has_mana_cost') required bool hasManaColor,
    @JsonKey(name: 'has_sideboard') required bool hasSideboard,
    @JsonKey(name: 'has_commander') required bool hasCommander,
  }) = _GameConfig;

  factory GameConfig.fromJson(Map<String, dynamic> json) =>
      _$GameConfigFromJson(json);
}

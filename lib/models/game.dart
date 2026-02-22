import 'package:freezed_annotation/freezed_annotation.dart';

part 'game.freezed.dart';
part 'game.g.dart';

@freezed
class Game with _$Game {
  const factory Game({
    required String id,
    required String code,
    required String name,
    required bool isActive,
  }) = _Game;

  factory Game.fromJson(Map<String, dynamic> json) => _$GameFromJson(json);
}

@freezed
class GameFormat with _$GameFormat {
  const factory GameFormat({
    required String id,
    required String gameId,
    required String code,
    required String name,
    required bool isActive,
  }) = _GameFormat;

  factory GameFormat.fromJson(Map<String, dynamic> json) =>
      _$GameFormatFromJson(json);
}

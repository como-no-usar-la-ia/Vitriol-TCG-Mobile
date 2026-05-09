import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck.freezed.dart';
part 'deck.g.dart';

@freezed
class Deck with _$Deck {
  const factory Deck({
    required String id,
    required String name,
    @JsonKey(name: 'game_id') required String gameId,
    @JsonKey(name: 'game_code') String? gameCode,
    @JsonKey(name: 'card_count') required int cardCount,
    @JsonKey(name: 'is_archived') required bool isArchived,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'updated_at') required String updatedAt,
    @JsonKey(name: 'format_id') String? formatId,
    String? description,
    @JsonKey(name: 'location_id') String? locationId,
    @JsonKey(name: 'commander_id') String? commanderId,
  }) = _Deck;

  factory Deck.fromJson(Map<String, dynamic> json) => _$DeckFromJson(json);
}

@freezed
class CreateDeckRequest with _$CreateDeckRequest {
  const factory CreateDeckRequest({
    required String name,
    @JsonKey(name: 'game_id') required String gameId,
    @JsonKey(name: 'format_id') String? formatId,
    String? description,
    @JsonKey(name: 'location_id') String? locationId,
    @JsonKey(name: 'commander_id') String? commanderId,
  }) = _CreateDeckRequest;

  factory CreateDeckRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateDeckRequestFromJson(json);
}

@freezed
class UpdateDeckRequest with _$UpdateDeckRequest {
  const factory UpdateDeckRequest({
    @JsonKey(includeIfNull: false) String? name,
    @JsonKey(name: 'description', includeIfNull: false) String? description,
    @JsonKey(name: 'location_id') String? locationId,  // Can be explicitly set to null to clear
    @JsonKey(name: 'format_id', includeIfNull: false) String? formatId,
    @JsonKey(name: 'is_archived', includeIfNull: false) bool? isArchived,
    @JsonKey(name: 'commander_id', includeIfNull: false) String? commanderId,
  }) = _UpdateDeckRequest;

  factory UpdateDeckRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateDeckRequestFromJson(json);
}

@freezed
class DeckStats with _$DeckStats {
  const factory DeckStats({
    @JsonKey(name: 'deck_id') required String deckId,
    required String name,
    @JsonKey(name: 'card_count') required int cardCount,
    @JsonKey(name: 'item_count') required int itemCount,
    @JsonKey(name: 'actual_card_count') required int actualCardCount,
    @JsonKey(name: 'is_archived') required bool isArchived,
    @JsonKey(name: 'location_id') String? locationId,
  }) = _DeckStats;

  factory DeckStats.fromJson(Map<String, dynamic> json) =>
      _$DeckStatsFromJson(json);
}

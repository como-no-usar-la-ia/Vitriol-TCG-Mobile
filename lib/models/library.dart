import 'package:freezed_annotation/freezed_annotation.dart';

part 'library.freezed.dart';
part 'library.g.dart';

/// Card condition values as used by the BFF API (strings, not ints)
enum CardCondition {
  @JsonValue('mint')
  mint,
  @JsonValue('near_mint')
  nearMint,
  @JsonValue('lightly_played')
  lightlyPlayed,
  @JsonValue('played')
  moderatelyPlayed,
  @JsonValue('heavily_played')
  heavilyPlayed,
  @JsonValue('damaged')
  damaged;

  String get displayName {
    switch (this) {
      case CardCondition.mint:
        return 'Mint';
      case CardCondition.nearMint:
        return 'Near Mint';
      case CardCondition.lightlyPlayed:
        return 'Lightly Played';
      case CardCondition.moderatelyPlayed:
        return 'Moderately Played';
      case CardCondition.heavilyPlayed:
        return 'Heavily Played';
      case CardCondition.damaged:
        return 'Damaged';
    }
  }
}

@freezed
class LibraryItem with _$LibraryItem {
  const factory LibraryItem({
    required String id,
    @JsonKey(name: 'catalog_card_id') required String catalogCardId,
    @JsonKey(name: 'card_name') required String cardName,
    @JsonKey(name: 'image_uri') String? imageUri,
    required int quantity,
    String? condition,
    String? language,
    @JsonKey(name: 'is_foil') required bool isFoil,
    @JsonKey(name: 'is_sideboard') @Default(false) bool isSideboard,
    @JsonKey(name: 'location_id') String? locationId,
    @JsonKey(name: 'location_name') String? locationName,
    @JsonKey(name: 'deck_id') String? deckId,
    @JsonKey(name: 'deck_name') String? deckName,
    @JsonKey(name: 'deck_location_name') String? deckLocationName,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'updated_at') required String updatedAt,
  }) = _LibraryItem;

  factory LibraryItem.fromJson(Map<String, dynamic> json) =>
      _$LibraryItemFromJson(json);
}

@freezed
class LibraryItemListResponse with _$LibraryItemListResponse {
  const factory LibraryItemListResponse({
    required List<LibraryItem> items,
    required int total,
    required int page,
    required int limit,
  }) = _LibraryItemListResponse;

  factory LibraryItemListResponse.fromJson(Map<String, dynamic> json) =>
      _$LibraryItemListResponseFromJson(json);
}

@freezed
class AddLibraryItemRequest with _$AddLibraryItemRequest {
  const factory AddLibraryItemRequest({
    @JsonKey(name: 'catalog_card_id') required String catalogCardId,
    required int quantity,
    @JsonKey(includeIfNull: false) String? condition,
    @JsonKey(includeIfNull: false) String? language,
    @JsonKey(name: 'is_foil') @Default(false) bool isFoil,
    @JsonKey(name: 'is_sideboard') @Default(false) bool isSideboard,
    @JsonKey(name: 'location_id') String? locationId,
    @JsonKey(name: 'deck_id') String? deckId,
  }) = _AddLibraryItemRequest;

  factory AddLibraryItemRequest.fromJson(Map<String, dynamic> json) =>
      _$AddLibraryItemRequestFromJson(json);
}

@freezed
class UpdateLibraryItemRequest with _$UpdateLibraryItemRequest {
  const factory UpdateLibraryItemRequest({
    int? quantity,
    String? condition,
    String? language,
    @JsonKey(name: 'is_foil') bool? isFoil,
    @JsonKey(name: 'is_sideboard') bool? isSideboard,
    @JsonKey(name: 'location_id') String? locationId,
    @JsonKey(name: 'deck_id') String? deckId,
    @JsonKey(name: 'catalog_card_id') String? catalogCardId,
  }) = _UpdateLibraryItemRequest;

  factory UpdateLibraryItemRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateLibraryItemRequestFromJson(json);
}

enum LocationType {
  @JsonValue('binder')
  binder,
  @JsonValue('box')
  box,
  @JsonValue('sleeve')
  sleeve,
  @JsonValue('deck')
  deck,
  @JsonValue('other')
  other;

  String get displayName => switch (this) {
        LocationType.binder => 'Binder',
        LocationType.box => 'Caja',
        LocationType.sleeve => 'Sleeve',
        LocationType.deck => 'Mazo',
        LocationType.other => 'Otro',
      };
}

@freezed
class Location with _$Location {
  const factory Location({
    required String id,
    required String name,
    @JsonKey(name: 'location_type') required LocationType locationType,
    String? description,
    @JsonKey(name: 'item_count') @Default(0) int itemCount,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'updated_at') required String updatedAt,
  }) = _Location;

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);
}

@freezed
class LibraryStats with _$LibraryStats {
  const factory LibraryStats({
    @JsonKey(name: 'total_items') required int totalItems,
    @JsonKey(name: 'total_cards') required int totalCards,
    @JsonKey(name: 'foil_items') required int foilItems,
  }) = _LibraryStats;

  factory LibraryStats.fromJson(Map<String, dynamic> json) =>
      _$LibraryStatsFromJson(json);
}

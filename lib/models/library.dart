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
  @JsonValue('moderately_played')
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
    required String catalogCardId,
    required String cardName,
    String? imageUri,
    required int quantity,
    String? condition,
    String? language,
    required bool isFoil,
    String? locationId,
    String? locationName,
    String? deckId,
    String? deckName,
    String? deckLocationName,
    required String createdAt,
    required String updatedAt,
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
    required String catalogCardId,
    required int quantity,
    String? condition,
    String? language,
    @Default(false) bool isFoil,
    String? locationId,
    String? deckId,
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
    bool? isFoil,
    String? locationId,
    String? deckId,
  }) = _UpdateLibraryItemRequest;

  factory UpdateLibraryItemRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateLibraryItemRequestFromJson(json);
}

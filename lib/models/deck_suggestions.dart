import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_suggestions.freezed.dart';
part 'deck_suggestions.g.dart';

@freezed
class SuggestedCard with _$SuggestedCard {
  const factory SuggestedCard({
    @JsonKey(name: 'card_name') required String cardName,
    @JsonKey(name: 'catalog_item_id') required String catalogItemId,
    required String reason,
    @JsonKey(name: 'relevance_score') required double relevanceScore,
    @JsonKey(name: 'type_line') String? typeLine,
    @JsonKey(name: 'mana_cost') String? manaCost,
    @JsonKey(name: 'image_uri') String? imageUri,
  }) = _SuggestedCard;

  factory SuggestedCard.fromJson(Map<String, dynamic> json) =>
      _$SuggestedCardFromJson(json);
}

@freezed
class DeckSuggestions with _$DeckSuggestions {
  const factory DeckSuggestions({
    @JsonKey(name: 'deck_id') required String deckId,
    @JsonKey(name: 'deck_name') required String deckName,
    @JsonKey(name: 'current_card_count') required int currentCardCount,
    required List<SuggestedCard> suggestions,
  }) = _DeckSuggestions;

  factory DeckSuggestions.fromJson(Map<String, dynamic> json) =>
      _$DeckSuggestionsFromJson(json);
}

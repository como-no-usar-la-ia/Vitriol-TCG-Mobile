// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_suggestions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeckReferenceImpl _$$DeckReferenceImplFromJson(Map<String, dynamic> json) =>
    _$DeckReferenceImpl(
      deckId: json['deck_id'] as String,
      deckName: json['deck_name'] as String,
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$$DeckReferenceImplToJson(_$DeckReferenceImpl instance) =>
    <String, dynamic>{
      'deck_id': instance.deckId,
      'deck_name': instance.deckName,
      'quantity': instance.quantity,
    };

_$SuggestedCardImpl _$$SuggestedCardImplFromJson(Map<String, dynamic> json) =>
    _$SuggestedCardImpl(
      cardName: json['card_name'] as String,
      catalogItemId: json['catalog_item_id'] as String,
      reason: json['reason'] as String,
      relevanceScore: (json['relevance_score'] as num).toDouble(),
      typeLine: json['type_line'] as String?,
      manaCost: json['mana_cost'] as String?,
      imageUri: json['image_uri'] as String?,
      inCollection: json['in_collection'] as bool? ?? false,
      availableCount: (json['available_count'] as num?)?.toInt() ?? 0,
      otherDecks: (json['other_decks'] as List<dynamic>?)
              ?.map((e) => DeckReference.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$SuggestedCardImplToJson(_$SuggestedCardImpl instance) =>
    <String, dynamic>{
      'card_name': instance.cardName,
      'catalog_item_id': instance.catalogItemId,
      'reason': instance.reason,
      'relevance_score': instance.relevanceScore,
      'type_line': instance.typeLine,
      'mana_cost': instance.manaCost,
      'image_uri': instance.imageUri,
      'in_collection': instance.inCollection,
      'available_count': instance.availableCount,
      'other_decks': instance.otherDecks,
    };

_$DeckSuggestionsImpl _$$DeckSuggestionsImplFromJson(
        Map<String, dynamic> json) =>
    _$DeckSuggestionsImpl(
      deckId: json['deck_id'] as String,
      deckName: json['deck_name'] as String,
      currentCardCount: (json['current_card_count'] as num).toInt(),
      suggestions: (json['suggestions'] as List<dynamic>)
          .map((e) => SuggestedCard.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DeckSuggestionsImplToJson(
        _$DeckSuggestionsImpl instance) =>
    <String, dynamic>{
      'deck_id': instance.deckId,
      'deck_name': instance.deckName,
      'current_card_count': instance.currentCardCount,
      'suggestions': instance.suggestions,
    };

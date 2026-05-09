// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeckImpl _$$DeckImplFromJson(Map<String, dynamic> json) => _$DeckImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      gameId: json['game_id'] as String,
      gameCode: json['game_code'] as String?,
      cardCount: (json['card_count'] as num).toInt(),
      isArchived: json['is_archived'] as bool,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      formatId: json['format_id'] as String?,
      description: json['description'] as String?,
      locationId: json['location_id'] as String?,
      commanderId: json['commander_id'] as String?,
    );

Map<String, dynamic> _$$DeckImplToJson(_$DeckImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'game_id': instance.gameId,
      'game_code': instance.gameCode,
      'card_count': instance.cardCount,
      'is_archived': instance.isArchived,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'format_id': instance.formatId,
      'description': instance.description,
      'location_id': instance.locationId,
      'commander_id': instance.commanderId,
    };

_$CreateDeckRequestImpl _$$CreateDeckRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateDeckRequestImpl(
      name: json['name'] as String,
      gameId: json['game_id'] as String,
      formatId: json['format_id'] as String?,
      description: json['description'] as String?,
      locationId: json['location_id'] as String?,
      commanderId: json['commander_id'] as String?,
    );

Map<String, dynamic> _$$CreateDeckRequestImplToJson(
        _$CreateDeckRequestImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'game_id': instance.gameId,
      'format_id': instance.formatId,
      'description': instance.description,
      'location_id': instance.locationId,
      'commander_id': instance.commanderId,
    };

_$UpdateDeckRequestImpl _$$UpdateDeckRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateDeckRequestImpl(
      name: json['name'] as String?,
      description: json['description'] as String?,
      locationId: json['location_id'] as String?,
      formatId: json['format_id'] as String?,
      isArchived: json['is_archived'] as bool?,
      commanderId: json['commander_id'] as String?,
    );

Map<String, dynamic> _$$UpdateDeckRequestImplToJson(
        _$UpdateDeckRequestImpl instance) =>
    <String, dynamic>{
      if (instance.name case final value?) 'name': value,
      if (instance.description case final value?) 'description': value,
      'location_id': instance.locationId,
      if (instance.formatId case final value?) 'format_id': value,
      if (instance.isArchived case final value?) 'is_archived': value,
      if (instance.commanderId case final value?) 'commander_id': value,
    };

_$DeckStatsImpl _$$DeckStatsImplFromJson(Map<String, dynamic> json) =>
    _$DeckStatsImpl(
      deckId: json['deck_id'] as String,
      name: json['name'] as String,
      cardCount: (json['card_count'] as num).toInt(),
      itemCount: (json['item_count'] as num).toInt(),
      actualCardCount: (json['actual_card_count'] as num).toInt(),
      isArchived: json['is_archived'] as bool,
      locationId: json['location_id'] as String?,
    );

Map<String, dynamic> _$$DeckStatsImplToJson(_$DeckStatsImpl instance) =>
    <String, dynamic>{
      'deck_id': instance.deckId,
      'name': instance.name,
      'card_count': instance.cardCount,
      'item_count': instance.itemCount,
      'actual_card_count': instance.actualCardCount,
      'is_archived': instance.isArchived,
      'location_id': instance.locationId,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GameImpl _$$GameImplFromJson(Map<String, dynamic> json) => _$GameImpl(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$$GameImplToJson(_$GameImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'is_active': instance.isActive,
    };

_$GameFormatImpl _$$GameFormatImplFromJson(Map<String, dynamic> json) =>
    _$GameFormatImpl(
      id: json['id'] as String,
      gameId: json['game_id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$$GameFormatImplToJson(_$GameFormatImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'game_id': instance.gameId,
      'code': instance.code,
      'name': instance.name,
      'is_active': instance.isActive,
    };

_$GameConfigImpl _$$GameConfigImplFromJson(Map<String, dynamic> json) =>
    _$GameConfigImpl(
      gameId: json['game_id'] as String,
      gameCode: json['game_code'] as String,
      colors:
          (json['colors'] as List<dynamic>).map((e) => e as String).toList(),
      cardTypes: (json['card_types'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      rarities:
          (json['rarities'] as List<dynamic>).map((e) => e as String).toList(),
      basicLands: (json['basic_lands'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      hasManaColor: json['has_mana_cost'] as bool,
      hasSideboard: json['has_sideboard'] as bool,
      hasCommander: json['has_commander'] as bool,
    );

Map<String, dynamic> _$$GameConfigImplToJson(_$GameConfigImpl instance) =>
    <String, dynamic>{
      'game_id': instance.gameId,
      'game_code': instance.gameCode,
      'colors': instance.colors,
      'card_types': instance.cardTypes,
      'rarities': instance.rarities,
      'basic_lands': instance.basicLands,
      'has_mana_cost': instance.hasManaColor,
      'has_sideboard': instance.hasSideboard,
      'has_commander': instance.hasCommander,
    };

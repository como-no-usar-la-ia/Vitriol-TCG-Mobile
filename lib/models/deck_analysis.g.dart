// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_analysis.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ManaCurvePointImpl _$$ManaCurvePointImplFromJson(Map<String, dynamic> json) =>
    _$ManaCurvePointImpl(
      cmc: (json['cmc'] as num).toInt(),
      count: (json['count'] as num).toInt(),
      cards: (json['cards'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$ManaCurvePointImplToJson(
        _$ManaCurvePointImpl instance) =>
    <String, dynamic>{
      'cmc': instance.cmc,
      'count': instance.count,
      'cards': instance.cards,
    };

_$ColorDistributionImpl _$$ColorDistributionImplFromJson(
        Map<String, dynamic> json) =>
    _$ColorDistributionImpl(
      color: json['color'] as String,
      count: (json['count'] as num).toInt(),
      percentage: (json['percentage'] as num).toDouble(),
      symbols: json['symbols'] as String,
    );

Map<String, dynamic> _$$ColorDistributionImplToJson(
        _$ColorDistributionImpl instance) =>
    <String, dynamic>{
      'color': instance.color,
      'count': instance.count,
      'percentage': instance.percentage,
      'symbols': instance.symbols,
    };

_$TypeDistributionImpl _$$TypeDistributionImplFromJson(
        Map<String, dynamic> json) =>
    _$TypeDistributionImpl(
      typeName: json['type_name'] as String,
      count: (json['count'] as num).toInt(),
      percentage: (json['percentage'] as num).toDouble(),
    );

Map<String, dynamic> _$$TypeDistributionImplToJson(
        _$TypeDistributionImpl instance) =>
    <String, dynamic>{
      'type_name': instance.typeName,
      'count': instance.count,
      'percentage': instance.percentage,
    };

_$DeckAnalysisImpl _$$DeckAnalysisImplFromJson(Map<String, dynamic> json) =>
    _$DeckAnalysisImpl(
      deckId: json['deck_id'] as String,
      deckName: json['deck_name'] as String,
      totalCards: (json['total_cards'] as num).toInt(),
      uniqueCards: (json['unique_cards'] as num).toInt(),
      manaCurve: (json['mana_curve'] as List<dynamic>)
          .map((e) => ManaCurvePoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      averageCmc: (json['average_cmc'] as num).toDouble(),
      colorDistribution: (json['color_distribution'] as List<dynamic>)
          .map((e) => ColorDistribution.fromJson(e as Map<String, dynamic>))
          .toList(),
      colorIdentity: (json['color_identity'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      typeDistribution: (json['type_distribution'] as List<dynamic>)
          .map((e) => TypeDistribution.fromJson(e as Map<String, dynamic>))
          .toList(),
      landCount: (json['land_count'] as num).toInt(),
      creatureCount: (json['creature_count'] as num).toInt(),
      spellCount: (json['spell_count'] as num).toInt(),
      commander: json['commander'] as String?,
      estimatedPriceUsd: (json['estimated_price_usd'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$DeckAnalysisImplToJson(_$DeckAnalysisImpl instance) =>
    <String, dynamic>{
      'deck_id': instance.deckId,
      'deck_name': instance.deckName,
      'total_cards': instance.totalCards,
      'unique_cards': instance.uniqueCards,
      'mana_curve': instance.manaCurve,
      'average_cmc': instance.averageCmc,
      'color_distribution': instance.colorDistribution,
      'color_identity': instance.colorIdentity,
      'type_distribution': instance.typeDistribution,
      'land_count': instance.landCount,
      'creature_count': instance.creatureCount,
      'spell_count': instance.spellCount,
      'commander': instance.commander,
      'estimated_price_usd': instance.estimatedPriceUsd,
    };

import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_analysis.freezed.dart';
part 'deck_analysis.g.dart';

@freezed
class ManaCurvePoint with _$ManaCurvePoint {
  const factory ManaCurvePoint({
    required int cmc,
    required int count,
    required List<String> cards,
  }) = _ManaCurvePoint;

  factory ManaCurvePoint.fromJson(Map<String, dynamic> json) =>
      _$ManaCurvePointFromJson(json);
}

@freezed
class ColorDistribution with _$ColorDistribution {
  const factory ColorDistribution({
    required String color,
    required int count,
    required double percentage,
    required String symbols,
  }) = _ColorDistribution;

  factory ColorDistribution.fromJson(Map<String, dynamic> json) =>
      _$ColorDistributionFromJson(json);
}

@freezed
class TypeDistribution with _$TypeDistribution {
  const factory TypeDistribution({
    @JsonKey(name: 'type_name') required String typeName,
    required int count,
    required double percentage,
  }) = _TypeDistribution;

  factory TypeDistribution.fromJson(Map<String, dynamic> json) =>
      _$TypeDistributionFromJson(json);
}

@freezed
class DeckAnalysis with _$DeckAnalysis {
  const factory DeckAnalysis({
    @JsonKey(name: 'deck_id') required String deckId,
    @JsonKey(name: 'deck_name') required String deckName,
    @JsonKey(name: 'total_cards') required int totalCards,
    @JsonKey(name: 'unique_cards') required int uniqueCards,
    @JsonKey(name: 'mana_curve') required List<ManaCurvePoint> manaCurve,
    @JsonKey(name: 'average_cmc') required double averageCmc,
    @JsonKey(name: 'color_distribution')
    required List<ColorDistribution> colorDistribution,
    @JsonKey(name: 'color_identity') required List<String> colorIdentity,
    @JsonKey(name: 'type_distribution')
    required List<TypeDistribution> typeDistribution,
    @JsonKey(name: 'land_count') required int landCount,
    @JsonKey(name: 'creature_count') required int creatureCount,
    @JsonKey(name: 'spell_count') required int spellCount,
    String? commander,
    @JsonKey(name: 'estimated_price_usd') double? estimatedPriceUsd,
  }) = _DeckAnalysis;

  factory DeckAnalysis.fromJson(Map<String, dynamic> json) =>
      _$DeckAnalysisFromJson(json);
}

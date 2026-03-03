import 'package:freezed_annotation/freezed_annotation.dart';

part 'search.freezed.dart';
part 'search.g.dart';

@freezed
class SemanticSearchResult with _$SemanticSearchResult {
  const factory SemanticSearchResult({
    required String id,
    @JsonKey(name: 'canonical_name') required String canonicalName,
    @JsonKey(name: 'set_code') String? setCode,
    @JsonKey(name: 'collector_number') String? collectorNumber,
    String? rarity,
    @JsonKey(name: 'type_line') String? typeLine,
    @JsonKey(name: 'mana_cost') String? manaCost,
    @JsonKey(name: 'image_uri') String? imageUri,
    required double similarity,
  }) = _SemanticSearchResult;

  factory SemanticSearchResult.fromJson(Map<String, dynamic> json) =>
      _$SemanticSearchResultFromJson(json);
}

@freezed
class SemanticSearchResponse with _$SemanticSearchResponse {
  const factory SemanticSearchResponse({
    required String query,
    required List<SemanticSearchResult> results,
    required int total,
  }) = _SemanticSearchResponse;

  factory SemanticSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$SemanticSearchResponseFromJson(json);
}

@freezed
class CardSearchResult with _$CardSearchResult {
  const factory CardSearchResult({
    required String name,
    @JsonKey(name: 'print_count') required int printCount,
    @JsonKey(name: 'representative_id') required String representativeId,
    @JsonKey(name: 'representative_set') String? representativeSet,
    @JsonKey(name: 'image_uri') String? imageUri,
  }) = _CardSearchResult;

  factory CardSearchResult.fromJson(Map<String, dynamic> json) =>
      _$CardSearchResultFromJson(json);
}

@freezed
class CardVersion with _$CardVersion {
  const factory CardVersion({
    required String id,
    @JsonKey(name: 'set_code') required String setCode,
    @JsonKey(name: 'set_name') String? setName,
    @JsonKey(name: 'collector_number') required String collectorNumber,
    String? rarity,
    @JsonKey(name: 'released_at') String? releasedAt,
    @JsonKey(name: 'image_uri') String? imageUri,
  }) = _CardVersion;

  factory CardVersion.fromJson(Map<String, dynamic> json) =>
      _$CardVersionFromJson(json);
}

@freezed
class CollectionPrinting with _$CollectionPrinting {
  const factory CollectionPrinting({
    required String id,
    @JsonKey(name: 'set_code') required String setCode,
    @JsonKey(name: 'set_name') String? setName,
    @JsonKey(name: 'collector_number') required String collectorNumber,
    String? rarity,
    required int quantity,
    @JsonKey(name: 'is_foil') required bool isFoil,
    String? condition,
    @JsonKey(name: 'location_id') String? locationId,
    @JsonKey(name: 'location_name') String? locationName,
    @JsonKey(name: 'deck_id') String? deckId,
    @JsonKey(name: 'deck_name') String? deckName,
    @JsonKey(name: 'image_uri') String? imageUri,
  }) = _CollectionPrinting;

  factory CollectionPrinting.fromJson(Map<String, dynamic> json) =>
      _$CollectionPrintingFromJson(json);
}

@freezed
class CollectionSearchResult with _$CollectionSearchResult {
  const factory CollectionSearchResult({
    @JsonKey(name: 'canonical_name') required String canonicalName,
    required double similarity,
    @JsonKey(name: 'total_quantity') required int totalQuantity,
    @JsonKey(name: 'total_printings') required int totalPrintings,
    @JsonKey(name: 'type_line') String? typeLine,
    @JsonKey(name: 'mana_cost') String? manaCost,
    @Default([]) List<CollectionPrinting> printings,
  }) = _CollectionSearchResult;

  factory CollectionSearchResult.fromJson(Map<String, dynamic> json) =>
      _$CollectionSearchResultFromJson(json);
}

@freezed
class CollectionSearchResponse with _$CollectionSearchResponse {
  const factory CollectionSearchResponse({
    required String query,
    required int total,
    @Default([]) List<CollectionSearchResult> results,
  }) = _CollectionSearchResponse;

  factory CollectionSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$CollectionSearchResponseFromJson(json);
}

// ========== Hybrid Search Models ==========

@freezed
class HybridSearchResult with _$HybridSearchResult {
  const factory HybridSearchResult({
    required String id,
    @JsonKey(name: 'canonical_name') required String canonicalName,
    @JsonKey(name: 'set_code') String? setCode,
    @JsonKey(name: 'collector_number') String? collectorNumber,
    String? rarity,
    @JsonKey(name: 'type_line') String? typeLine,
    @JsonKey(name: 'mana_cost') String? manaCost,
    @JsonKey(name: 'image_uri') String? imageUri,
    @JsonKey(name: 'hybrid_score') required double hybridScore,
    @JsonKey(name: 'fulltext_score') double? fulltextScore,
    @JsonKey(name: 'semantic_score') double? semanticScore,
    required String source, // "hybrid"|"fulltext"|"semantic"
  }) = _HybridSearchResult;

  factory HybridSearchResult.fromJson(Map<String, dynamic> json) =>
      _$HybridSearchResultFromJson(json);
}

@freezed
class HybridSearchMetadata with _$HybridSearchMetadata {
  const factory HybridSearchMetadata({
    @JsonKey(name: 'search_type') required String searchType,
    @JsonKey(name: 'fulltext_count') required int fulltextCount,
    @JsonKey(name: 'semantic_count') required int semanticCount,
    @JsonKey(name: 'fulltext_weight') required double fulltextWeight,
    @JsonKey(name: 'semantic_weight') required double semanticWeight,
  }) = _HybridSearchMetadata;

  factory HybridSearchMetadata.fromJson(Map<String, dynamic> json) =>
      _$HybridSearchMetadataFromJson(json);
}

@freezed
class HybridSearchResponse with _$HybridSearchResponse {
  const factory HybridSearchResponse({
    required String query,
    required List<HybridSearchResult> results,
    required int total,
    required HybridSearchMetadata metadata,
  }) = _HybridSearchResponse;

  factory HybridSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$HybridSearchResponseFromJson(json);
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'search.freezed.dart';
part 'search.g.dart';

@freezed
class SemanticSearchResult with _$SemanticSearchResult {
  const factory SemanticSearchResult({
    required String id,
    required String canonicalName,
    String? setCode,
    String? collectorNumber,
    String? rarity,
    String? typeLine,
    String? manaCost,
    String? imageUri,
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
    required int printCount,
    required String representativeId,
    String? representativeSet,
    String? imageUri,
  }) = _CardSearchResult;

  factory CardSearchResult.fromJson(Map<String, dynamic> json) =>
      _$CardSearchResultFromJson(json);
}

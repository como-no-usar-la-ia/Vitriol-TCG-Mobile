// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SemanticSearchResultImpl _$$SemanticSearchResultImplFromJson(
        Map<String, dynamic> json) =>
    _$SemanticSearchResultImpl(
      id: json['id'] as String,
      canonicalName: json['canonicalName'] as String,
      setCode: json['setCode'] as String?,
      collectorNumber: json['collectorNumber'] as String?,
      rarity: json['rarity'] as String?,
      typeLine: json['typeLine'] as String?,
      manaCost: json['manaCost'] as String?,
      imageUri: json['imageUri'] as String?,
      similarity: (json['similarity'] as num).toDouble(),
    );

Map<String, dynamic> _$$SemanticSearchResultImplToJson(
        _$SemanticSearchResultImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'canonicalName': instance.canonicalName,
      'setCode': instance.setCode,
      'collectorNumber': instance.collectorNumber,
      'rarity': instance.rarity,
      'typeLine': instance.typeLine,
      'manaCost': instance.manaCost,
      'imageUri': instance.imageUri,
      'similarity': instance.similarity,
    };

_$SemanticSearchResponseImpl _$$SemanticSearchResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SemanticSearchResponseImpl(
      query: json['query'] as String,
      results: (json['results'] as List<dynamic>)
          .map((e) => SemanticSearchResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
    );

Map<String, dynamic> _$$SemanticSearchResponseImplToJson(
        _$SemanticSearchResponseImpl instance) =>
    <String, dynamic>{
      'query': instance.query,
      'results': instance.results,
      'total': instance.total,
    };

_$CardSearchResultImpl _$$CardSearchResultImplFromJson(
        Map<String, dynamic> json) =>
    _$CardSearchResultImpl(
      name: json['name'] as String,
      printCount: (json['printCount'] as num).toInt(),
      representativeId: json['representativeId'] as String,
      representativeSet: json['representativeSet'] as String?,
      imageUri: json['imageUri'] as String?,
    );

Map<String, dynamic> _$$CardSearchResultImplToJson(
        _$CardSearchResultImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'printCount': instance.printCount,
      'representativeId': instance.representativeId,
      'representativeSet': instance.representativeSet,
      'imageUri': instance.imageUri,
    };

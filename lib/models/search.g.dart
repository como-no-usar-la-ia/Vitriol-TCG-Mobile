// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SemanticSearchResultImpl _$$SemanticSearchResultImplFromJson(
        Map<String, dynamic> json) =>
    _$SemanticSearchResultImpl(
      id: json['id'] as String,
      canonicalName: json['canonical_name'] as String,
      setCode: json['set_code'] as String?,
      collectorNumber: json['collector_number'] as String?,
      rarity: json['rarity'] as String?,
      typeLine: json['type_line'] as String?,
      manaCost: json['mana_cost'] as String?,
      imageUri: json['image_uri'] as String?,
      similarity: (json['similarity'] as num).toDouble(),
    );

Map<String, dynamic> _$$SemanticSearchResultImplToJson(
        _$SemanticSearchResultImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'canonical_name': instance.canonicalName,
      'set_code': instance.setCode,
      'collector_number': instance.collectorNumber,
      'rarity': instance.rarity,
      'type_line': instance.typeLine,
      'mana_cost': instance.manaCost,
      'image_uri': instance.imageUri,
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
      printCount: (json['print_count'] as num).toInt(),
      representativeId: json['representative_id'] as String,
      representativeSet: json['representative_set'] as String?,
      imageUri: json['image_uri'] as String?,
    );

Map<String, dynamic> _$$CardSearchResultImplToJson(
        _$CardSearchResultImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'print_count': instance.printCount,
      'representative_id': instance.representativeId,
      'representative_set': instance.representativeSet,
      'image_uri': instance.imageUri,
    };

_$CardVersionImpl _$$CardVersionImplFromJson(Map<String, dynamic> json) =>
    _$CardVersionImpl(
      id: json['id'] as String,
      setCode: json['set_code'] as String,
      setName: json['set_name'] as String?,
      collectorNumber: json['collector_number'] as String,
      rarity: json['rarity'] as String?,
      releasedAt: json['released_at'] as String?,
      imageUri: json['image_uri'] as String?,
    );

Map<String, dynamic> _$$CardVersionImplToJson(_$CardVersionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'set_code': instance.setCode,
      'set_name': instance.setName,
      'collector_number': instance.collectorNumber,
      'rarity': instance.rarity,
      'released_at': instance.releasedAt,
      'image_uri': instance.imageUri,
    };

_$CollectionPrintingImpl _$$CollectionPrintingImplFromJson(
        Map<String, dynamic> json) =>
    _$CollectionPrintingImpl(
      id: json['id'] as String,
      setCode: json['set_code'] as String,
      setName: json['set_name'] as String?,
      collectorNumber: json['collector_number'] as String,
      rarity: json['rarity'] as String?,
      quantity: (json['quantity'] as num).toInt(),
      isFoil: json['is_foil'] as bool,
      condition: json['condition'] as String?,
      locationId: json['location_id'] as String?,
      locationName: json['location_name'] as String?,
      deckId: json['deck_id'] as String?,
      deckName: json['deck_name'] as String?,
      imageUri: json['image_uri'] as String?,
    );

Map<String, dynamic> _$$CollectionPrintingImplToJson(
        _$CollectionPrintingImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'set_code': instance.setCode,
      'set_name': instance.setName,
      'collector_number': instance.collectorNumber,
      'rarity': instance.rarity,
      'quantity': instance.quantity,
      'is_foil': instance.isFoil,
      'condition': instance.condition,
      'location_id': instance.locationId,
      'location_name': instance.locationName,
      'deck_id': instance.deckId,
      'deck_name': instance.deckName,
      'image_uri': instance.imageUri,
    };

_$CollectionSearchResultImpl _$$CollectionSearchResultImplFromJson(
        Map<String, dynamic> json) =>
    _$CollectionSearchResultImpl(
      canonicalName: json['canonical_name'] as String,
      similarity: (json['similarity'] as num).toDouble(),
      totalQuantity: (json['total_quantity'] as num).toInt(),
      totalPrintings: (json['total_printings'] as num).toInt(),
      typeLine: json['type_line'] as String?,
      manaCost: json['mana_cost'] as String?,
      printings: (json['printings'] as List<dynamic>?)
              ?.map(
                  (e) => CollectionPrinting.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$CollectionSearchResultImplToJson(
        _$CollectionSearchResultImpl instance) =>
    <String, dynamic>{
      'canonical_name': instance.canonicalName,
      'similarity': instance.similarity,
      'total_quantity': instance.totalQuantity,
      'total_printings': instance.totalPrintings,
      'type_line': instance.typeLine,
      'mana_cost': instance.manaCost,
      'printings': instance.printings,
    };

_$CollectionSearchResponseImpl _$$CollectionSearchResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$CollectionSearchResponseImpl(
      query: json['query'] as String,
      total: (json['total'] as num).toInt(),
      results: (json['results'] as List<dynamic>?)
              ?.map((e) =>
                  CollectionSearchResult.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$CollectionSearchResponseImplToJson(
        _$CollectionSearchResponseImpl instance) =>
    <String, dynamic>{
      'query': instance.query,
      'total': instance.total,
      'results': instance.results,
    };

_$HybridSearchResultImpl _$$HybridSearchResultImplFromJson(
        Map<String, dynamic> json) =>
    _$HybridSearchResultImpl(
      id: json['id'] as String,
      canonicalName: json['canonical_name'] as String,
      setCode: json['set_code'] as String?,
      collectorNumber: json['collector_number'] as String?,
      rarity: json['rarity'] as String?,
      typeLine: json['type_line'] as String?,
      manaCost: json['mana_cost'] as String?,
      imageUri: json['image_uri'] as String?,
      hybridScore: (json['hybrid_score'] as num).toDouble(),
      fulltextScore: (json['fulltext_score'] as num?)?.toDouble(),
      semanticScore: (json['semantic_score'] as num?)?.toDouble(),
      source: json['source'] as String,
    );

Map<String, dynamic> _$$HybridSearchResultImplToJson(
        _$HybridSearchResultImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'canonical_name': instance.canonicalName,
      'set_code': instance.setCode,
      'collector_number': instance.collectorNumber,
      'rarity': instance.rarity,
      'type_line': instance.typeLine,
      'mana_cost': instance.manaCost,
      'image_uri': instance.imageUri,
      'hybrid_score': instance.hybridScore,
      'fulltext_score': instance.fulltextScore,
      'semantic_score': instance.semanticScore,
      'source': instance.source,
    };

_$HybridSearchMetadataImpl _$$HybridSearchMetadataImplFromJson(
        Map<String, dynamic> json) =>
    _$HybridSearchMetadataImpl(
      searchType: json['search_type'] as String,
      fulltextCount: (json['fulltext_count'] as num).toInt(),
      semanticCount: (json['semantic_count'] as num).toInt(),
      fulltextWeight: (json['fulltext_weight'] as num).toDouble(),
      semanticWeight: (json['semantic_weight'] as num).toDouble(),
    );

Map<String, dynamic> _$$HybridSearchMetadataImplToJson(
        _$HybridSearchMetadataImpl instance) =>
    <String, dynamic>{
      'search_type': instance.searchType,
      'fulltext_count': instance.fulltextCount,
      'semantic_count': instance.semanticCount,
      'fulltext_weight': instance.fulltextWeight,
      'semantic_weight': instance.semanticWeight,
    };

_$HybridSearchResponseImpl _$$HybridSearchResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$HybridSearchResponseImpl(
      query: json['query'] as String,
      results: (json['results'] as List<dynamic>)
          .map((e) => HybridSearchResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      metadata: HybridSearchMetadata.fromJson(
          json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$HybridSearchResponseImplToJson(
        _$HybridSearchResponseImpl instance) =>
    <String, dynamic>{
      'query': instance.query,
      'results': instance.results,
      'total': instance.total,
      'metadata': instance.metadata,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LibraryItemImpl _$$LibraryItemImplFromJson(Map<String, dynamic> json) =>
    _$LibraryItemImpl(
      id: json['id'] as String,
      catalogCardId: json['catalog_card_id'] as String,
      cardName: json['card_name'] as String,
      imageUri: json['image_uri'] as String?,
      quantity: (json['quantity'] as num).toInt(),
      condition: json['condition'] as String?,
      language: json['language'] as String?,
      isFoil: json['is_foil'] as bool,
      isSideboard: json['is_sideboard'] as bool? ?? false,
      locationId: json['location_id'] as String?,
      locationName: json['location_name'] as String?,
      deckId: json['deck_id'] as String?,
      deckName: json['deck_name'] as String?,
      deckLocationName: json['deck_location_name'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$$LibraryItemImplToJson(_$LibraryItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'catalog_card_id': instance.catalogCardId,
      'card_name': instance.cardName,
      'image_uri': instance.imageUri,
      'quantity': instance.quantity,
      'condition': instance.condition,
      'language': instance.language,
      'is_foil': instance.isFoil,
      'is_sideboard': instance.isSideboard,
      'location_id': instance.locationId,
      'location_name': instance.locationName,
      'deck_id': instance.deckId,
      'deck_name': instance.deckName,
      'deck_location_name': instance.deckLocationName,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

_$LibraryItemListResponseImpl _$$LibraryItemListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$LibraryItemListResponseImpl(
      items: (json['items'] as List<dynamic>)
          .map((e) => LibraryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
    );

Map<String, dynamic> _$$LibraryItemListResponseImplToJson(
        _$LibraryItemListResponseImpl instance) =>
    <String, dynamic>{
      'items': instance.items,
      'total': instance.total,
      'page': instance.page,
      'limit': instance.limit,
    };

_$AddLibraryItemRequestImpl _$$AddLibraryItemRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$AddLibraryItemRequestImpl(
      catalogCardId: json['catalog_card_id'] as String,
      quantity: (json['quantity'] as num).toInt(),
      condition: json['condition'] as String?,
      language: json['language'] as String?,
      isFoil: json['is_foil'] as bool? ?? false,
      isSideboard: json['is_sideboard'] as bool? ?? false,
      locationId: json['location_id'] as String?,
      deckId: json['deck_id'] as String?,
    );

Map<String, dynamic> _$$AddLibraryItemRequestImplToJson(
        _$AddLibraryItemRequestImpl instance) =>
    <String, dynamic>{
      'catalog_card_id': instance.catalogCardId,
      'quantity': instance.quantity,
      if (instance.condition case final value?) 'condition': value,
      if (instance.language case final value?) 'language': value,
      'is_foil': instance.isFoil,
      'is_sideboard': instance.isSideboard,
      'location_id': instance.locationId,
      'deck_id': instance.deckId,
    };

_$UpdateLibraryItemRequestImpl _$$UpdateLibraryItemRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateLibraryItemRequestImpl(
      quantity: (json['quantity'] as num?)?.toInt(),
      condition: json['condition'] as String?,
      language: json['language'] as String?,
      isFoil: json['is_foil'] as bool?,
      isSideboard: json['is_sideboard'] as bool?,
      locationId: json['location_id'] as String?,
      deckId: json['deck_id'] as String?,
      catalogCardId: json['catalog_card_id'] as String?,
    );

Map<String, dynamic> _$$UpdateLibraryItemRequestImplToJson(
        _$UpdateLibraryItemRequestImpl instance) =>
    <String, dynamic>{
      'quantity': instance.quantity,
      'condition': instance.condition,
      'language': instance.language,
      'is_foil': instance.isFoil,
      'is_sideboard': instance.isSideboard,
      'location_id': instance.locationId,
      'deck_id': instance.deckId,
      'catalog_card_id': instance.catalogCardId,
    };

_$LocationImpl _$$LocationImplFromJson(Map<String, dynamic> json) =>
    _$LocationImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      locationType: $enumDecode(_$LocationTypeEnumMap, json['location_type']),
      description: json['description'] as String?,
      itemCount: (json['item_count'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$$LocationImplToJson(_$LocationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'location_type': _$LocationTypeEnumMap[instance.locationType]!,
      'description': instance.description,
      'item_count': instance.itemCount,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

const _$LocationTypeEnumMap = {
  LocationType.binder: 'binder',
  LocationType.box: 'box',
  LocationType.sleeve: 'sleeve',
  LocationType.deck: 'deck',
  LocationType.other: 'other',
};

_$LibraryStatsImpl _$$LibraryStatsImplFromJson(Map<String, dynamic> json) =>
    _$LibraryStatsImpl(
      totalItems: (json['total_items'] as num).toInt(),
      totalCards: (json['total_cards'] as num).toInt(),
      foilItems: (json['foil_items'] as num).toInt(),
    );

Map<String, dynamic> _$$LibraryStatsImplToJson(_$LibraryStatsImpl instance) =>
    <String, dynamic>{
      'total_items': instance.totalItems,
      'total_cards': instance.totalCards,
      'foil_items': instance.foilItems,
    };

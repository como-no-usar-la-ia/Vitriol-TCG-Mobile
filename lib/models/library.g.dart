// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LibraryItemImpl _$$LibraryItemImplFromJson(Map<String, dynamic> json) =>
    _$LibraryItemImpl(
      id: json['id'] as String,
      catalogCardId: json['catalogCardId'] as String,
      cardName: json['cardName'] as String,
      imageUri: json['imageUri'] as String?,
      quantity: (json['quantity'] as num).toInt(),
      condition: json['condition'] as String?,
      language: json['language'] as String?,
      isFoil: json['isFoil'] as bool,
      locationId: json['locationId'] as String?,
      locationName: json['locationName'] as String?,
      deckId: json['deckId'] as String?,
      deckName: json['deckName'] as String?,
      deckLocationName: json['deckLocationName'] as String?,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );

Map<String, dynamic> _$$LibraryItemImplToJson(_$LibraryItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'catalogCardId': instance.catalogCardId,
      'cardName': instance.cardName,
      'imageUri': instance.imageUri,
      'quantity': instance.quantity,
      'condition': instance.condition,
      'language': instance.language,
      'isFoil': instance.isFoil,
      'locationId': instance.locationId,
      'locationName': instance.locationName,
      'deckId': instance.deckId,
      'deckName': instance.deckName,
      'deckLocationName': instance.deckLocationName,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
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
      catalogCardId: json['catalogCardId'] as String,
      quantity: (json['quantity'] as num).toInt(),
      condition: json['condition'] as String?,
      language: json['language'] as String?,
      isFoil: json['isFoil'] as bool? ?? false,
      locationId: json['locationId'] as String?,
      deckId: json['deckId'] as String?,
    );

Map<String, dynamic> _$$AddLibraryItemRequestImplToJson(
        _$AddLibraryItemRequestImpl instance) =>
    <String, dynamic>{
      'catalogCardId': instance.catalogCardId,
      'quantity': instance.quantity,
      'condition': instance.condition,
      'language': instance.language,
      'isFoil': instance.isFoil,
      'locationId': instance.locationId,
      'deckId': instance.deckId,
    };

_$UpdateLibraryItemRequestImpl _$$UpdateLibraryItemRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateLibraryItemRequestImpl(
      quantity: (json['quantity'] as num?)?.toInt(),
      condition: json['condition'] as String?,
      language: json['language'] as String?,
      isFoil: json['isFoil'] as bool?,
      locationId: json['locationId'] as String?,
      deckId: json['deckId'] as String?,
    );

Map<String, dynamic> _$$UpdateLibraryItemRequestImplToJson(
        _$UpdateLibraryItemRequestImpl instance) =>
    <String, dynamic>{
      'quantity': instance.quantity,
      'condition': instance.condition,
      'language': instance.language,
      'isFoil': instance.isFoil,
      'locationId': instance.locationId,
      'deckId': instance.deckId,
    };

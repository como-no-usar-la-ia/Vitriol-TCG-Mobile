// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeckCardImpl _$$DeckCardImplFromJson(Map<String, dynamic> json) =>
    _$DeckCardImpl(
      id: json['id'] as String,
      deckId: json['deck_id'] as String,
      catalogItemId: json['catalog_item_id'] as String,
      preferredPrintId: json['preferred_print_id'] as String?,
      quantity: (json['quantity'] as num).toInt(),
      isSideboard: json['is_sideboard'] as bool,
      cardName: json['card_name'] as String,
      ownedCount: (json['owned_count'] as num).toInt(),
      proxyCount: (json['proxy_count'] as num).toInt(),
      typeLine: json['type_line'] as String?,
      manaCost: json['mana_cost'] as String?,
      cmc: (json['cmc'] as num?)?.toDouble(),
      imageUri: json['image_uri'] as String?,
      proxyImageUri: json['proxy_image_uri'] as String?,
    );

Map<String, dynamic> _$$DeckCardImplToJson(_$DeckCardImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deck_id': instance.deckId,
      'catalog_item_id': instance.catalogItemId,
      'preferred_print_id': instance.preferredPrintId,
      'quantity': instance.quantity,
      'is_sideboard': instance.isSideboard,
      'card_name': instance.cardName,
      'owned_count': instance.ownedCount,
      'proxy_count': instance.proxyCount,
      'type_line': instance.typeLine,
      'mana_cost': instance.manaCost,
      'cmc': instance.cmc,
      'image_uri': instance.imageUri,
      'proxy_image_uri': instance.proxyImageUri,
    };

_$DeckCardCreateRequestImpl _$$DeckCardCreateRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$DeckCardCreateRequestImpl(
      catalogItemId: json['catalog_item_id'] as String,
      quantity: (json['quantity'] as num).toInt(),
      isSideboard: json['is_sideboard'] as bool? ?? false,
      preferredPrintId: json['preferred_print_id'] as String?,
    );

Map<String, dynamic> _$$DeckCardCreateRequestImplToJson(
        _$DeckCardCreateRequestImpl instance) =>
    <String, dynamic>{
      'catalog_item_id': instance.catalogItemId,
      'quantity': instance.quantity,
      'is_sideboard': instance.isSideboard,
      'preferred_print_id': instance.preferredPrintId,
    };

_$DeckCardUpdateRequestImpl _$$DeckCardUpdateRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$DeckCardUpdateRequestImpl(
      quantity: (json['quantity'] as num?)?.toInt(),
      preferredPrintId: json['preferred_print_id'] as String?,
      clearPreferredPrint: json['clear_preferred_print'] as bool? ?? false,
    );

Map<String, dynamic> _$$DeckCardUpdateRequestImplToJson(
        _$DeckCardUpdateRequestImpl instance) =>
    <String, dynamic>{
      if (instance.quantity case final value?) 'quantity': value,
      if (instance.preferredPrintId case final value?)
        'preferred_print_id': value,
      'clear_preferred_print': instance.clearPreferredPrint,
    };

_$DeckCardListResponseImpl _$$DeckCardListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$DeckCardListResponseImpl(
      items: (json['items'] as List<dynamic>)
          .map((e) => DeckCard.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num?)?.toInt() ?? 1,
      limit: (json['limit'] as num?)?.toInt() ?? 100,
      totalQuantity: (json['total_quantity'] as num?)?.toInt() ?? 0,
      totalOwned: (json['total_owned'] as num?)?.toInt() ?? 0,
      totalProxies: (json['total_proxies'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$DeckCardListResponseImplToJson(
        _$DeckCardListResponseImpl instance) =>
    <String, dynamic>{
      'items': instance.items,
      'total': instance.total,
      'page': instance.page,
      'limit': instance.limit,
      'total_quantity': instance.totalQuantity,
      'total_owned': instance.totalOwned,
      'total_proxies': instance.totalProxies,
    };

import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_card.freezed.dart';
part 'deck_card.g.dart';

/// Carta en la lista abstracta del mazo (independiente del inventario físico).
@freezed
class DeckCard with _$DeckCard {
  const factory DeckCard({
    required String id,
    @JsonKey(name: 'deck_id') required String deckId,
    @JsonKey(name: 'catalog_item_id') required String catalogItemId,
    @JsonKey(name: 'preferred_print_id') String? preferredPrintId,
    required int quantity,
    @JsonKey(name: 'is_sideboard') required bool isSideboard,
    @JsonKey(name: 'card_name') required String cardName,
    @JsonKey(name: 'owned_count') required int ownedCount,
    @JsonKey(name: 'proxy_count') required int proxyCount,
    @JsonKey(name: 'type_line') String? typeLine,
    @JsonKey(name: 'mana_cost') String? manaCost,
    double? cmc,
    @JsonKey(name: 'image_uri') String? imageUri,
    @JsonKey(name: 'proxy_image_uri') String? proxyImageUri,
  }) = _DeckCard;

  factory DeckCard.fromJson(Map<String, dynamic> json) =>
      _$DeckCardFromJson(json);
}

/// Request para agregar una carta al mazo.
@freezed
class DeckCardCreateRequest with _$DeckCardCreateRequest {
  const factory DeckCardCreateRequest({
    @JsonKey(name: 'catalog_item_id') required String catalogItemId,
    required int quantity,
    @JsonKey(name: 'is_sideboard') @Default(false) bool isSideboard,
    @JsonKey(name: 'preferred_print_id') String? preferredPrintId,
  }) = _DeckCardCreateRequest;

  factory DeckCardCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$DeckCardCreateRequestFromJson(json);
}

/// Request para actualizar una carta del mazo.
@freezed
class DeckCardUpdateRequest with _$DeckCardUpdateRequest {
  const factory DeckCardUpdateRequest({
    @JsonKey(includeIfNull: false) int? quantity,
    @JsonKey(name: 'preferred_print_id', includeIfNull: false)
    String? preferredPrintId,
    @JsonKey(name: 'clear_preferred_print') @Default(false)
    bool clearPreferredPrint,
  }) = _DeckCardUpdateRequest;

  factory DeckCardUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$DeckCardUpdateRequestFromJson(json);
}

/// Respuesta paginada de cartas del mazo.
@freezed
class DeckCardListResponse with _$DeckCardListResponse {
  const factory DeckCardListResponse({
    required List<DeckCard> items,
    required int total,
    // La API no retorna page/limit, se usan defaults para compatibilidad
    @Default(1) int page,
    @Default(100) int limit,
    @JsonKey(name: 'total_quantity') @Default(0) int totalQuantity,
    @JsonKey(name: 'total_owned') @Default(0) int totalOwned,
    @JsonKey(name: 'total_proxies') @Default(0) int totalProxies,
  }) = _DeckCardListResponse;

  factory DeckCardListResponse.fromJson(Map<String, dynamic> json) =>
      _$DeckCardListResponseFromJson(json);
}

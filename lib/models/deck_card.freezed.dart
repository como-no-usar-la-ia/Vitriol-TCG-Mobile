// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeckCard _$DeckCardFromJson(Map<String, dynamic> json) {
  return _DeckCard.fromJson(json);
}

/// @nodoc
mixin _$DeckCard {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_id')
  String get deckId => throw _privateConstructorUsedError;
  @JsonKey(name: 'catalog_item_id')
  String get catalogItemId => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_print_id')
  String? get preferredPrintId => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_sideboard')
  bool get isSideboard => throw _privateConstructorUsedError;
  @JsonKey(name: 'card_name')
  String get cardName => throw _privateConstructorUsedError;
  @JsonKey(name: 'owned_count')
  int get ownedCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'proxy_count')
  int get proxyCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_line')
  String? get typeLine => throw _privateConstructorUsedError;
  @JsonKey(name: 'mana_cost')
  String? get manaCost => throw _privateConstructorUsedError;
  double? get cmc => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_uri')
  String? get imageUri => throw _privateConstructorUsedError;
  @JsonKey(name: 'proxy_image_uri')
  String? get proxyImageUri => throw _privateConstructorUsedError;

  /// Serializes this DeckCard to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeckCard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckCardCopyWith<DeckCard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckCardCopyWith<$Res> {
  factory $DeckCardCopyWith(DeckCard value, $Res Function(DeckCard) then) =
      _$DeckCardCopyWithImpl<$Res, DeckCard>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'deck_id') String deckId,
      @JsonKey(name: 'catalog_item_id') String catalogItemId,
      @JsonKey(name: 'preferred_print_id') String? preferredPrintId,
      int quantity,
      @JsonKey(name: 'is_sideboard') bool isSideboard,
      @JsonKey(name: 'card_name') String cardName,
      @JsonKey(name: 'owned_count') int ownedCount,
      @JsonKey(name: 'proxy_count') int proxyCount,
      @JsonKey(name: 'type_line') String? typeLine,
      @JsonKey(name: 'mana_cost') String? manaCost,
      double? cmc,
      @JsonKey(name: 'image_uri') String? imageUri,
      @JsonKey(name: 'proxy_image_uri') String? proxyImageUri});
}

/// @nodoc
class _$DeckCardCopyWithImpl<$Res, $Val extends DeckCard>
    implements $DeckCardCopyWith<$Res> {
  _$DeckCardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeckCard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deckId = null,
    Object? catalogItemId = null,
    Object? preferredPrintId = freezed,
    Object? quantity = null,
    Object? isSideboard = null,
    Object? cardName = null,
    Object? ownedCount = null,
    Object? proxyCount = null,
    Object? typeLine = freezed,
    Object? manaCost = freezed,
    Object? cmc = freezed,
    Object? imageUri = freezed,
    Object? proxyImageUri = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      catalogItemId: null == catalogItemId
          ? _value.catalogItemId
          : catalogItemId // ignore: cast_nullable_to_non_nullable
              as String,
      preferredPrintId: freezed == preferredPrintId
          ? _value.preferredPrintId
          : preferredPrintId // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      isSideboard: null == isSideboard
          ? _value.isSideboard
          : isSideboard // ignore: cast_nullable_to_non_nullable
              as bool,
      cardName: null == cardName
          ? _value.cardName
          : cardName // ignore: cast_nullable_to_non_nullable
              as String,
      ownedCount: null == ownedCount
          ? _value.ownedCount
          : ownedCount // ignore: cast_nullable_to_non_nullable
              as int,
      proxyCount: null == proxyCount
          ? _value.proxyCount
          : proxyCount // ignore: cast_nullable_to_non_nullable
              as int,
      typeLine: freezed == typeLine
          ? _value.typeLine
          : typeLine // ignore: cast_nullable_to_non_nullable
              as String?,
      manaCost: freezed == manaCost
          ? _value.manaCost
          : manaCost // ignore: cast_nullable_to_non_nullable
              as String?,
      cmc: freezed == cmc
          ? _value.cmc
          : cmc // ignore: cast_nullable_to_non_nullable
              as double?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
      proxyImageUri: freezed == proxyImageUri
          ? _value.proxyImageUri
          : proxyImageUri // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckCardImplCopyWith<$Res>
    implements $DeckCardCopyWith<$Res> {
  factory _$$DeckCardImplCopyWith(
          _$DeckCardImpl value, $Res Function(_$DeckCardImpl) then) =
      __$$DeckCardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'deck_id') String deckId,
      @JsonKey(name: 'catalog_item_id') String catalogItemId,
      @JsonKey(name: 'preferred_print_id') String? preferredPrintId,
      int quantity,
      @JsonKey(name: 'is_sideboard') bool isSideboard,
      @JsonKey(name: 'card_name') String cardName,
      @JsonKey(name: 'owned_count') int ownedCount,
      @JsonKey(name: 'proxy_count') int proxyCount,
      @JsonKey(name: 'type_line') String? typeLine,
      @JsonKey(name: 'mana_cost') String? manaCost,
      double? cmc,
      @JsonKey(name: 'image_uri') String? imageUri,
      @JsonKey(name: 'proxy_image_uri') String? proxyImageUri});
}

/// @nodoc
class __$$DeckCardImplCopyWithImpl<$Res>
    extends _$DeckCardCopyWithImpl<$Res, _$DeckCardImpl>
    implements _$$DeckCardImplCopyWith<$Res> {
  __$$DeckCardImplCopyWithImpl(
      _$DeckCardImpl _value, $Res Function(_$DeckCardImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeckCard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deckId = null,
    Object? catalogItemId = null,
    Object? preferredPrintId = freezed,
    Object? quantity = null,
    Object? isSideboard = null,
    Object? cardName = null,
    Object? ownedCount = null,
    Object? proxyCount = null,
    Object? typeLine = freezed,
    Object? manaCost = freezed,
    Object? cmc = freezed,
    Object? imageUri = freezed,
    Object? proxyImageUri = freezed,
  }) {
    return _then(_$DeckCardImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      catalogItemId: null == catalogItemId
          ? _value.catalogItemId
          : catalogItemId // ignore: cast_nullable_to_non_nullable
              as String,
      preferredPrintId: freezed == preferredPrintId
          ? _value.preferredPrintId
          : preferredPrintId // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      isSideboard: null == isSideboard
          ? _value.isSideboard
          : isSideboard // ignore: cast_nullable_to_non_nullable
              as bool,
      cardName: null == cardName
          ? _value.cardName
          : cardName // ignore: cast_nullable_to_non_nullable
              as String,
      ownedCount: null == ownedCount
          ? _value.ownedCount
          : ownedCount // ignore: cast_nullable_to_non_nullable
              as int,
      proxyCount: null == proxyCount
          ? _value.proxyCount
          : proxyCount // ignore: cast_nullable_to_non_nullable
              as int,
      typeLine: freezed == typeLine
          ? _value.typeLine
          : typeLine // ignore: cast_nullable_to_non_nullable
              as String?,
      manaCost: freezed == manaCost
          ? _value.manaCost
          : manaCost // ignore: cast_nullable_to_non_nullable
              as String?,
      cmc: freezed == cmc
          ? _value.cmc
          : cmc // ignore: cast_nullable_to_non_nullable
              as double?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
      proxyImageUri: freezed == proxyImageUri
          ? _value.proxyImageUri
          : proxyImageUri // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeckCardImpl implements _DeckCard {
  const _$DeckCardImpl(
      {required this.id,
      @JsonKey(name: 'deck_id') required this.deckId,
      @JsonKey(name: 'catalog_item_id') required this.catalogItemId,
      @JsonKey(name: 'preferred_print_id') this.preferredPrintId,
      required this.quantity,
      @JsonKey(name: 'is_sideboard') required this.isSideboard,
      @JsonKey(name: 'card_name') required this.cardName,
      @JsonKey(name: 'owned_count') required this.ownedCount,
      @JsonKey(name: 'proxy_count') required this.proxyCount,
      @JsonKey(name: 'type_line') this.typeLine,
      @JsonKey(name: 'mana_cost') this.manaCost,
      this.cmc,
      @JsonKey(name: 'image_uri') this.imageUri,
      @JsonKey(name: 'proxy_image_uri') this.proxyImageUri});

  factory _$DeckCardImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeckCardImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'deck_id')
  final String deckId;
  @override
  @JsonKey(name: 'catalog_item_id')
  final String catalogItemId;
  @override
  @JsonKey(name: 'preferred_print_id')
  final String? preferredPrintId;
  @override
  final int quantity;
  @override
  @JsonKey(name: 'is_sideboard')
  final bool isSideboard;
  @override
  @JsonKey(name: 'card_name')
  final String cardName;
  @override
  @JsonKey(name: 'owned_count')
  final int ownedCount;
  @override
  @JsonKey(name: 'proxy_count')
  final int proxyCount;
  @override
  @JsonKey(name: 'type_line')
  final String? typeLine;
  @override
  @JsonKey(name: 'mana_cost')
  final String? manaCost;
  @override
  final double? cmc;
  @override
  @JsonKey(name: 'image_uri')
  final String? imageUri;
  @override
  @JsonKey(name: 'proxy_image_uri')
  final String? proxyImageUri;

  @override
  String toString() {
    return 'DeckCard(id: $id, deckId: $deckId, catalogItemId: $catalogItemId, preferredPrintId: $preferredPrintId, quantity: $quantity, isSideboard: $isSideboard, cardName: $cardName, ownedCount: $ownedCount, proxyCount: $proxyCount, typeLine: $typeLine, manaCost: $manaCost, cmc: $cmc, imageUri: $imageUri, proxyImageUri: $proxyImageUri)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckCardImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.catalogItemId, catalogItemId) ||
                other.catalogItemId == catalogItemId) &&
            (identical(other.preferredPrintId, preferredPrintId) ||
                other.preferredPrintId == preferredPrintId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.isSideboard, isSideboard) ||
                other.isSideboard == isSideboard) &&
            (identical(other.cardName, cardName) ||
                other.cardName == cardName) &&
            (identical(other.ownedCount, ownedCount) ||
                other.ownedCount == ownedCount) &&
            (identical(other.proxyCount, proxyCount) ||
                other.proxyCount == proxyCount) &&
            (identical(other.typeLine, typeLine) ||
                other.typeLine == typeLine) &&
            (identical(other.manaCost, manaCost) ||
                other.manaCost == manaCost) &&
            (identical(other.cmc, cmc) || other.cmc == cmc) &&
            (identical(other.imageUri, imageUri) ||
                other.imageUri == imageUri) &&
            (identical(other.proxyImageUri, proxyImageUri) ||
                other.proxyImageUri == proxyImageUri));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      deckId,
      catalogItemId,
      preferredPrintId,
      quantity,
      isSideboard,
      cardName,
      ownedCount,
      proxyCount,
      typeLine,
      manaCost,
      cmc,
      imageUri,
      proxyImageUri);

  /// Create a copy of DeckCard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckCardImplCopyWith<_$DeckCardImpl> get copyWith =>
      __$$DeckCardImplCopyWithImpl<_$DeckCardImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeckCardImplToJson(
      this,
    );
  }
}

abstract class _DeckCard implements DeckCard {
  const factory _DeckCard(
          {required final String id,
          @JsonKey(name: 'deck_id') required final String deckId,
          @JsonKey(name: 'catalog_item_id') required final String catalogItemId,
          @JsonKey(name: 'preferred_print_id') final String? preferredPrintId,
          required final int quantity,
          @JsonKey(name: 'is_sideboard') required final bool isSideboard,
          @JsonKey(name: 'card_name') required final String cardName,
          @JsonKey(name: 'owned_count') required final int ownedCount,
          @JsonKey(name: 'proxy_count') required final int proxyCount,
          @JsonKey(name: 'type_line') final String? typeLine,
          @JsonKey(name: 'mana_cost') final String? manaCost,
          final double? cmc,
          @JsonKey(name: 'image_uri') final String? imageUri,
          @JsonKey(name: 'proxy_image_uri') final String? proxyImageUri}) =
      _$DeckCardImpl;

  factory _DeckCard.fromJson(Map<String, dynamic> json) =
      _$DeckCardImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'deck_id')
  String get deckId;
  @override
  @JsonKey(name: 'catalog_item_id')
  String get catalogItemId;
  @override
  @JsonKey(name: 'preferred_print_id')
  String? get preferredPrintId;
  @override
  int get quantity;
  @override
  @JsonKey(name: 'is_sideboard')
  bool get isSideboard;
  @override
  @JsonKey(name: 'card_name')
  String get cardName;
  @override
  @JsonKey(name: 'owned_count')
  int get ownedCount;
  @override
  @JsonKey(name: 'proxy_count')
  int get proxyCount;
  @override
  @JsonKey(name: 'type_line')
  String? get typeLine;
  @override
  @JsonKey(name: 'mana_cost')
  String? get manaCost;
  @override
  double? get cmc;
  @override
  @JsonKey(name: 'image_uri')
  String? get imageUri;
  @override
  @JsonKey(name: 'proxy_image_uri')
  String? get proxyImageUri;

  /// Create a copy of DeckCard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckCardImplCopyWith<_$DeckCardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeckCardCreateRequest _$DeckCardCreateRequestFromJson(
    Map<String, dynamic> json) {
  return _DeckCardCreateRequest.fromJson(json);
}

/// @nodoc
mixin _$DeckCardCreateRequest {
  @JsonKey(name: 'catalog_item_id')
  String get catalogItemId => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_sideboard')
  bool get isSideboard => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_print_id')
  String? get preferredPrintId => throw _privateConstructorUsedError;

  /// Serializes this DeckCardCreateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeckCardCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckCardCreateRequestCopyWith<DeckCardCreateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckCardCreateRequestCopyWith<$Res> {
  factory $DeckCardCreateRequestCopyWith(DeckCardCreateRequest value,
          $Res Function(DeckCardCreateRequest) then) =
      _$DeckCardCreateRequestCopyWithImpl<$Res, DeckCardCreateRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'catalog_item_id') String catalogItemId,
      int quantity,
      @JsonKey(name: 'is_sideboard') bool isSideboard,
      @JsonKey(name: 'preferred_print_id') String? preferredPrintId});
}

/// @nodoc
class _$DeckCardCreateRequestCopyWithImpl<$Res,
        $Val extends DeckCardCreateRequest>
    implements $DeckCardCreateRequestCopyWith<$Res> {
  _$DeckCardCreateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeckCardCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? catalogItemId = null,
    Object? quantity = null,
    Object? isSideboard = null,
    Object? preferredPrintId = freezed,
  }) {
    return _then(_value.copyWith(
      catalogItemId: null == catalogItemId
          ? _value.catalogItemId
          : catalogItemId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      isSideboard: null == isSideboard
          ? _value.isSideboard
          : isSideboard // ignore: cast_nullable_to_non_nullable
              as bool,
      preferredPrintId: freezed == preferredPrintId
          ? _value.preferredPrintId
          : preferredPrintId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckCardCreateRequestImplCopyWith<$Res>
    implements $DeckCardCreateRequestCopyWith<$Res> {
  factory _$$DeckCardCreateRequestImplCopyWith(
          _$DeckCardCreateRequestImpl value,
          $Res Function(_$DeckCardCreateRequestImpl) then) =
      __$$DeckCardCreateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'catalog_item_id') String catalogItemId,
      int quantity,
      @JsonKey(name: 'is_sideboard') bool isSideboard,
      @JsonKey(name: 'preferred_print_id') String? preferredPrintId});
}

/// @nodoc
class __$$DeckCardCreateRequestImplCopyWithImpl<$Res>
    extends _$DeckCardCreateRequestCopyWithImpl<$Res,
        _$DeckCardCreateRequestImpl>
    implements _$$DeckCardCreateRequestImplCopyWith<$Res> {
  __$$DeckCardCreateRequestImplCopyWithImpl(_$DeckCardCreateRequestImpl _value,
      $Res Function(_$DeckCardCreateRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeckCardCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? catalogItemId = null,
    Object? quantity = null,
    Object? isSideboard = null,
    Object? preferredPrintId = freezed,
  }) {
    return _then(_$DeckCardCreateRequestImpl(
      catalogItemId: null == catalogItemId
          ? _value.catalogItemId
          : catalogItemId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      isSideboard: null == isSideboard
          ? _value.isSideboard
          : isSideboard // ignore: cast_nullable_to_non_nullable
              as bool,
      preferredPrintId: freezed == preferredPrintId
          ? _value.preferredPrintId
          : preferredPrintId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeckCardCreateRequestImpl implements _DeckCardCreateRequest {
  const _$DeckCardCreateRequestImpl(
      {@JsonKey(name: 'catalog_item_id') required this.catalogItemId,
      required this.quantity,
      @JsonKey(name: 'is_sideboard') this.isSideboard = false,
      @JsonKey(name: 'preferred_print_id') this.preferredPrintId});

  factory _$DeckCardCreateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeckCardCreateRequestImplFromJson(json);

  @override
  @JsonKey(name: 'catalog_item_id')
  final String catalogItemId;
  @override
  final int quantity;
  @override
  @JsonKey(name: 'is_sideboard')
  final bool isSideboard;
  @override
  @JsonKey(name: 'preferred_print_id')
  final String? preferredPrintId;

  @override
  String toString() {
    return 'DeckCardCreateRequest(catalogItemId: $catalogItemId, quantity: $quantity, isSideboard: $isSideboard, preferredPrintId: $preferredPrintId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckCardCreateRequestImpl &&
            (identical(other.catalogItemId, catalogItemId) ||
                other.catalogItemId == catalogItemId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.isSideboard, isSideboard) ||
                other.isSideboard == isSideboard) &&
            (identical(other.preferredPrintId, preferredPrintId) ||
                other.preferredPrintId == preferredPrintId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, catalogItemId, quantity, isSideboard, preferredPrintId);

  /// Create a copy of DeckCardCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckCardCreateRequestImplCopyWith<_$DeckCardCreateRequestImpl>
      get copyWith => __$$DeckCardCreateRequestImplCopyWithImpl<
          _$DeckCardCreateRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeckCardCreateRequestImplToJson(
      this,
    );
  }
}

abstract class _DeckCardCreateRequest implements DeckCardCreateRequest {
  const factory _DeckCardCreateRequest(
      {@JsonKey(name: 'catalog_item_id') required final String catalogItemId,
      required final int quantity,
      @JsonKey(name: 'is_sideboard') final bool isSideboard,
      @JsonKey(name: 'preferred_print_id')
      final String? preferredPrintId}) = _$DeckCardCreateRequestImpl;

  factory _DeckCardCreateRequest.fromJson(Map<String, dynamic> json) =
      _$DeckCardCreateRequestImpl.fromJson;

  @override
  @JsonKey(name: 'catalog_item_id')
  String get catalogItemId;
  @override
  int get quantity;
  @override
  @JsonKey(name: 'is_sideboard')
  bool get isSideboard;
  @override
  @JsonKey(name: 'preferred_print_id')
  String? get preferredPrintId;

  /// Create a copy of DeckCardCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckCardCreateRequestImplCopyWith<_$DeckCardCreateRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DeckCardUpdateRequest _$DeckCardUpdateRequestFromJson(
    Map<String, dynamic> json) {
  return _DeckCardUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$DeckCardUpdateRequest {
  @JsonKey(includeIfNull: false)
  int? get quantity => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_print_id', includeIfNull: false)
  String? get preferredPrintId => throw _privateConstructorUsedError;
  @JsonKey(name: 'clear_preferred_print')
  bool get clearPreferredPrint => throw _privateConstructorUsedError;

  /// Serializes this DeckCardUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeckCardUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckCardUpdateRequestCopyWith<DeckCardUpdateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckCardUpdateRequestCopyWith<$Res> {
  factory $DeckCardUpdateRequestCopyWith(DeckCardUpdateRequest value,
          $Res Function(DeckCardUpdateRequest) then) =
      _$DeckCardUpdateRequestCopyWithImpl<$Res, DeckCardUpdateRequest>;
  @useResult
  $Res call(
      {@JsonKey(includeIfNull: false) int? quantity,
      @JsonKey(name: 'preferred_print_id', includeIfNull: false)
      String? preferredPrintId,
      @JsonKey(name: 'clear_preferred_print') bool clearPreferredPrint});
}

/// @nodoc
class _$DeckCardUpdateRequestCopyWithImpl<$Res,
        $Val extends DeckCardUpdateRequest>
    implements $DeckCardUpdateRequestCopyWith<$Res> {
  _$DeckCardUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeckCardUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = freezed,
    Object? preferredPrintId = freezed,
    Object? clearPreferredPrint = null,
  }) {
    return _then(_value.copyWith(
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int?,
      preferredPrintId: freezed == preferredPrintId
          ? _value.preferredPrintId
          : preferredPrintId // ignore: cast_nullable_to_non_nullable
              as String?,
      clearPreferredPrint: null == clearPreferredPrint
          ? _value.clearPreferredPrint
          : clearPreferredPrint // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckCardUpdateRequestImplCopyWith<$Res>
    implements $DeckCardUpdateRequestCopyWith<$Res> {
  factory _$$DeckCardUpdateRequestImplCopyWith(
          _$DeckCardUpdateRequestImpl value,
          $Res Function(_$DeckCardUpdateRequestImpl) then) =
      __$$DeckCardUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(includeIfNull: false) int? quantity,
      @JsonKey(name: 'preferred_print_id', includeIfNull: false)
      String? preferredPrintId,
      @JsonKey(name: 'clear_preferred_print') bool clearPreferredPrint});
}

/// @nodoc
class __$$DeckCardUpdateRequestImplCopyWithImpl<$Res>
    extends _$DeckCardUpdateRequestCopyWithImpl<$Res,
        _$DeckCardUpdateRequestImpl>
    implements _$$DeckCardUpdateRequestImplCopyWith<$Res> {
  __$$DeckCardUpdateRequestImplCopyWithImpl(_$DeckCardUpdateRequestImpl _value,
      $Res Function(_$DeckCardUpdateRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeckCardUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = freezed,
    Object? preferredPrintId = freezed,
    Object? clearPreferredPrint = null,
  }) {
    return _then(_$DeckCardUpdateRequestImpl(
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int?,
      preferredPrintId: freezed == preferredPrintId
          ? _value.preferredPrintId
          : preferredPrintId // ignore: cast_nullable_to_non_nullable
              as String?,
      clearPreferredPrint: null == clearPreferredPrint
          ? _value.clearPreferredPrint
          : clearPreferredPrint // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeckCardUpdateRequestImpl implements _DeckCardUpdateRequest {
  const _$DeckCardUpdateRequestImpl(
      {@JsonKey(includeIfNull: false) this.quantity,
      @JsonKey(name: 'preferred_print_id', includeIfNull: false)
      this.preferredPrintId,
      @JsonKey(name: 'clear_preferred_print')
      this.clearPreferredPrint = false});

  factory _$DeckCardUpdateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeckCardUpdateRequestImplFromJson(json);

  @override
  @JsonKey(includeIfNull: false)
  final int? quantity;
  @override
  @JsonKey(name: 'preferred_print_id', includeIfNull: false)
  final String? preferredPrintId;
  @override
  @JsonKey(name: 'clear_preferred_print')
  final bool clearPreferredPrint;

  @override
  String toString() {
    return 'DeckCardUpdateRequest(quantity: $quantity, preferredPrintId: $preferredPrintId, clearPreferredPrint: $clearPreferredPrint)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckCardUpdateRequestImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.preferredPrintId, preferredPrintId) ||
                other.preferredPrintId == preferredPrintId) &&
            (identical(other.clearPreferredPrint, clearPreferredPrint) ||
                other.clearPreferredPrint == clearPreferredPrint));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, quantity, preferredPrintId, clearPreferredPrint);

  /// Create a copy of DeckCardUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckCardUpdateRequestImplCopyWith<_$DeckCardUpdateRequestImpl>
      get copyWith => __$$DeckCardUpdateRequestImplCopyWithImpl<
          _$DeckCardUpdateRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeckCardUpdateRequestImplToJson(
      this,
    );
  }
}

abstract class _DeckCardUpdateRequest implements DeckCardUpdateRequest {
  const factory _DeckCardUpdateRequest(
      {@JsonKey(includeIfNull: false) final int? quantity,
      @JsonKey(name: 'preferred_print_id', includeIfNull: false)
      final String? preferredPrintId,
      @JsonKey(name: 'clear_preferred_print')
      final bool clearPreferredPrint}) = _$DeckCardUpdateRequestImpl;

  factory _DeckCardUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$DeckCardUpdateRequestImpl.fromJson;

  @override
  @JsonKey(includeIfNull: false)
  int? get quantity;
  @override
  @JsonKey(name: 'preferred_print_id', includeIfNull: false)
  String? get preferredPrintId;
  @override
  @JsonKey(name: 'clear_preferred_print')
  bool get clearPreferredPrint;

  /// Create a copy of DeckCardUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckCardUpdateRequestImplCopyWith<_$DeckCardUpdateRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DeckCardListResponse _$DeckCardListResponseFromJson(Map<String, dynamic> json) {
  return _DeckCardListResponse.fromJson(json);
}

/// @nodoc
mixin _$DeckCardListResponse {
  List<DeckCard> get items => throw _privateConstructorUsedError;
  int get total =>
      throw _privateConstructorUsedError; // La API no retorna page/limit, se usan defaults para compatibilidad
  int get page => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_quantity')
  int get totalQuantity => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_owned')
  int get totalOwned => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_proxies')
  int get totalProxies => throw _privateConstructorUsedError;

  /// Serializes this DeckCardListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeckCardListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckCardListResponseCopyWith<DeckCardListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckCardListResponseCopyWith<$Res> {
  factory $DeckCardListResponseCopyWith(DeckCardListResponse value,
          $Res Function(DeckCardListResponse) then) =
      _$DeckCardListResponseCopyWithImpl<$Res, DeckCardListResponse>;
  @useResult
  $Res call(
      {List<DeckCard> items,
      int total,
      int page,
      int limit,
      @JsonKey(name: 'total_quantity') int totalQuantity,
      @JsonKey(name: 'total_owned') int totalOwned,
      @JsonKey(name: 'total_proxies') int totalProxies});
}

/// @nodoc
class _$DeckCardListResponseCopyWithImpl<$Res,
        $Val extends DeckCardListResponse>
    implements $DeckCardListResponseCopyWith<$Res> {
  _$DeckCardListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeckCardListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? totalQuantity = null,
    Object? totalOwned = null,
    Object? totalProxies = null,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<DeckCard>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuantity: null == totalQuantity
          ? _value.totalQuantity
          : totalQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      totalOwned: null == totalOwned
          ? _value.totalOwned
          : totalOwned // ignore: cast_nullable_to_non_nullable
              as int,
      totalProxies: null == totalProxies
          ? _value.totalProxies
          : totalProxies // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckCardListResponseImplCopyWith<$Res>
    implements $DeckCardListResponseCopyWith<$Res> {
  factory _$$DeckCardListResponseImplCopyWith(_$DeckCardListResponseImpl value,
          $Res Function(_$DeckCardListResponseImpl) then) =
      __$$DeckCardListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<DeckCard> items,
      int total,
      int page,
      int limit,
      @JsonKey(name: 'total_quantity') int totalQuantity,
      @JsonKey(name: 'total_owned') int totalOwned,
      @JsonKey(name: 'total_proxies') int totalProxies});
}

/// @nodoc
class __$$DeckCardListResponseImplCopyWithImpl<$Res>
    extends _$DeckCardListResponseCopyWithImpl<$Res, _$DeckCardListResponseImpl>
    implements _$$DeckCardListResponseImplCopyWith<$Res> {
  __$$DeckCardListResponseImplCopyWithImpl(_$DeckCardListResponseImpl _value,
      $Res Function(_$DeckCardListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeckCardListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? totalQuantity = null,
    Object? totalOwned = null,
    Object? totalProxies = null,
  }) {
    return _then(_$DeckCardListResponseImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<DeckCard>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuantity: null == totalQuantity
          ? _value.totalQuantity
          : totalQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      totalOwned: null == totalOwned
          ? _value.totalOwned
          : totalOwned // ignore: cast_nullable_to_non_nullable
              as int,
      totalProxies: null == totalProxies
          ? _value.totalProxies
          : totalProxies // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeckCardListResponseImpl implements _DeckCardListResponse {
  const _$DeckCardListResponseImpl(
      {required final List<DeckCard> items,
      required this.total,
      this.page = 1,
      this.limit = 100,
      @JsonKey(name: 'total_quantity') this.totalQuantity = 0,
      @JsonKey(name: 'total_owned') this.totalOwned = 0,
      @JsonKey(name: 'total_proxies') this.totalProxies = 0})
      : _items = items;

  factory _$DeckCardListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeckCardListResponseImplFromJson(json);

  final List<DeckCard> _items;
  @override
  List<DeckCard> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int total;
// La API no retorna page/limit, se usan defaults para compatibilidad
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int limit;
  @override
  @JsonKey(name: 'total_quantity')
  final int totalQuantity;
  @override
  @JsonKey(name: 'total_owned')
  final int totalOwned;
  @override
  @JsonKey(name: 'total_proxies')
  final int totalProxies;

  @override
  String toString() {
    return 'DeckCardListResponse(items: $items, total: $total, page: $page, limit: $limit, totalQuantity: $totalQuantity, totalOwned: $totalOwned, totalProxies: $totalProxies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckCardListResponseImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.totalQuantity, totalQuantity) ||
                other.totalQuantity == totalQuantity) &&
            (identical(other.totalOwned, totalOwned) ||
                other.totalOwned == totalOwned) &&
            (identical(other.totalProxies, totalProxies) ||
                other.totalProxies == totalProxies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_items),
      total,
      page,
      limit,
      totalQuantity,
      totalOwned,
      totalProxies);

  /// Create a copy of DeckCardListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckCardListResponseImplCopyWith<_$DeckCardListResponseImpl>
      get copyWith =>
          __$$DeckCardListResponseImplCopyWithImpl<_$DeckCardListResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeckCardListResponseImplToJson(
      this,
    );
  }
}

abstract class _DeckCardListResponse implements DeckCardListResponse {
  const factory _DeckCardListResponse(
          {required final List<DeckCard> items,
          required final int total,
          final int page,
          final int limit,
          @JsonKey(name: 'total_quantity') final int totalQuantity,
          @JsonKey(name: 'total_owned') final int totalOwned,
          @JsonKey(name: 'total_proxies') final int totalProxies}) =
      _$DeckCardListResponseImpl;

  factory _DeckCardListResponse.fromJson(Map<String, dynamic> json) =
      _$DeckCardListResponseImpl.fromJson;

  @override
  List<DeckCard> get items;
  @override
  int get total; // La API no retorna page/limit, se usan defaults para compatibilidad
  @override
  int get page;
  @override
  int get limit;
  @override
  @JsonKey(name: 'total_quantity')
  int get totalQuantity;
  @override
  @JsonKey(name: 'total_owned')
  int get totalOwned;
  @override
  @JsonKey(name: 'total_proxies')
  int get totalProxies;

  /// Create a copy of DeckCardListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckCardListResponseImplCopyWith<_$DeckCardListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

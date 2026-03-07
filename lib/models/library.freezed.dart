// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LibraryItem _$LibraryItemFromJson(Map<String, dynamic> json) {
  return _LibraryItem.fromJson(json);
}

/// @nodoc
mixin _$LibraryItem {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'catalog_card_id')
  String get catalogCardId => throw _privateConstructorUsedError;
  @JsonKey(name: 'card_name')
  String get cardName => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_uri')
  String? get imageUri => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  String? get condition => throw _privateConstructorUsedError;
  String? get language => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_foil')
  bool get isFoil => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_sideboard')
  bool get isSideboard => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_id')
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_name')
  String? get locationName => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_id')
  String? get deckId => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_name')
  String? get deckName => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_location_name')
  String? get deckLocationName => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this LibraryItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LibraryItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LibraryItemCopyWith<LibraryItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LibraryItemCopyWith<$Res> {
  factory $LibraryItemCopyWith(
          LibraryItem value, $Res Function(LibraryItem) then) =
      _$LibraryItemCopyWithImpl<$Res, LibraryItem>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'catalog_card_id') String catalogCardId,
      @JsonKey(name: 'card_name') String cardName,
      @JsonKey(name: 'image_uri') String? imageUri,
      int quantity,
      String? condition,
      String? language,
      @JsonKey(name: 'is_foil') bool isFoil,
      @JsonKey(name: 'is_sideboard') bool isSideboard,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'location_name') String? locationName,
      @JsonKey(name: 'deck_id') String? deckId,
      @JsonKey(name: 'deck_name') String? deckName,
      @JsonKey(name: 'deck_location_name') String? deckLocationName,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt});
}

/// @nodoc
class _$LibraryItemCopyWithImpl<$Res, $Val extends LibraryItem>
    implements $LibraryItemCopyWith<$Res> {
  _$LibraryItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LibraryItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? catalogCardId = null,
    Object? cardName = null,
    Object? imageUri = freezed,
    Object? quantity = null,
    Object? condition = freezed,
    Object? language = freezed,
    Object? isFoil = null,
    Object? isSideboard = null,
    Object? locationId = freezed,
    Object? locationName = freezed,
    Object? deckId = freezed,
    Object? deckName = freezed,
    Object? deckLocationName = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      catalogCardId: null == catalogCardId
          ? _value.catalogCardId
          : catalogCardId // ignore: cast_nullable_to_non_nullable
              as String,
      cardName: null == cardName
          ? _value.cardName
          : cardName // ignore: cast_nullable_to_non_nullable
              as String,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      condition: freezed == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String?,
      language: freezed == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String?,
      isFoil: null == isFoil
          ? _value.isFoil
          : isFoil // ignore: cast_nullable_to_non_nullable
              as bool,
      isSideboard: null == isSideboard
          ? _value.isSideboard
          : isSideboard // ignore: cast_nullable_to_non_nullable
              as bool,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      deckId: freezed == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String?,
      deckName: freezed == deckName
          ? _value.deckName
          : deckName // ignore: cast_nullable_to_non_nullable
              as String?,
      deckLocationName: freezed == deckLocationName
          ? _value.deckLocationName
          : deckLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LibraryItemImplCopyWith<$Res>
    implements $LibraryItemCopyWith<$Res> {
  factory _$$LibraryItemImplCopyWith(
          _$LibraryItemImpl value, $Res Function(_$LibraryItemImpl) then) =
      __$$LibraryItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'catalog_card_id') String catalogCardId,
      @JsonKey(name: 'card_name') String cardName,
      @JsonKey(name: 'image_uri') String? imageUri,
      int quantity,
      String? condition,
      String? language,
      @JsonKey(name: 'is_foil') bool isFoil,
      @JsonKey(name: 'is_sideboard') bool isSideboard,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'location_name') String? locationName,
      @JsonKey(name: 'deck_id') String? deckId,
      @JsonKey(name: 'deck_name') String? deckName,
      @JsonKey(name: 'deck_location_name') String? deckLocationName,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt});
}

/// @nodoc
class __$$LibraryItemImplCopyWithImpl<$Res>
    extends _$LibraryItemCopyWithImpl<$Res, _$LibraryItemImpl>
    implements _$$LibraryItemImplCopyWith<$Res> {
  __$$LibraryItemImplCopyWithImpl(
      _$LibraryItemImpl _value, $Res Function(_$LibraryItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of LibraryItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? catalogCardId = null,
    Object? cardName = null,
    Object? imageUri = freezed,
    Object? quantity = null,
    Object? condition = freezed,
    Object? language = freezed,
    Object? isFoil = null,
    Object? isSideboard = null,
    Object? locationId = freezed,
    Object? locationName = freezed,
    Object? deckId = freezed,
    Object? deckName = freezed,
    Object? deckLocationName = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$LibraryItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      catalogCardId: null == catalogCardId
          ? _value.catalogCardId
          : catalogCardId // ignore: cast_nullable_to_non_nullable
              as String,
      cardName: null == cardName
          ? _value.cardName
          : cardName // ignore: cast_nullable_to_non_nullable
              as String,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      condition: freezed == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String?,
      language: freezed == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String?,
      isFoil: null == isFoil
          ? _value.isFoil
          : isFoil // ignore: cast_nullable_to_non_nullable
              as bool,
      isSideboard: null == isSideboard
          ? _value.isSideboard
          : isSideboard // ignore: cast_nullable_to_non_nullable
              as bool,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      deckId: freezed == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String?,
      deckName: freezed == deckName
          ? _value.deckName
          : deckName // ignore: cast_nullable_to_non_nullable
              as String?,
      deckLocationName: freezed == deckLocationName
          ? _value.deckLocationName
          : deckLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LibraryItemImpl implements _LibraryItem {
  const _$LibraryItemImpl(
      {required this.id,
      @JsonKey(name: 'catalog_card_id') required this.catalogCardId,
      @JsonKey(name: 'card_name') required this.cardName,
      @JsonKey(name: 'image_uri') this.imageUri,
      required this.quantity,
      this.condition,
      this.language,
      @JsonKey(name: 'is_foil') required this.isFoil,
      @JsonKey(name: 'is_sideboard') this.isSideboard = false,
      @JsonKey(name: 'location_id') this.locationId,
      @JsonKey(name: 'location_name') this.locationName,
      @JsonKey(name: 'deck_id') this.deckId,
      @JsonKey(name: 'deck_name') this.deckName,
      @JsonKey(name: 'deck_location_name') this.deckLocationName,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$LibraryItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$LibraryItemImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'catalog_card_id')
  final String catalogCardId;
  @override
  @JsonKey(name: 'card_name')
  final String cardName;
  @override
  @JsonKey(name: 'image_uri')
  final String? imageUri;
  @override
  final int quantity;
  @override
  final String? condition;
  @override
  final String? language;
  @override
  @JsonKey(name: 'is_foil')
  final bool isFoil;
  @override
  @JsonKey(name: 'is_sideboard')
  final bool isSideboard;
  @override
  @JsonKey(name: 'location_id')
  final String? locationId;
  @override
  @JsonKey(name: 'location_name')
  final String? locationName;
  @override
  @JsonKey(name: 'deck_id')
  final String? deckId;
  @override
  @JsonKey(name: 'deck_name')
  final String? deckName;
  @override
  @JsonKey(name: 'deck_location_name')
  final String? deckLocationName;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String updatedAt;

  @override
  String toString() {
    return 'LibraryItem(id: $id, catalogCardId: $catalogCardId, cardName: $cardName, imageUri: $imageUri, quantity: $quantity, condition: $condition, language: $language, isFoil: $isFoil, isSideboard: $isSideboard, locationId: $locationId, locationName: $locationName, deckId: $deckId, deckName: $deckName, deckLocationName: $deckLocationName, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LibraryItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.catalogCardId, catalogCardId) ||
                other.catalogCardId == catalogCardId) &&
            (identical(other.cardName, cardName) ||
                other.cardName == cardName) &&
            (identical(other.imageUri, imageUri) ||
                other.imageUri == imageUri) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.isFoil, isFoil) || other.isFoil == isFoil) &&
            (identical(other.isSideboard, isSideboard) ||
                other.isSideboard == isSideboard) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.deckName, deckName) ||
                other.deckName == deckName) &&
            (identical(other.deckLocationName, deckLocationName) ||
                other.deckLocationName == deckLocationName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      catalogCardId,
      cardName,
      imageUri,
      quantity,
      condition,
      language,
      isFoil,
      isSideboard,
      locationId,
      locationName,
      deckId,
      deckName,
      deckLocationName,
      createdAt,
      updatedAt);

  /// Create a copy of LibraryItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LibraryItemImplCopyWith<_$LibraryItemImpl> get copyWith =>
      __$$LibraryItemImplCopyWithImpl<_$LibraryItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LibraryItemImplToJson(
      this,
    );
  }
}

abstract class _LibraryItem implements LibraryItem {
  const factory _LibraryItem(
          {required final String id,
          @JsonKey(name: 'catalog_card_id') required final String catalogCardId,
          @JsonKey(name: 'card_name') required final String cardName,
          @JsonKey(name: 'image_uri') final String? imageUri,
          required final int quantity,
          final String? condition,
          final String? language,
          @JsonKey(name: 'is_foil') required final bool isFoil,
          @JsonKey(name: 'is_sideboard') final bool isSideboard,
          @JsonKey(name: 'location_id') final String? locationId,
          @JsonKey(name: 'location_name') final String? locationName,
          @JsonKey(name: 'deck_id') final String? deckId,
          @JsonKey(name: 'deck_name') final String? deckName,
          @JsonKey(name: 'deck_location_name') final String? deckLocationName,
          @JsonKey(name: 'created_at') required final String createdAt,
          @JsonKey(name: 'updated_at') required final String updatedAt}) =
      _$LibraryItemImpl;

  factory _LibraryItem.fromJson(Map<String, dynamic> json) =
      _$LibraryItemImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'catalog_card_id')
  String get catalogCardId;
  @override
  @JsonKey(name: 'card_name')
  String get cardName;
  @override
  @JsonKey(name: 'image_uri')
  String? get imageUri;
  @override
  int get quantity;
  @override
  String? get condition;
  @override
  String? get language;
  @override
  @JsonKey(name: 'is_foil')
  bool get isFoil;
  @override
  @JsonKey(name: 'is_sideboard')
  bool get isSideboard;
  @override
  @JsonKey(name: 'location_id')
  String? get locationId;
  @override
  @JsonKey(name: 'location_name')
  String? get locationName;
  @override
  @JsonKey(name: 'deck_id')
  String? get deckId;
  @override
  @JsonKey(name: 'deck_name')
  String? get deckName;
  @override
  @JsonKey(name: 'deck_location_name')
  String? get deckLocationName;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String get updatedAt;

  /// Create a copy of LibraryItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LibraryItemImplCopyWith<_$LibraryItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LibraryItemListResponse _$LibraryItemListResponseFromJson(
    Map<String, dynamic> json) {
  return _LibraryItemListResponse.fromJson(json);
}

/// @nodoc
mixin _$LibraryItemListResponse {
  List<LibraryItem> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;

  /// Serializes this LibraryItemListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LibraryItemListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LibraryItemListResponseCopyWith<LibraryItemListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LibraryItemListResponseCopyWith<$Res> {
  factory $LibraryItemListResponseCopyWith(LibraryItemListResponse value,
          $Res Function(LibraryItemListResponse) then) =
      _$LibraryItemListResponseCopyWithImpl<$Res, LibraryItemListResponse>;
  @useResult
  $Res call({List<LibraryItem> items, int total, int page, int limit});
}

/// @nodoc
class _$LibraryItemListResponseCopyWithImpl<$Res,
        $Val extends LibraryItemListResponse>
    implements $LibraryItemListResponseCopyWith<$Res> {
  _$LibraryItemListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LibraryItemListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? limit = null,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<LibraryItem>,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LibraryItemListResponseImplCopyWith<$Res>
    implements $LibraryItemListResponseCopyWith<$Res> {
  factory _$$LibraryItemListResponseImplCopyWith(
          _$LibraryItemListResponseImpl value,
          $Res Function(_$LibraryItemListResponseImpl) then) =
      __$$LibraryItemListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<LibraryItem> items, int total, int page, int limit});
}

/// @nodoc
class __$$LibraryItemListResponseImplCopyWithImpl<$Res>
    extends _$LibraryItemListResponseCopyWithImpl<$Res,
        _$LibraryItemListResponseImpl>
    implements _$$LibraryItemListResponseImplCopyWith<$Res> {
  __$$LibraryItemListResponseImplCopyWithImpl(
      _$LibraryItemListResponseImpl _value,
      $Res Function(_$LibraryItemListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of LibraryItemListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? limit = null,
  }) {
    return _then(_$LibraryItemListResponseImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<LibraryItem>,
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LibraryItemListResponseImpl implements _LibraryItemListResponse {
  const _$LibraryItemListResponseImpl(
      {required final List<LibraryItem> items,
      required this.total,
      required this.page,
      required this.limit})
      : _items = items;

  factory _$LibraryItemListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$LibraryItemListResponseImplFromJson(json);

  final List<LibraryItem> _items;
  @override
  List<LibraryItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int total;
  @override
  final int page;
  @override
  final int limit;

  @override
  String toString() {
    return 'LibraryItemListResponse(items: $items, total: $total, page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LibraryItemListResponseImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_items), total, page, limit);

  /// Create a copy of LibraryItemListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LibraryItemListResponseImplCopyWith<_$LibraryItemListResponseImpl>
      get copyWith => __$$LibraryItemListResponseImplCopyWithImpl<
          _$LibraryItemListResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LibraryItemListResponseImplToJson(
      this,
    );
  }
}

abstract class _LibraryItemListResponse implements LibraryItemListResponse {
  const factory _LibraryItemListResponse(
      {required final List<LibraryItem> items,
      required final int total,
      required final int page,
      required final int limit}) = _$LibraryItemListResponseImpl;

  factory _LibraryItemListResponse.fromJson(Map<String, dynamic> json) =
      _$LibraryItemListResponseImpl.fromJson;

  @override
  List<LibraryItem> get items;
  @override
  int get total;
  @override
  int get page;
  @override
  int get limit;

  /// Create a copy of LibraryItemListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LibraryItemListResponseImplCopyWith<_$LibraryItemListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AddLibraryItemRequest _$AddLibraryItemRequestFromJson(
    Map<String, dynamic> json) {
  return _AddLibraryItemRequest.fromJson(json);
}

/// @nodoc
mixin _$AddLibraryItemRequest {
  @JsonKey(name: 'catalog_card_id')
  String get catalogCardId => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get condition => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get language => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_foil')
  bool get isFoil => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_sideboard')
  bool get isSideboard => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_id')
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_id')
  String? get deckId => throw _privateConstructorUsedError;

  /// Serializes this AddLibraryItemRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AddLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AddLibraryItemRequestCopyWith<AddLibraryItemRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddLibraryItemRequestCopyWith<$Res> {
  factory $AddLibraryItemRequestCopyWith(AddLibraryItemRequest value,
          $Res Function(AddLibraryItemRequest) then) =
      _$AddLibraryItemRequestCopyWithImpl<$Res, AddLibraryItemRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'catalog_card_id') String catalogCardId,
      int quantity,
      @JsonKey(includeIfNull: false) String? condition,
      @JsonKey(includeIfNull: false) String? language,
      @JsonKey(name: 'is_foil') bool isFoil,
      @JsonKey(name: 'is_sideboard') bool isSideboard,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'deck_id') String? deckId});
}

/// @nodoc
class _$AddLibraryItemRequestCopyWithImpl<$Res,
        $Val extends AddLibraryItemRequest>
    implements $AddLibraryItemRequestCopyWith<$Res> {
  _$AddLibraryItemRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AddLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? catalogCardId = null,
    Object? quantity = null,
    Object? condition = freezed,
    Object? language = freezed,
    Object? isFoil = null,
    Object? isSideboard = null,
    Object? locationId = freezed,
    Object? deckId = freezed,
  }) {
    return _then(_value.copyWith(
      catalogCardId: null == catalogCardId
          ? _value.catalogCardId
          : catalogCardId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      condition: freezed == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String?,
      language: freezed == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String?,
      isFoil: null == isFoil
          ? _value.isFoil
          : isFoil // ignore: cast_nullable_to_non_nullable
              as bool,
      isSideboard: null == isSideboard
          ? _value.isSideboard
          : isSideboard // ignore: cast_nullable_to_non_nullable
              as bool,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      deckId: freezed == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AddLibraryItemRequestImplCopyWith<$Res>
    implements $AddLibraryItemRequestCopyWith<$Res> {
  factory _$$AddLibraryItemRequestImplCopyWith(
          _$AddLibraryItemRequestImpl value,
          $Res Function(_$AddLibraryItemRequestImpl) then) =
      __$$AddLibraryItemRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'catalog_card_id') String catalogCardId,
      int quantity,
      @JsonKey(includeIfNull: false) String? condition,
      @JsonKey(includeIfNull: false) String? language,
      @JsonKey(name: 'is_foil') bool isFoil,
      @JsonKey(name: 'is_sideboard') bool isSideboard,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'deck_id') String? deckId});
}

/// @nodoc
class __$$AddLibraryItemRequestImplCopyWithImpl<$Res>
    extends _$AddLibraryItemRequestCopyWithImpl<$Res,
        _$AddLibraryItemRequestImpl>
    implements _$$AddLibraryItemRequestImplCopyWith<$Res> {
  __$$AddLibraryItemRequestImplCopyWithImpl(_$AddLibraryItemRequestImpl _value,
      $Res Function(_$AddLibraryItemRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of AddLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? catalogCardId = null,
    Object? quantity = null,
    Object? condition = freezed,
    Object? language = freezed,
    Object? isFoil = null,
    Object? isSideboard = null,
    Object? locationId = freezed,
    Object? deckId = freezed,
  }) {
    return _then(_$AddLibraryItemRequestImpl(
      catalogCardId: null == catalogCardId
          ? _value.catalogCardId
          : catalogCardId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      condition: freezed == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String?,
      language: freezed == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String?,
      isFoil: null == isFoil
          ? _value.isFoil
          : isFoil // ignore: cast_nullable_to_non_nullable
              as bool,
      isSideboard: null == isSideboard
          ? _value.isSideboard
          : isSideboard // ignore: cast_nullable_to_non_nullable
              as bool,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      deckId: freezed == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AddLibraryItemRequestImpl implements _AddLibraryItemRequest {
  const _$AddLibraryItemRequestImpl(
      {@JsonKey(name: 'catalog_card_id') required this.catalogCardId,
      required this.quantity,
      @JsonKey(includeIfNull: false) this.condition,
      @JsonKey(includeIfNull: false) this.language,
      @JsonKey(name: 'is_foil') this.isFoil = false,
      @JsonKey(name: 'is_sideboard') this.isSideboard = false,
      @JsonKey(name: 'location_id') this.locationId,
      @JsonKey(name: 'deck_id') this.deckId});

  factory _$AddLibraryItemRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddLibraryItemRequestImplFromJson(json);

  @override
  @JsonKey(name: 'catalog_card_id')
  final String catalogCardId;
  @override
  final int quantity;
  @override
  @JsonKey(includeIfNull: false)
  final String? condition;
  @override
  @JsonKey(includeIfNull: false)
  final String? language;
  @override
  @JsonKey(name: 'is_foil')
  final bool isFoil;
  @override
  @JsonKey(name: 'is_sideboard')
  final bool isSideboard;
  @override
  @JsonKey(name: 'location_id')
  final String? locationId;
  @override
  @JsonKey(name: 'deck_id')
  final String? deckId;

  @override
  String toString() {
    return 'AddLibraryItemRequest(catalogCardId: $catalogCardId, quantity: $quantity, condition: $condition, language: $language, isFoil: $isFoil, isSideboard: $isSideboard, locationId: $locationId, deckId: $deckId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddLibraryItemRequestImpl &&
            (identical(other.catalogCardId, catalogCardId) ||
                other.catalogCardId == catalogCardId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.isFoil, isFoil) || other.isFoil == isFoil) &&
            (identical(other.isSideboard, isSideboard) ||
                other.isSideboard == isSideboard) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.deckId, deckId) || other.deckId == deckId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, catalogCardId, quantity,
      condition, language, isFoil, isSideboard, locationId, deckId);

  /// Create a copy of AddLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddLibraryItemRequestImplCopyWith<_$AddLibraryItemRequestImpl>
      get copyWith => __$$AddLibraryItemRequestImplCopyWithImpl<
          _$AddLibraryItemRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddLibraryItemRequestImplToJson(
      this,
    );
  }
}

abstract class _AddLibraryItemRequest implements AddLibraryItemRequest {
  const factory _AddLibraryItemRequest(
      {@JsonKey(name: 'catalog_card_id') required final String catalogCardId,
      required final int quantity,
      @JsonKey(includeIfNull: false) final String? condition,
      @JsonKey(includeIfNull: false) final String? language,
      @JsonKey(name: 'is_foil') final bool isFoil,
      @JsonKey(name: 'is_sideboard') final bool isSideboard,
      @JsonKey(name: 'location_id') final String? locationId,
      @JsonKey(name: 'deck_id')
      final String? deckId}) = _$AddLibraryItemRequestImpl;

  factory _AddLibraryItemRequest.fromJson(Map<String, dynamic> json) =
      _$AddLibraryItemRequestImpl.fromJson;

  @override
  @JsonKey(name: 'catalog_card_id')
  String get catalogCardId;
  @override
  int get quantity;
  @override
  @JsonKey(includeIfNull: false)
  String? get condition;
  @override
  @JsonKey(includeIfNull: false)
  String? get language;
  @override
  @JsonKey(name: 'is_foil')
  bool get isFoil;
  @override
  @JsonKey(name: 'is_sideboard')
  bool get isSideboard;
  @override
  @JsonKey(name: 'location_id')
  String? get locationId;
  @override
  @JsonKey(name: 'deck_id')
  String? get deckId;

  /// Create a copy of AddLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddLibraryItemRequestImplCopyWith<_$AddLibraryItemRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UpdateLibraryItemRequest _$UpdateLibraryItemRequestFromJson(
    Map<String, dynamic> json) {
  return _UpdateLibraryItemRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateLibraryItemRequest {
  int? get quantity => throw _privateConstructorUsedError;
  String? get condition => throw _privateConstructorUsedError;
  String? get language => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_foil')
  bool? get isFoil => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_sideboard')
  bool? get isSideboard => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_id')
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_id')
  String? get deckId => throw _privateConstructorUsedError;
  @JsonKey(name: 'catalog_card_id')
  String? get catalogCardId => throw _privateConstructorUsedError;

  /// Serializes this UpdateLibraryItemRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateLibraryItemRequestCopyWith<UpdateLibraryItemRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateLibraryItemRequestCopyWith<$Res> {
  factory $UpdateLibraryItemRequestCopyWith(UpdateLibraryItemRequest value,
          $Res Function(UpdateLibraryItemRequest) then) =
      _$UpdateLibraryItemRequestCopyWithImpl<$Res, UpdateLibraryItemRequest>;
  @useResult
  $Res call(
      {int? quantity,
      String? condition,
      String? language,
      @JsonKey(name: 'is_foil') bool? isFoil,
      @JsonKey(name: 'is_sideboard') bool? isSideboard,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'deck_id') String? deckId,
      @JsonKey(name: 'catalog_card_id') String? catalogCardId});
}

/// @nodoc
class _$UpdateLibraryItemRequestCopyWithImpl<$Res,
        $Val extends UpdateLibraryItemRequest>
    implements $UpdateLibraryItemRequestCopyWith<$Res> {
  _$UpdateLibraryItemRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = freezed,
    Object? condition = freezed,
    Object? language = freezed,
    Object? isFoil = freezed,
    Object? isSideboard = freezed,
    Object? locationId = freezed,
    Object? deckId = freezed,
    Object? catalogCardId = freezed,
  }) {
    return _then(_value.copyWith(
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int?,
      condition: freezed == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String?,
      language: freezed == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String?,
      isFoil: freezed == isFoil
          ? _value.isFoil
          : isFoil // ignore: cast_nullable_to_non_nullable
              as bool?,
      isSideboard: freezed == isSideboard
          ? _value.isSideboard
          : isSideboard // ignore: cast_nullable_to_non_nullable
              as bool?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      deckId: freezed == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String?,
      catalogCardId: freezed == catalogCardId
          ? _value.catalogCardId
          : catalogCardId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateLibraryItemRequestImplCopyWith<$Res>
    implements $UpdateLibraryItemRequestCopyWith<$Res> {
  factory _$$UpdateLibraryItemRequestImplCopyWith(
          _$UpdateLibraryItemRequestImpl value,
          $Res Function(_$UpdateLibraryItemRequestImpl) then) =
      __$$UpdateLibraryItemRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? quantity,
      String? condition,
      String? language,
      @JsonKey(name: 'is_foil') bool? isFoil,
      @JsonKey(name: 'is_sideboard') bool? isSideboard,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'deck_id') String? deckId,
      @JsonKey(name: 'catalog_card_id') String? catalogCardId});
}

/// @nodoc
class __$$UpdateLibraryItemRequestImplCopyWithImpl<$Res>
    extends _$UpdateLibraryItemRequestCopyWithImpl<$Res,
        _$UpdateLibraryItemRequestImpl>
    implements _$$UpdateLibraryItemRequestImplCopyWith<$Res> {
  __$$UpdateLibraryItemRequestImplCopyWithImpl(
      _$UpdateLibraryItemRequestImpl _value,
      $Res Function(_$UpdateLibraryItemRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = freezed,
    Object? condition = freezed,
    Object? language = freezed,
    Object? isFoil = freezed,
    Object? isSideboard = freezed,
    Object? locationId = freezed,
    Object? deckId = freezed,
    Object? catalogCardId = freezed,
  }) {
    return _then(_$UpdateLibraryItemRequestImpl(
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int?,
      condition: freezed == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String?,
      language: freezed == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String?,
      isFoil: freezed == isFoil
          ? _value.isFoil
          : isFoil // ignore: cast_nullable_to_non_nullable
              as bool?,
      isSideboard: freezed == isSideboard
          ? _value.isSideboard
          : isSideboard // ignore: cast_nullable_to_non_nullable
              as bool?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      deckId: freezed == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String?,
      catalogCardId: freezed == catalogCardId
          ? _value.catalogCardId
          : catalogCardId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateLibraryItemRequestImpl implements _UpdateLibraryItemRequest {
  const _$UpdateLibraryItemRequestImpl(
      {this.quantity,
      this.condition,
      this.language,
      @JsonKey(name: 'is_foil') this.isFoil,
      @JsonKey(name: 'is_sideboard') this.isSideboard,
      @JsonKey(name: 'location_id') this.locationId,
      @JsonKey(name: 'deck_id') this.deckId,
      @JsonKey(name: 'catalog_card_id') this.catalogCardId});

  factory _$UpdateLibraryItemRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateLibraryItemRequestImplFromJson(json);

  @override
  final int? quantity;
  @override
  final String? condition;
  @override
  final String? language;
  @override
  @JsonKey(name: 'is_foil')
  final bool? isFoil;
  @override
  @JsonKey(name: 'is_sideboard')
  final bool? isSideboard;
  @override
  @JsonKey(name: 'location_id')
  final String? locationId;
  @override
  @JsonKey(name: 'deck_id')
  final String? deckId;
  @override
  @JsonKey(name: 'catalog_card_id')
  final String? catalogCardId;

  @override
  String toString() {
    return 'UpdateLibraryItemRequest(quantity: $quantity, condition: $condition, language: $language, isFoil: $isFoil, isSideboard: $isSideboard, locationId: $locationId, deckId: $deckId, catalogCardId: $catalogCardId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateLibraryItemRequestImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.isFoil, isFoil) || other.isFoil == isFoil) &&
            (identical(other.isSideboard, isSideboard) ||
                other.isSideboard == isSideboard) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.catalogCardId, catalogCardId) ||
                other.catalogCardId == catalogCardId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, quantity, condition, language,
      isFoil, isSideboard, locationId, deckId, catalogCardId);

  /// Create a copy of UpdateLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateLibraryItemRequestImplCopyWith<_$UpdateLibraryItemRequestImpl>
      get copyWith => __$$UpdateLibraryItemRequestImplCopyWithImpl<
          _$UpdateLibraryItemRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateLibraryItemRequestImplToJson(
      this,
    );
  }
}

abstract class _UpdateLibraryItemRequest implements UpdateLibraryItemRequest {
  const factory _UpdateLibraryItemRequest(
          {final int? quantity,
          final String? condition,
          final String? language,
          @JsonKey(name: 'is_foil') final bool? isFoil,
          @JsonKey(name: 'is_sideboard') final bool? isSideboard,
          @JsonKey(name: 'location_id') final String? locationId,
          @JsonKey(name: 'deck_id') final String? deckId,
          @JsonKey(name: 'catalog_card_id') final String? catalogCardId}) =
      _$UpdateLibraryItemRequestImpl;

  factory _UpdateLibraryItemRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateLibraryItemRequestImpl.fromJson;

  @override
  int? get quantity;
  @override
  String? get condition;
  @override
  String? get language;
  @override
  @JsonKey(name: 'is_foil')
  bool? get isFoil;
  @override
  @JsonKey(name: 'is_sideboard')
  bool? get isSideboard;
  @override
  @JsonKey(name: 'location_id')
  String? get locationId;
  @override
  @JsonKey(name: 'deck_id')
  String? get deckId;
  @override
  @JsonKey(name: 'catalog_card_id')
  String? get catalogCardId;

  /// Create a copy of UpdateLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateLibraryItemRequestImplCopyWith<_$UpdateLibraryItemRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Location _$LocationFromJson(Map<String, dynamic> json) {
  return _Location.fromJson(json);
}

/// @nodoc
mixin _$Location {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_type')
  LocationType get locationType => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'item_count')
  int get itemCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Location to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationCopyWith<Location> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationCopyWith<$Res> {
  factory $LocationCopyWith(Location value, $Res Function(Location) then) =
      _$LocationCopyWithImpl<$Res, Location>;
  @useResult
  $Res call(
      {String id,
      String name,
      @JsonKey(name: 'location_type') LocationType locationType,
      String? description,
      @JsonKey(name: 'item_count') int itemCount,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt});
}

/// @nodoc
class _$LocationCopyWithImpl<$Res, $Val extends Location>
    implements $LocationCopyWith<$Res> {
  _$LocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? locationType = null,
    Object? description = freezed,
    Object? itemCount = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      locationType: null == locationType
          ? _value.locationType
          : locationType // ignore: cast_nullable_to_non_nullable
              as LocationType,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      itemCount: null == itemCount
          ? _value.itemCount
          : itemCount // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocationImplCopyWith<$Res>
    implements $LocationCopyWith<$Res> {
  factory _$$LocationImplCopyWith(
          _$LocationImpl value, $Res Function(_$LocationImpl) then) =
      __$$LocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      @JsonKey(name: 'location_type') LocationType locationType,
      String? description,
      @JsonKey(name: 'item_count') int itemCount,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt});
}

/// @nodoc
class __$$LocationImplCopyWithImpl<$Res>
    extends _$LocationCopyWithImpl<$Res, _$LocationImpl>
    implements _$$LocationImplCopyWith<$Res> {
  __$$LocationImplCopyWithImpl(
      _$LocationImpl _value, $Res Function(_$LocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? locationType = null,
    Object? description = freezed,
    Object? itemCount = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$LocationImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      locationType: null == locationType
          ? _value.locationType
          : locationType // ignore: cast_nullable_to_non_nullable
              as LocationType,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      itemCount: null == itemCount
          ? _value.itemCount
          : itemCount // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationImpl implements _Location {
  const _$LocationImpl(
      {required this.id,
      required this.name,
      @JsonKey(name: 'location_type') required this.locationType,
      this.description,
      @JsonKey(name: 'item_count') this.itemCount = 0,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$LocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'location_type')
  final LocationType locationType;
  @override
  final String? description;
  @override
  @JsonKey(name: 'item_count')
  final int itemCount;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String updatedAt;

  @override
  String toString() {
    return 'Location(id: $id, name: $name, locationType: $locationType, description: $description, itemCount: $itemCount, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.locationType, locationType) ||
                other.locationType == locationType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, locationType,
      description, itemCount, createdAt, updatedAt);

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationImplCopyWith<_$LocationImpl> get copyWith =>
      __$$LocationImplCopyWithImpl<_$LocationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationImplToJson(
      this,
    );
  }
}

abstract class _Location implements Location {
  const factory _Location(
      {required final String id,
      required final String name,
      @JsonKey(name: 'location_type') required final LocationType locationType,
      final String? description,
      @JsonKey(name: 'item_count') final int itemCount,
      @JsonKey(name: 'created_at') required final String createdAt,
      @JsonKey(name: 'updated_at')
      required final String updatedAt}) = _$LocationImpl;

  factory _Location.fromJson(Map<String, dynamic> json) =
      _$LocationImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'location_type')
  LocationType get locationType;
  @override
  String? get description;
  @override
  @JsonKey(name: 'item_count')
  int get itemCount;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String get updatedAt;

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationImplCopyWith<_$LocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LibraryStats _$LibraryStatsFromJson(Map<String, dynamic> json) {
  return _LibraryStats.fromJson(json);
}

/// @nodoc
mixin _$LibraryStats {
  @JsonKey(name: 'total_items')
  int get totalItems => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_cards')
  int get totalCards => throw _privateConstructorUsedError;
  @JsonKey(name: 'foil_items')
  int get foilItems => throw _privateConstructorUsedError;

  /// Serializes this LibraryStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LibraryStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LibraryStatsCopyWith<LibraryStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LibraryStatsCopyWith<$Res> {
  factory $LibraryStatsCopyWith(
          LibraryStats value, $Res Function(LibraryStats) then) =
      _$LibraryStatsCopyWithImpl<$Res, LibraryStats>;
  @useResult
  $Res call(
      {@JsonKey(name: 'total_items') int totalItems,
      @JsonKey(name: 'total_cards') int totalCards,
      @JsonKey(name: 'foil_items') int foilItems});
}

/// @nodoc
class _$LibraryStatsCopyWithImpl<$Res, $Val extends LibraryStats>
    implements $LibraryStatsCopyWith<$Res> {
  _$LibraryStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LibraryStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? totalCards = null,
    Object? foilItems = null,
  }) {
    return _then(_value.copyWith(
      totalItems: null == totalItems
          ? _value.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int,
      totalCards: null == totalCards
          ? _value.totalCards
          : totalCards // ignore: cast_nullable_to_non_nullable
              as int,
      foilItems: null == foilItems
          ? _value.foilItems
          : foilItems // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LibraryStatsImplCopyWith<$Res>
    implements $LibraryStatsCopyWith<$Res> {
  factory _$$LibraryStatsImplCopyWith(
          _$LibraryStatsImpl value, $Res Function(_$LibraryStatsImpl) then) =
      __$$LibraryStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'total_items') int totalItems,
      @JsonKey(name: 'total_cards') int totalCards,
      @JsonKey(name: 'foil_items') int foilItems});
}

/// @nodoc
class __$$LibraryStatsImplCopyWithImpl<$Res>
    extends _$LibraryStatsCopyWithImpl<$Res, _$LibraryStatsImpl>
    implements _$$LibraryStatsImplCopyWith<$Res> {
  __$$LibraryStatsImplCopyWithImpl(
      _$LibraryStatsImpl _value, $Res Function(_$LibraryStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of LibraryStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? totalCards = null,
    Object? foilItems = null,
  }) {
    return _then(_$LibraryStatsImpl(
      totalItems: null == totalItems
          ? _value.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int,
      totalCards: null == totalCards
          ? _value.totalCards
          : totalCards // ignore: cast_nullable_to_non_nullable
              as int,
      foilItems: null == foilItems
          ? _value.foilItems
          : foilItems // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LibraryStatsImpl implements _LibraryStats {
  const _$LibraryStatsImpl(
      {@JsonKey(name: 'total_items') required this.totalItems,
      @JsonKey(name: 'total_cards') required this.totalCards,
      @JsonKey(name: 'foil_items') required this.foilItems});

  factory _$LibraryStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$LibraryStatsImplFromJson(json);

  @override
  @JsonKey(name: 'total_items')
  final int totalItems;
  @override
  @JsonKey(name: 'total_cards')
  final int totalCards;
  @override
  @JsonKey(name: 'foil_items')
  final int foilItems;

  @override
  String toString() {
    return 'LibraryStats(totalItems: $totalItems, totalCards: $totalCards, foilItems: $foilItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LibraryStatsImpl &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.totalCards, totalCards) ||
                other.totalCards == totalCards) &&
            (identical(other.foilItems, foilItems) ||
                other.foilItems == foilItems));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, totalItems, totalCards, foilItems);

  /// Create a copy of LibraryStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LibraryStatsImplCopyWith<_$LibraryStatsImpl> get copyWith =>
      __$$LibraryStatsImplCopyWithImpl<_$LibraryStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LibraryStatsImplToJson(
      this,
    );
  }
}

abstract class _LibraryStats implements LibraryStats {
  const factory _LibraryStats(
          {@JsonKey(name: 'total_items') required final int totalItems,
          @JsonKey(name: 'total_cards') required final int totalCards,
          @JsonKey(name: 'foil_items') required final int foilItems}) =
      _$LibraryStatsImpl;

  factory _LibraryStats.fromJson(Map<String, dynamic> json) =
      _$LibraryStatsImpl.fromJson;

  @override
  @JsonKey(name: 'total_items')
  int get totalItems;
  @override
  @JsonKey(name: 'total_cards')
  int get totalCards;
  @override
  @JsonKey(name: 'foil_items')
  int get foilItems;

  /// Create a copy of LibraryStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LibraryStatsImplCopyWith<_$LibraryStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

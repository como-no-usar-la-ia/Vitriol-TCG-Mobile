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
  String get catalogCardId => throw _privateConstructorUsedError;
  String get cardName => throw _privateConstructorUsedError;
  String? get imageUri => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  String? get condition => throw _privateConstructorUsedError;
  String? get language => throw _privateConstructorUsedError;
  bool get isFoil => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  String? get locationName => throw _privateConstructorUsedError;
  String? get deckId => throw _privateConstructorUsedError;
  String? get deckName => throw _privateConstructorUsedError;
  String? get deckLocationName => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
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
      String catalogCardId,
      String cardName,
      String? imageUri,
      int quantity,
      String? condition,
      String? language,
      bool isFoil,
      String? locationId,
      String? locationName,
      String? deckId,
      String? deckName,
      String? deckLocationName,
      String createdAt,
      String updatedAt});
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
      String catalogCardId,
      String cardName,
      String? imageUri,
      int quantity,
      String? condition,
      String? language,
      bool isFoil,
      String? locationId,
      String? locationName,
      String? deckId,
      String? deckName,
      String? deckLocationName,
      String createdAt,
      String updatedAt});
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
      required this.catalogCardId,
      required this.cardName,
      this.imageUri,
      required this.quantity,
      this.condition,
      this.language,
      required this.isFoil,
      this.locationId,
      this.locationName,
      this.deckId,
      this.deckName,
      this.deckLocationName,
      required this.createdAt,
      required this.updatedAt});

  factory _$LibraryItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$LibraryItemImplFromJson(json);

  @override
  final String id;
  @override
  final String catalogCardId;
  @override
  final String cardName;
  @override
  final String? imageUri;
  @override
  final int quantity;
  @override
  final String? condition;
  @override
  final String? language;
  @override
  final bool isFoil;
  @override
  final String? locationId;
  @override
  final String? locationName;
  @override
  final String? deckId;
  @override
  final String? deckName;
  @override
  final String? deckLocationName;
  @override
  final String createdAt;
  @override
  final String updatedAt;

  @override
  String toString() {
    return 'LibraryItem(id: $id, catalogCardId: $catalogCardId, cardName: $cardName, imageUri: $imageUri, quantity: $quantity, condition: $condition, language: $language, isFoil: $isFoil, locationId: $locationId, locationName: $locationName, deckId: $deckId, deckName: $deckName, deckLocationName: $deckLocationName, createdAt: $createdAt, updatedAt: $updatedAt)';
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
      required final String catalogCardId,
      required final String cardName,
      final String? imageUri,
      required final int quantity,
      final String? condition,
      final String? language,
      required final bool isFoil,
      final String? locationId,
      final String? locationName,
      final String? deckId,
      final String? deckName,
      final String? deckLocationName,
      required final String createdAt,
      required final String updatedAt}) = _$LibraryItemImpl;

  factory _LibraryItem.fromJson(Map<String, dynamic> json) =
      _$LibraryItemImpl.fromJson;

  @override
  String get id;
  @override
  String get catalogCardId;
  @override
  String get cardName;
  @override
  String? get imageUri;
  @override
  int get quantity;
  @override
  String? get condition;
  @override
  String? get language;
  @override
  bool get isFoil;
  @override
  String? get locationId;
  @override
  String? get locationName;
  @override
  String? get deckId;
  @override
  String? get deckName;
  @override
  String? get deckLocationName;
  @override
  String get createdAt;
  @override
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
  String get catalogCardId => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  String? get condition => throw _privateConstructorUsedError;
  String? get language => throw _privateConstructorUsedError;
  bool get isFoil => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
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
      {String catalogCardId,
      int quantity,
      String? condition,
      String? language,
      bool isFoil,
      String? locationId,
      String? deckId});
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
      {String catalogCardId,
      int quantity,
      String? condition,
      String? language,
      bool isFoil,
      String? locationId,
      String? deckId});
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
      {required this.catalogCardId,
      required this.quantity,
      this.condition,
      this.language,
      this.isFoil = false,
      this.locationId,
      this.deckId});

  factory _$AddLibraryItemRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddLibraryItemRequestImplFromJson(json);

  @override
  final String catalogCardId;
  @override
  final int quantity;
  @override
  final String? condition;
  @override
  final String? language;
  @override
  @JsonKey()
  final bool isFoil;
  @override
  final String? locationId;
  @override
  final String? deckId;

  @override
  String toString() {
    return 'AddLibraryItemRequest(catalogCardId: $catalogCardId, quantity: $quantity, condition: $condition, language: $language, isFoil: $isFoil, locationId: $locationId, deckId: $deckId)';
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
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.deckId, deckId) || other.deckId == deckId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, catalogCardId, quantity,
      condition, language, isFoil, locationId, deckId);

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
      {required final String catalogCardId,
      required final int quantity,
      final String? condition,
      final String? language,
      final bool isFoil,
      final String? locationId,
      final String? deckId}) = _$AddLibraryItemRequestImpl;

  factory _AddLibraryItemRequest.fromJson(Map<String, dynamic> json) =
      _$AddLibraryItemRequestImpl.fromJson;

  @override
  String get catalogCardId;
  @override
  int get quantity;
  @override
  String? get condition;
  @override
  String? get language;
  @override
  bool get isFoil;
  @override
  String? get locationId;
  @override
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
  bool? get isFoil => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  String? get deckId => throw _privateConstructorUsedError;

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
      bool? isFoil,
      String? locationId,
      String? deckId});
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
    Object? locationId = freezed,
    Object? deckId = freezed,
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
      bool? isFoil,
      String? locationId,
      String? deckId});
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
    Object? locationId = freezed,
    Object? deckId = freezed,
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
class _$UpdateLibraryItemRequestImpl implements _UpdateLibraryItemRequest {
  const _$UpdateLibraryItemRequestImpl(
      {this.quantity,
      this.condition,
      this.language,
      this.isFoil,
      this.locationId,
      this.deckId});

  factory _$UpdateLibraryItemRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateLibraryItemRequestImplFromJson(json);

  @override
  final int? quantity;
  @override
  final String? condition;
  @override
  final String? language;
  @override
  final bool? isFoil;
  @override
  final String? locationId;
  @override
  final String? deckId;

  @override
  String toString() {
    return 'UpdateLibraryItemRequest(quantity: $quantity, condition: $condition, language: $language, isFoil: $isFoil, locationId: $locationId, deckId: $deckId)';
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
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.deckId, deckId) || other.deckId == deckId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, quantity, condition, language, isFoil, locationId, deckId);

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
      final bool? isFoil,
      final String? locationId,
      final String? deckId}) = _$UpdateLibraryItemRequestImpl;

  factory _UpdateLibraryItemRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateLibraryItemRequestImpl.fromJson;

  @override
  int? get quantity;
  @override
  String? get condition;
  @override
  String? get language;
  @override
  bool? get isFoil;
  @override
  String? get locationId;
  @override
  String? get deckId;

  /// Create a copy of UpdateLibraryItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateLibraryItemRequestImplCopyWith<_$UpdateLibraryItemRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

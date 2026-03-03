// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SemanticSearchResult _$SemanticSearchResultFromJson(Map<String, dynamic> json) {
  return _SemanticSearchResult.fromJson(json);
}

/// @nodoc
mixin _$SemanticSearchResult {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'canonical_name')
  String get canonicalName => throw _privateConstructorUsedError;
  @JsonKey(name: 'set_code')
  String? get setCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'collector_number')
  String? get collectorNumber => throw _privateConstructorUsedError;
  String? get rarity => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_line')
  String? get typeLine => throw _privateConstructorUsedError;
  @JsonKey(name: 'mana_cost')
  String? get manaCost => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_uri')
  String? get imageUri => throw _privateConstructorUsedError;
  double get similarity => throw _privateConstructorUsedError;

  /// Serializes this SemanticSearchResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SemanticSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SemanticSearchResultCopyWith<SemanticSearchResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SemanticSearchResultCopyWith<$Res> {
  factory $SemanticSearchResultCopyWith(SemanticSearchResult value,
          $Res Function(SemanticSearchResult) then) =
      _$SemanticSearchResultCopyWithImpl<$Res, SemanticSearchResult>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'canonical_name') String canonicalName,
      @JsonKey(name: 'set_code') String? setCode,
      @JsonKey(name: 'collector_number') String? collectorNumber,
      String? rarity,
      @JsonKey(name: 'type_line') String? typeLine,
      @JsonKey(name: 'mana_cost') String? manaCost,
      @JsonKey(name: 'image_uri') String? imageUri,
      double similarity});
}

/// @nodoc
class _$SemanticSearchResultCopyWithImpl<$Res,
        $Val extends SemanticSearchResult>
    implements $SemanticSearchResultCopyWith<$Res> {
  _$SemanticSearchResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SemanticSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? canonicalName = null,
    Object? setCode = freezed,
    Object? collectorNumber = freezed,
    Object? rarity = freezed,
    Object? typeLine = freezed,
    Object? manaCost = freezed,
    Object? imageUri = freezed,
    Object? similarity = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      canonicalName: null == canonicalName
          ? _value.canonicalName
          : canonicalName // ignore: cast_nullable_to_non_nullable
              as String,
      setCode: freezed == setCode
          ? _value.setCode
          : setCode // ignore: cast_nullable_to_non_nullable
              as String?,
      collectorNumber: freezed == collectorNumber
          ? _value.collectorNumber
          : collectorNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      rarity: freezed == rarity
          ? _value.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String?,
      typeLine: freezed == typeLine
          ? _value.typeLine
          : typeLine // ignore: cast_nullable_to_non_nullable
              as String?,
      manaCost: freezed == manaCost
          ? _value.manaCost
          : manaCost // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
      similarity: null == similarity
          ? _value.similarity
          : similarity // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SemanticSearchResultImplCopyWith<$Res>
    implements $SemanticSearchResultCopyWith<$Res> {
  factory _$$SemanticSearchResultImplCopyWith(_$SemanticSearchResultImpl value,
          $Res Function(_$SemanticSearchResultImpl) then) =
      __$$SemanticSearchResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'canonical_name') String canonicalName,
      @JsonKey(name: 'set_code') String? setCode,
      @JsonKey(name: 'collector_number') String? collectorNumber,
      String? rarity,
      @JsonKey(name: 'type_line') String? typeLine,
      @JsonKey(name: 'mana_cost') String? manaCost,
      @JsonKey(name: 'image_uri') String? imageUri,
      double similarity});
}

/// @nodoc
class __$$SemanticSearchResultImplCopyWithImpl<$Res>
    extends _$SemanticSearchResultCopyWithImpl<$Res, _$SemanticSearchResultImpl>
    implements _$$SemanticSearchResultImplCopyWith<$Res> {
  __$$SemanticSearchResultImplCopyWithImpl(_$SemanticSearchResultImpl _value,
      $Res Function(_$SemanticSearchResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of SemanticSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? canonicalName = null,
    Object? setCode = freezed,
    Object? collectorNumber = freezed,
    Object? rarity = freezed,
    Object? typeLine = freezed,
    Object? manaCost = freezed,
    Object? imageUri = freezed,
    Object? similarity = null,
  }) {
    return _then(_$SemanticSearchResultImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      canonicalName: null == canonicalName
          ? _value.canonicalName
          : canonicalName // ignore: cast_nullable_to_non_nullable
              as String,
      setCode: freezed == setCode
          ? _value.setCode
          : setCode // ignore: cast_nullable_to_non_nullable
              as String?,
      collectorNumber: freezed == collectorNumber
          ? _value.collectorNumber
          : collectorNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      rarity: freezed == rarity
          ? _value.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String?,
      typeLine: freezed == typeLine
          ? _value.typeLine
          : typeLine // ignore: cast_nullable_to_non_nullable
              as String?,
      manaCost: freezed == manaCost
          ? _value.manaCost
          : manaCost // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
      similarity: null == similarity
          ? _value.similarity
          : similarity // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SemanticSearchResultImpl implements _SemanticSearchResult {
  const _$SemanticSearchResultImpl(
      {required this.id,
      @JsonKey(name: 'canonical_name') required this.canonicalName,
      @JsonKey(name: 'set_code') this.setCode,
      @JsonKey(name: 'collector_number') this.collectorNumber,
      this.rarity,
      @JsonKey(name: 'type_line') this.typeLine,
      @JsonKey(name: 'mana_cost') this.manaCost,
      @JsonKey(name: 'image_uri') this.imageUri,
      required this.similarity});

  factory _$SemanticSearchResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SemanticSearchResultImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'canonical_name')
  final String canonicalName;
  @override
  @JsonKey(name: 'set_code')
  final String? setCode;
  @override
  @JsonKey(name: 'collector_number')
  final String? collectorNumber;
  @override
  final String? rarity;
  @override
  @JsonKey(name: 'type_line')
  final String? typeLine;
  @override
  @JsonKey(name: 'mana_cost')
  final String? manaCost;
  @override
  @JsonKey(name: 'image_uri')
  final String? imageUri;
  @override
  final double similarity;

  @override
  String toString() {
    return 'SemanticSearchResult(id: $id, canonicalName: $canonicalName, setCode: $setCode, collectorNumber: $collectorNumber, rarity: $rarity, typeLine: $typeLine, manaCost: $manaCost, imageUri: $imageUri, similarity: $similarity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SemanticSearchResultImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.canonicalName, canonicalName) ||
                other.canonicalName == canonicalName) &&
            (identical(other.setCode, setCode) || other.setCode == setCode) &&
            (identical(other.collectorNumber, collectorNumber) ||
                other.collectorNumber == collectorNumber) &&
            (identical(other.rarity, rarity) || other.rarity == rarity) &&
            (identical(other.typeLine, typeLine) ||
                other.typeLine == typeLine) &&
            (identical(other.manaCost, manaCost) ||
                other.manaCost == manaCost) &&
            (identical(other.imageUri, imageUri) ||
                other.imageUri == imageUri) &&
            (identical(other.similarity, similarity) ||
                other.similarity == similarity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, canonicalName, setCode,
      collectorNumber, rarity, typeLine, manaCost, imageUri, similarity);

  /// Create a copy of SemanticSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SemanticSearchResultImplCopyWith<_$SemanticSearchResultImpl>
      get copyWith =>
          __$$SemanticSearchResultImplCopyWithImpl<_$SemanticSearchResultImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SemanticSearchResultImplToJson(
      this,
    );
  }
}

abstract class _SemanticSearchResult implements SemanticSearchResult {
  const factory _SemanticSearchResult(
      {required final String id,
      @JsonKey(name: 'canonical_name') required final String canonicalName,
      @JsonKey(name: 'set_code') final String? setCode,
      @JsonKey(name: 'collector_number') final String? collectorNumber,
      final String? rarity,
      @JsonKey(name: 'type_line') final String? typeLine,
      @JsonKey(name: 'mana_cost') final String? manaCost,
      @JsonKey(name: 'image_uri') final String? imageUri,
      required final double similarity}) = _$SemanticSearchResultImpl;

  factory _SemanticSearchResult.fromJson(Map<String, dynamic> json) =
      _$SemanticSearchResultImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'canonical_name')
  String get canonicalName;
  @override
  @JsonKey(name: 'set_code')
  String? get setCode;
  @override
  @JsonKey(name: 'collector_number')
  String? get collectorNumber;
  @override
  String? get rarity;
  @override
  @JsonKey(name: 'type_line')
  String? get typeLine;
  @override
  @JsonKey(name: 'mana_cost')
  String? get manaCost;
  @override
  @JsonKey(name: 'image_uri')
  String? get imageUri;
  @override
  double get similarity;

  /// Create a copy of SemanticSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SemanticSearchResultImplCopyWith<_$SemanticSearchResultImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SemanticSearchResponse _$SemanticSearchResponseFromJson(
    Map<String, dynamic> json) {
  return _SemanticSearchResponse.fromJson(json);
}

/// @nodoc
mixin _$SemanticSearchResponse {
  String get query => throw _privateConstructorUsedError;
  List<SemanticSearchResult> get results => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  /// Serializes this SemanticSearchResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SemanticSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SemanticSearchResponseCopyWith<SemanticSearchResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SemanticSearchResponseCopyWith<$Res> {
  factory $SemanticSearchResponseCopyWith(SemanticSearchResponse value,
          $Res Function(SemanticSearchResponse) then) =
      _$SemanticSearchResponseCopyWithImpl<$Res, SemanticSearchResponse>;
  @useResult
  $Res call({String query, List<SemanticSearchResult> results, int total});
}

/// @nodoc
class _$SemanticSearchResponseCopyWithImpl<$Res,
        $Val extends SemanticSearchResponse>
    implements $SemanticSearchResponseCopyWith<$Res> {
  _$SemanticSearchResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SemanticSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? results = null,
    Object? total = null,
  }) {
    return _then(_value.copyWith(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      results: null == results
          ? _value.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<SemanticSearchResult>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SemanticSearchResponseImplCopyWith<$Res>
    implements $SemanticSearchResponseCopyWith<$Res> {
  factory _$$SemanticSearchResponseImplCopyWith(
          _$SemanticSearchResponseImpl value,
          $Res Function(_$SemanticSearchResponseImpl) then) =
      __$$SemanticSearchResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String query, List<SemanticSearchResult> results, int total});
}

/// @nodoc
class __$$SemanticSearchResponseImplCopyWithImpl<$Res>
    extends _$SemanticSearchResponseCopyWithImpl<$Res,
        _$SemanticSearchResponseImpl>
    implements _$$SemanticSearchResponseImplCopyWith<$Res> {
  __$$SemanticSearchResponseImplCopyWithImpl(
      _$SemanticSearchResponseImpl _value,
      $Res Function(_$SemanticSearchResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SemanticSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? results = null,
    Object? total = null,
  }) {
    return _then(_$SemanticSearchResponseImpl(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      results: null == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<SemanticSearchResult>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SemanticSearchResponseImpl implements _SemanticSearchResponse {
  const _$SemanticSearchResponseImpl(
      {required this.query,
      required final List<SemanticSearchResult> results,
      required this.total})
      : _results = results;

  factory _$SemanticSearchResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SemanticSearchResponseImplFromJson(json);

  @override
  final String query;
  final List<SemanticSearchResult> _results;
  @override
  List<SemanticSearchResult> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  final int total;

  @override
  String toString() {
    return 'SemanticSearchResponse(query: $query, results: $results, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SemanticSearchResponseImpl &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality().equals(other._results, _results) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, query, const DeepCollectionEquality().hash(_results), total);

  /// Create a copy of SemanticSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SemanticSearchResponseImplCopyWith<_$SemanticSearchResponseImpl>
      get copyWith => __$$SemanticSearchResponseImplCopyWithImpl<
          _$SemanticSearchResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SemanticSearchResponseImplToJson(
      this,
    );
  }
}

abstract class _SemanticSearchResponse implements SemanticSearchResponse {
  const factory _SemanticSearchResponse(
      {required final String query,
      required final List<SemanticSearchResult> results,
      required final int total}) = _$SemanticSearchResponseImpl;

  factory _SemanticSearchResponse.fromJson(Map<String, dynamic> json) =
      _$SemanticSearchResponseImpl.fromJson;

  @override
  String get query;
  @override
  List<SemanticSearchResult> get results;
  @override
  int get total;

  /// Create a copy of SemanticSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SemanticSearchResponseImplCopyWith<_$SemanticSearchResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CardSearchResult _$CardSearchResultFromJson(Map<String, dynamic> json) {
  return _CardSearchResult.fromJson(json);
}

/// @nodoc
mixin _$CardSearchResult {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'print_count')
  int get printCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'representative_id')
  String get representativeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'representative_set')
  String? get representativeSet => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_uri')
  String? get imageUri => throw _privateConstructorUsedError;

  /// Serializes this CardSearchResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CardSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CardSearchResultCopyWith<CardSearchResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CardSearchResultCopyWith<$Res> {
  factory $CardSearchResultCopyWith(
          CardSearchResult value, $Res Function(CardSearchResult) then) =
      _$CardSearchResultCopyWithImpl<$Res, CardSearchResult>;
  @useResult
  $Res call(
      {String name,
      @JsonKey(name: 'print_count') int printCount,
      @JsonKey(name: 'representative_id') String representativeId,
      @JsonKey(name: 'representative_set') String? representativeSet,
      @JsonKey(name: 'image_uri') String? imageUri});
}

/// @nodoc
class _$CardSearchResultCopyWithImpl<$Res, $Val extends CardSearchResult>
    implements $CardSearchResultCopyWith<$Res> {
  _$CardSearchResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CardSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? printCount = null,
    Object? representativeId = null,
    Object? representativeSet = freezed,
    Object? imageUri = freezed,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      printCount: null == printCount
          ? _value.printCount
          : printCount // ignore: cast_nullable_to_non_nullable
              as int,
      representativeId: null == representativeId
          ? _value.representativeId
          : representativeId // ignore: cast_nullable_to_non_nullable
              as String,
      representativeSet: freezed == representativeSet
          ? _value.representativeSet
          : representativeSet // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CardSearchResultImplCopyWith<$Res>
    implements $CardSearchResultCopyWith<$Res> {
  factory _$$CardSearchResultImplCopyWith(_$CardSearchResultImpl value,
          $Res Function(_$CardSearchResultImpl) then) =
      __$$CardSearchResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      @JsonKey(name: 'print_count') int printCount,
      @JsonKey(name: 'representative_id') String representativeId,
      @JsonKey(name: 'representative_set') String? representativeSet,
      @JsonKey(name: 'image_uri') String? imageUri});
}

/// @nodoc
class __$$CardSearchResultImplCopyWithImpl<$Res>
    extends _$CardSearchResultCopyWithImpl<$Res, _$CardSearchResultImpl>
    implements _$$CardSearchResultImplCopyWith<$Res> {
  __$$CardSearchResultImplCopyWithImpl(_$CardSearchResultImpl _value,
      $Res Function(_$CardSearchResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of CardSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? printCount = null,
    Object? representativeId = null,
    Object? representativeSet = freezed,
    Object? imageUri = freezed,
  }) {
    return _then(_$CardSearchResultImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      printCount: null == printCount
          ? _value.printCount
          : printCount // ignore: cast_nullable_to_non_nullable
              as int,
      representativeId: null == representativeId
          ? _value.representativeId
          : representativeId // ignore: cast_nullable_to_non_nullable
              as String,
      representativeSet: freezed == representativeSet
          ? _value.representativeSet
          : representativeSet // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CardSearchResultImpl implements _CardSearchResult {
  const _$CardSearchResultImpl(
      {required this.name,
      @JsonKey(name: 'print_count') required this.printCount,
      @JsonKey(name: 'representative_id') required this.representativeId,
      @JsonKey(name: 'representative_set') this.representativeSet,
      @JsonKey(name: 'image_uri') this.imageUri});

  factory _$CardSearchResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$CardSearchResultImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'print_count')
  final int printCount;
  @override
  @JsonKey(name: 'representative_id')
  final String representativeId;
  @override
  @JsonKey(name: 'representative_set')
  final String? representativeSet;
  @override
  @JsonKey(name: 'image_uri')
  final String? imageUri;

  @override
  String toString() {
    return 'CardSearchResult(name: $name, printCount: $printCount, representativeId: $representativeId, representativeSet: $representativeSet, imageUri: $imageUri)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CardSearchResultImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.printCount, printCount) ||
                other.printCount == printCount) &&
            (identical(other.representativeId, representativeId) ||
                other.representativeId == representativeId) &&
            (identical(other.representativeSet, representativeSet) ||
                other.representativeSet == representativeSet) &&
            (identical(other.imageUri, imageUri) ||
                other.imageUri == imageUri));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, printCount,
      representativeId, representativeSet, imageUri);

  /// Create a copy of CardSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CardSearchResultImplCopyWith<_$CardSearchResultImpl> get copyWith =>
      __$$CardSearchResultImplCopyWithImpl<_$CardSearchResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CardSearchResultImplToJson(
      this,
    );
  }
}

abstract class _CardSearchResult implements CardSearchResult {
  const factory _CardSearchResult(
          {required final String name,
          @JsonKey(name: 'print_count') required final int printCount,
          @JsonKey(name: 'representative_id')
          required final String representativeId,
          @JsonKey(name: 'representative_set') final String? representativeSet,
          @JsonKey(name: 'image_uri') final String? imageUri}) =
      _$CardSearchResultImpl;

  factory _CardSearchResult.fromJson(Map<String, dynamic> json) =
      _$CardSearchResultImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'print_count')
  int get printCount;
  @override
  @JsonKey(name: 'representative_id')
  String get representativeId;
  @override
  @JsonKey(name: 'representative_set')
  String? get representativeSet;
  @override
  @JsonKey(name: 'image_uri')
  String? get imageUri;

  /// Create a copy of CardSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CardSearchResultImplCopyWith<_$CardSearchResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CardVersion _$CardVersionFromJson(Map<String, dynamic> json) {
  return _CardVersion.fromJson(json);
}

/// @nodoc
mixin _$CardVersion {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'set_code')
  String get setCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'set_name')
  String? get setName => throw _privateConstructorUsedError;
  @JsonKey(name: 'collector_number')
  String get collectorNumber => throw _privateConstructorUsedError;
  String? get rarity => throw _privateConstructorUsedError;
  @JsonKey(name: 'released_at')
  String? get releasedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_uri')
  String? get imageUri => throw _privateConstructorUsedError;

  /// Serializes this CardVersion to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CardVersion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CardVersionCopyWith<CardVersion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CardVersionCopyWith<$Res> {
  factory $CardVersionCopyWith(
          CardVersion value, $Res Function(CardVersion) then) =
      _$CardVersionCopyWithImpl<$Res, CardVersion>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'set_code') String setCode,
      @JsonKey(name: 'set_name') String? setName,
      @JsonKey(name: 'collector_number') String collectorNumber,
      String? rarity,
      @JsonKey(name: 'released_at') String? releasedAt,
      @JsonKey(name: 'image_uri') String? imageUri});
}

/// @nodoc
class _$CardVersionCopyWithImpl<$Res, $Val extends CardVersion>
    implements $CardVersionCopyWith<$Res> {
  _$CardVersionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CardVersion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? setCode = null,
    Object? setName = freezed,
    Object? collectorNumber = null,
    Object? rarity = freezed,
    Object? releasedAt = freezed,
    Object? imageUri = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      setCode: null == setCode
          ? _value.setCode
          : setCode // ignore: cast_nullable_to_non_nullable
              as String,
      setName: freezed == setName
          ? _value.setName
          : setName // ignore: cast_nullable_to_non_nullable
              as String?,
      collectorNumber: null == collectorNumber
          ? _value.collectorNumber
          : collectorNumber // ignore: cast_nullable_to_non_nullable
              as String,
      rarity: freezed == rarity
          ? _value.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String?,
      releasedAt: freezed == releasedAt
          ? _value.releasedAt
          : releasedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CardVersionImplCopyWith<$Res>
    implements $CardVersionCopyWith<$Res> {
  factory _$$CardVersionImplCopyWith(
          _$CardVersionImpl value, $Res Function(_$CardVersionImpl) then) =
      __$$CardVersionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'set_code') String setCode,
      @JsonKey(name: 'set_name') String? setName,
      @JsonKey(name: 'collector_number') String collectorNumber,
      String? rarity,
      @JsonKey(name: 'released_at') String? releasedAt,
      @JsonKey(name: 'image_uri') String? imageUri});
}

/// @nodoc
class __$$CardVersionImplCopyWithImpl<$Res>
    extends _$CardVersionCopyWithImpl<$Res, _$CardVersionImpl>
    implements _$$CardVersionImplCopyWith<$Res> {
  __$$CardVersionImplCopyWithImpl(
      _$CardVersionImpl _value, $Res Function(_$CardVersionImpl) _then)
      : super(_value, _then);

  /// Create a copy of CardVersion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? setCode = null,
    Object? setName = freezed,
    Object? collectorNumber = null,
    Object? rarity = freezed,
    Object? releasedAt = freezed,
    Object? imageUri = freezed,
  }) {
    return _then(_$CardVersionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      setCode: null == setCode
          ? _value.setCode
          : setCode // ignore: cast_nullable_to_non_nullable
              as String,
      setName: freezed == setName
          ? _value.setName
          : setName // ignore: cast_nullable_to_non_nullable
              as String?,
      collectorNumber: null == collectorNumber
          ? _value.collectorNumber
          : collectorNumber // ignore: cast_nullable_to_non_nullable
              as String,
      rarity: freezed == rarity
          ? _value.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String?,
      releasedAt: freezed == releasedAt
          ? _value.releasedAt
          : releasedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CardVersionImpl implements _CardVersion {
  const _$CardVersionImpl(
      {required this.id,
      @JsonKey(name: 'set_code') required this.setCode,
      @JsonKey(name: 'set_name') this.setName,
      @JsonKey(name: 'collector_number') required this.collectorNumber,
      this.rarity,
      @JsonKey(name: 'released_at') this.releasedAt,
      @JsonKey(name: 'image_uri') this.imageUri});

  factory _$CardVersionImpl.fromJson(Map<String, dynamic> json) =>
      _$$CardVersionImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'set_code')
  final String setCode;
  @override
  @JsonKey(name: 'set_name')
  final String? setName;
  @override
  @JsonKey(name: 'collector_number')
  final String collectorNumber;
  @override
  final String? rarity;
  @override
  @JsonKey(name: 'released_at')
  final String? releasedAt;
  @override
  @JsonKey(name: 'image_uri')
  final String? imageUri;

  @override
  String toString() {
    return 'CardVersion(id: $id, setCode: $setCode, setName: $setName, collectorNumber: $collectorNumber, rarity: $rarity, releasedAt: $releasedAt, imageUri: $imageUri)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CardVersionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.setCode, setCode) || other.setCode == setCode) &&
            (identical(other.setName, setName) || other.setName == setName) &&
            (identical(other.collectorNumber, collectorNumber) ||
                other.collectorNumber == collectorNumber) &&
            (identical(other.rarity, rarity) || other.rarity == rarity) &&
            (identical(other.releasedAt, releasedAt) ||
                other.releasedAt == releasedAt) &&
            (identical(other.imageUri, imageUri) ||
                other.imageUri == imageUri));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, setCode, setName,
      collectorNumber, rarity, releasedAt, imageUri);

  /// Create a copy of CardVersion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CardVersionImplCopyWith<_$CardVersionImpl> get copyWith =>
      __$$CardVersionImplCopyWithImpl<_$CardVersionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CardVersionImplToJson(
      this,
    );
  }
}

abstract class _CardVersion implements CardVersion {
  const factory _CardVersion(
      {required final String id,
      @JsonKey(name: 'set_code') required final String setCode,
      @JsonKey(name: 'set_name') final String? setName,
      @JsonKey(name: 'collector_number') required final String collectorNumber,
      final String? rarity,
      @JsonKey(name: 'released_at') final String? releasedAt,
      @JsonKey(name: 'image_uri') final String? imageUri}) = _$CardVersionImpl;

  factory _CardVersion.fromJson(Map<String, dynamic> json) =
      _$CardVersionImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'set_code')
  String get setCode;
  @override
  @JsonKey(name: 'set_name')
  String? get setName;
  @override
  @JsonKey(name: 'collector_number')
  String get collectorNumber;
  @override
  String? get rarity;
  @override
  @JsonKey(name: 'released_at')
  String? get releasedAt;
  @override
  @JsonKey(name: 'image_uri')
  String? get imageUri;

  /// Create a copy of CardVersion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CardVersionImplCopyWith<_$CardVersionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CollectionPrinting _$CollectionPrintingFromJson(Map<String, dynamic> json) {
  return _CollectionPrinting.fromJson(json);
}

/// @nodoc
mixin _$CollectionPrinting {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'set_code')
  String get setCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'set_name')
  String? get setName => throw _privateConstructorUsedError;
  @JsonKey(name: 'collector_number')
  String get collectorNumber => throw _privateConstructorUsedError;
  String? get rarity => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_foil')
  bool get isFoil => throw _privateConstructorUsedError;
  String? get condition => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_id')
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_name')
  String? get locationName => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_id')
  String? get deckId => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_name')
  String? get deckName => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_uri')
  String? get imageUri => throw _privateConstructorUsedError;

  /// Serializes this CollectionPrinting to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CollectionPrinting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CollectionPrintingCopyWith<CollectionPrinting> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CollectionPrintingCopyWith<$Res> {
  factory $CollectionPrintingCopyWith(
          CollectionPrinting value, $Res Function(CollectionPrinting) then) =
      _$CollectionPrintingCopyWithImpl<$Res, CollectionPrinting>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'set_code') String setCode,
      @JsonKey(name: 'set_name') String? setName,
      @JsonKey(name: 'collector_number') String collectorNumber,
      String? rarity,
      int quantity,
      @JsonKey(name: 'is_foil') bool isFoil,
      String? condition,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'location_name') String? locationName,
      @JsonKey(name: 'deck_id') String? deckId,
      @JsonKey(name: 'deck_name') String? deckName,
      @JsonKey(name: 'image_uri') String? imageUri});
}

/// @nodoc
class _$CollectionPrintingCopyWithImpl<$Res, $Val extends CollectionPrinting>
    implements $CollectionPrintingCopyWith<$Res> {
  _$CollectionPrintingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CollectionPrinting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? setCode = null,
    Object? setName = freezed,
    Object? collectorNumber = null,
    Object? rarity = freezed,
    Object? quantity = null,
    Object? isFoil = null,
    Object? condition = freezed,
    Object? locationId = freezed,
    Object? locationName = freezed,
    Object? deckId = freezed,
    Object? deckName = freezed,
    Object? imageUri = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      setCode: null == setCode
          ? _value.setCode
          : setCode // ignore: cast_nullable_to_non_nullable
              as String,
      setName: freezed == setName
          ? _value.setName
          : setName // ignore: cast_nullable_to_non_nullable
              as String?,
      collectorNumber: null == collectorNumber
          ? _value.collectorNumber
          : collectorNumber // ignore: cast_nullable_to_non_nullable
              as String,
      rarity: freezed == rarity
          ? _value.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      isFoil: null == isFoil
          ? _value.isFoil
          : isFoil // ignore: cast_nullable_to_non_nullable
              as bool,
      condition: freezed == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String?,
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
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CollectionPrintingImplCopyWith<$Res>
    implements $CollectionPrintingCopyWith<$Res> {
  factory _$$CollectionPrintingImplCopyWith(_$CollectionPrintingImpl value,
          $Res Function(_$CollectionPrintingImpl) then) =
      __$$CollectionPrintingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'set_code') String setCode,
      @JsonKey(name: 'set_name') String? setName,
      @JsonKey(name: 'collector_number') String collectorNumber,
      String? rarity,
      int quantity,
      @JsonKey(name: 'is_foil') bool isFoil,
      String? condition,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'location_name') String? locationName,
      @JsonKey(name: 'deck_id') String? deckId,
      @JsonKey(name: 'deck_name') String? deckName,
      @JsonKey(name: 'image_uri') String? imageUri});
}

/// @nodoc
class __$$CollectionPrintingImplCopyWithImpl<$Res>
    extends _$CollectionPrintingCopyWithImpl<$Res, _$CollectionPrintingImpl>
    implements _$$CollectionPrintingImplCopyWith<$Res> {
  __$$CollectionPrintingImplCopyWithImpl(_$CollectionPrintingImpl _value,
      $Res Function(_$CollectionPrintingImpl) _then)
      : super(_value, _then);

  /// Create a copy of CollectionPrinting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? setCode = null,
    Object? setName = freezed,
    Object? collectorNumber = null,
    Object? rarity = freezed,
    Object? quantity = null,
    Object? isFoil = null,
    Object? condition = freezed,
    Object? locationId = freezed,
    Object? locationName = freezed,
    Object? deckId = freezed,
    Object? deckName = freezed,
    Object? imageUri = freezed,
  }) {
    return _then(_$CollectionPrintingImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      setCode: null == setCode
          ? _value.setCode
          : setCode // ignore: cast_nullable_to_non_nullable
              as String,
      setName: freezed == setName
          ? _value.setName
          : setName // ignore: cast_nullable_to_non_nullable
              as String?,
      collectorNumber: null == collectorNumber
          ? _value.collectorNumber
          : collectorNumber // ignore: cast_nullable_to_non_nullable
              as String,
      rarity: freezed == rarity
          ? _value.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      isFoil: null == isFoil
          ? _value.isFoil
          : isFoil // ignore: cast_nullable_to_non_nullable
              as bool,
      condition: freezed == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String?,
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
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CollectionPrintingImpl implements _CollectionPrinting {
  const _$CollectionPrintingImpl(
      {required this.id,
      @JsonKey(name: 'set_code') required this.setCode,
      @JsonKey(name: 'set_name') this.setName,
      @JsonKey(name: 'collector_number') required this.collectorNumber,
      this.rarity,
      required this.quantity,
      @JsonKey(name: 'is_foil') required this.isFoil,
      this.condition,
      @JsonKey(name: 'location_id') this.locationId,
      @JsonKey(name: 'location_name') this.locationName,
      @JsonKey(name: 'deck_id') this.deckId,
      @JsonKey(name: 'deck_name') this.deckName,
      @JsonKey(name: 'image_uri') this.imageUri});

  factory _$CollectionPrintingImpl.fromJson(Map<String, dynamic> json) =>
      _$$CollectionPrintingImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'set_code')
  final String setCode;
  @override
  @JsonKey(name: 'set_name')
  final String? setName;
  @override
  @JsonKey(name: 'collector_number')
  final String collectorNumber;
  @override
  final String? rarity;
  @override
  final int quantity;
  @override
  @JsonKey(name: 'is_foil')
  final bool isFoil;
  @override
  final String? condition;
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
  @JsonKey(name: 'image_uri')
  final String? imageUri;

  @override
  String toString() {
    return 'CollectionPrinting(id: $id, setCode: $setCode, setName: $setName, collectorNumber: $collectorNumber, rarity: $rarity, quantity: $quantity, isFoil: $isFoil, condition: $condition, locationId: $locationId, locationName: $locationName, deckId: $deckId, deckName: $deckName, imageUri: $imageUri)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CollectionPrintingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.setCode, setCode) || other.setCode == setCode) &&
            (identical(other.setName, setName) || other.setName == setName) &&
            (identical(other.collectorNumber, collectorNumber) ||
                other.collectorNumber == collectorNumber) &&
            (identical(other.rarity, rarity) || other.rarity == rarity) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.isFoil, isFoil) || other.isFoil == isFoil) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.deckName, deckName) ||
                other.deckName == deckName) &&
            (identical(other.imageUri, imageUri) ||
                other.imageUri == imageUri));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      setCode,
      setName,
      collectorNumber,
      rarity,
      quantity,
      isFoil,
      condition,
      locationId,
      locationName,
      deckId,
      deckName,
      imageUri);

  /// Create a copy of CollectionPrinting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CollectionPrintingImplCopyWith<_$CollectionPrintingImpl> get copyWith =>
      __$$CollectionPrintingImplCopyWithImpl<_$CollectionPrintingImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CollectionPrintingImplToJson(
      this,
    );
  }
}

abstract class _CollectionPrinting implements CollectionPrinting {
  const factory _CollectionPrinting(
      {required final String id,
      @JsonKey(name: 'set_code') required final String setCode,
      @JsonKey(name: 'set_name') final String? setName,
      @JsonKey(name: 'collector_number') required final String collectorNumber,
      final String? rarity,
      required final int quantity,
      @JsonKey(name: 'is_foil') required final bool isFoil,
      final String? condition,
      @JsonKey(name: 'location_id') final String? locationId,
      @JsonKey(name: 'location_name') final String? locationName,
      @JsonKey(name: 'deck_id') final String? deckId,
      @JsonKey(name: 'deck_name') final String? deckName,
      @JsonKey(name: 'image_uri')
      final String? imageUri}) = _$CollectionPrintingImpl;

  factory _CollectionPrinting.fromJson(Map<String, dynamic> json) =
      _$CollectionPrintingImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'set_code')
  String get setCode;
  @override
  @JsonKey(name: 'set_name')
  String? get setName;
  @override
  @JsonKey(name: 'collector_number')
  String get collectorNumber;
  @override
  String? get rarity;
  @override
  int get quantity;
  @override
  @JsonKey(name: 'is_foil')
  bool get isFoil;
  @override
  String? get condition;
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
  @JsonKey(name: 'image_uri')
  String? get imageUri;

  /// Create a copy of CollectionPrinting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CollectionPrintingImplCopyWith<_$CollectionPrintingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CollectionSearchResult _$CollectionSearchResultFromJson(
    Map<String, dynamic> json) {
  return _CollectionSearchResult.fromJson(json);
}

/// @nodoc
mixin _$CollectionSearchResult {
  @JsonKey(name: 'canonical_name')
  String get canonicalName => throw _privateConstructorUsedError;
  double get similarity => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_quantity')
  int get totalQuantity => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_printings')
  int get totalPrintings => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_line')
  String? get typeLine => throw _privateConstructorUsedError;
  @JsonKey(name: 'mana_cost')
  String? get manaCost => throw _privateConstructorUsedError;
  List<CollectionPrinting> get printings => throw _privateConstructorUsedError;

  /// Serializes this CollectionSearchResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CollectionSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CollectionSearchResultCopyWith<CollectionSearchResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CollectionSearchResultCopyWith<$Res> {
  factory $CollectionSearchResultCopyWith(CollectionSearchResult value,
          $Res Function(CollectionSearchResult) then) =
      _$CollectionSearchResultCopyWithImpl<$Res, CollectionSearchResult>;
  @useResult
  $Res call(
      {@JsonKey(name: 'canonical_name') String canonicalName,
      double similarity,
      @JsonKey(name: 'total_quantity') int totalQuantity,
      @JsonKey(name: 'total_printings') int totalPrintings,
      @JsonKey(name: 'type_line') String? typeLine,
      @JsonKey(name: 'mana_cost') String? manaCost,
      List<CollectionPrinting> printings});
}

/// @nodoc
class _$CollectionSearchResultCopyWithImpl<$Res,
        $Val extends CollectionSearchResult>
    implements $CollectionSearchResultCopyWith<$Res> {
  _$CollectionSearchResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CollectionSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? canonicalName = null,
    Object? similarity = null,
    Object? totalQuantity = null,
    Object? totalPrintings = null,
    Object? typeLine = freezed,
    Object? manaCost = freezed,
    Object? printings = null,
  }) {
    return _then(_value.copyWith(
      canonicalName: null == canonicalName
          ? _value.canonicalName
          : canonicalName // ignore: cast_nullable_to_non_nullable
              as String,
      similarity: null == similarity
          ? _value.similarity
          : similarity // ignore: cast_nullable_to_non_nullable
              as double,
      totalQuantity: null == totalQuantity
          ? _value.totalQuantity
          : totalQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      totalPrintings: null == totalPrintings
          ? _value.totalPrintings
          : totalPrintings // ignore: cast_nullable_to_non_nullable
              as int,
      typeLine: freezed == typeLine
          ? _value.typeLine
          : typeLine // ignore: cast_nullable_to_non_nullable
              as String?,
      manaCost: freezed == manaCost
          ? _value.manaCost
          : manaCost // ignore: cast_nullable_to_non_nullable
              as String?,
      printings: null == printings
          ? _value.printings
          : printings // ignore: cast_nullable_to_non_nullable
              as List<CollectionPrinting>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CollectionSearchResultImplCopyWith<$Res>
    implements $CollectionSearchResultCopyWith<$Res> {
  factory _$$CollectionSearchResultImplCopyWith(
          _$CollectionSearchResultImpl value,
          $Res Function(_$CollectionSearchResultImpl) then) =
      __$$CollectionSearchResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'canonical_name') String canonicalName,
      double similarity,
      @JsonKey(name: 'total_quantity') int totalQuantity,
      @JsonKey(name: 'total_printings') int totalPrintings,
      @JsonKey(name: 'type_line') String? typeLine,
      @JsonKey(name: 'mana_cost') String? manaCost,
      List<CollectionPrinting> printings});
}

/// @nodoc
class __$$CollectionSearchResultImplCopyWithImpl<$Res>
    extends _$CollectionSearchResultCopyWithImpl<$Res,
        _$CollectionSearchResultImpl>
    implements _$$CollectionSearchResultImplCopyWith<$Res> {
  __$$CollectionSearchResultImplCopyWithImpl(
      _$CollectionSearchResultImpl _value,
      $Res Function(_$CollectionSearchResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of CollectionSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? canonicalName = null,
    Object? similarity = null,
    Object? totalQuantity = null,
    Object? totalPrintings = null,
    Object? typeLine = freezed,
    Object? manaCost = freezed,
    Object? printings = null,
  }) {
    return _then(_$CollectionSearchResultImpl(
      canonicalName: null == canonicalName
          ? _value.canonicalName
          : canonicalName // ignore: cast_nullable_to_non_nullable
              as String,
      similarity: null == similarity
          ? _value.similarity
          : similarity // ignore: cast_nullable_to_non_nullable
              as double,
      totalQuantity: null == totalQuantity
          ? _value.totalQuantity
          : totalQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      totalPrintings: null == totalPrintings
          ? _value.totalPrintings
          : totalPrintings // ignore: cast_nullable_to_non_nullable
              as int,
      typeLine: freezed == typeLine
          ? _value.typeLine
          : typeLine // ignore: cast_nullable_to_non_nullable
              as String?,
      manaCost: freezed == manaCost
          ? _value.manaCost
          : manaCost // ignore: cast_nullable_to_non_nullable
              as String?,
      printings: null == printings
          ? _value._printings
          : printings // ignore: cast_nullable_to_non_nullable
              as List<CollectionPrinting>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CollectionSearchResultImpl implements _CollectionSearchResult {
  const _$CollectionSearchResultImpl(
      {@JsonKey(name: 'canonical_name') required this.canonicalName,
      required this.similarity,
      @JsonKey(name: 'total_quantity') required this.totalQuantity,
      @JsonKey(name: 'total_printings') required this.totalPrintings,
      @JsonKey(name: 'type_line') this.typeLine,
      @JsonKey(name: 'mana_cost') this.manaCost,
      final List<CollectionPrinting> printings = const []})
      : _printings = printings;

  factory _$CollectionSearchResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$CollectionSearchResultImplFromJson(json);

  @override
  @JsonKey(name: 'canonical_name')
  final String canonicalName;
  @override
  final double similarity;
  @override
  @JsonKey(name: 'total_quantity')
  final int totalQuantity;
  @override
  @JsonKey(name: 'total_printings')
  final int totalPrintings;
  @override
  @JsonKey(name: 'type_line')
  final String? typeLine;
  @override
  @JsonKey(name: 'mana_cost')
  final String? manaCost;
  final List<CollectionPrinting> _printings;
  @override
  @JsonKey()
  List<CollectionPrinting> get printings {
    if (_printings is EqualUnmodifiableListView) return _printings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_printings);
  }

  @override
  String toString() {
    return 'CollectionSearchResult(canonicalName: $canonicalName, similarity: $similarity, totalQuantity: $totalQuantity, totalPrintings: $totalPrintings, typeLine: $typeLine, manaCost: $manaCost, printings: $printings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CollectionSearchResultImpl &&
            (identical(other.canonicalName, canonicalName) ||
                other.canonicalName == canonicalName) &&
            (identical(other.similarity, similarity) ||
                other.similarity == similarity) &&
            (identical(other.totalQuantity, totalQuantity) ||
                other.totalQuantity == totalQuantity) &&
            (identical(other.totalPrintings, totalPrintings) ||
                other.totalPrintings == totalPrintings) &&
            (identical(other.typeLine, typeLine) ||
                other.typeLine == typeLine) &&
            (identical(other.manaCost, manaCost) ||
                other.manaCost == manaCost) &&
            const DeepCollectionEquality()
                .equals(other._printings, _printings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      canonicalName,
      similarity,
      totalQuantity,
      totalPrintings,
      typeLine,
      manaCost,
      const DeepCollectionEquality().hash(_printings));

  /// Create a copy of CollectionSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CollectionSearchResultImplCopyWith<_$CollectionSearchResultImpl>
      get copyWith => __$$CollectionSearchResultImplCopyWithImpl<
          _$CollectionSearchResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CollectionSearchResultImplToJson(
      this,
    );
  }
}

abstract class _CollectionSearchResult implements CollectionSearchResult {
  const factory _CollectionSearchResult(
      {@JsonKey(name: 'canonical_name') required final String canonicalName,
      required final double similarity,
      @JsonKey(name: 'total_quantity') required final int totalQuantity,
      @JsonKey(name: 'total_printings') required final int totalPrintings,
      @JsonKey(name: 'type_line') final String? typeLine,
      @JsonKey(name: 'mana_cost') final String? manaCost,
      final List<CollectionPrinting> printings}) = _$CollectionSearchResultImpl;

  factory _CollectionSearchResult.fromJson(Map<String, dynamic> json) =
      _$CollectionSearchResultImpl.fromJson;

  @override
  @JsonKey(name: 'canonical_name')
  String get canonicalName;
  @override
  double get similarity;
  @override
  @JsonKey(name: 'total_quantity')
  int get totalQuantity;
  @override
  @JsonKey(name: 'total_printings')
  int get totalPrintings;
  @override
  @JsonKey(name: 'type_line')
  String? get typeLine;
  @override
  @JsonKey(name: 'mana_cost')
  String? get manaCost;
  @override
  List<CollectionPrinting> get printings;

  /// Create a copy of CollectionSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CollectionSearchResultImplCopyWith<_$CollectionSearchResultImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CollectionSearchResponse _$CollectionSearchResponseFromJson(
    Map<String, dynamic> json) {
  return _CollectionSearchResponse.fromJson(json);
}

/// @nodoc
mixin _$CollectionSearchResponse {
  String get query => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  List<CollectionSearchResult> get results =>
      throw _privateConstructorUsedError;

  /// Serializes this CollectionSearchResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CollectionSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CollectionSearchResponseCopyWith<CollectionSearchResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CollectionSearchResponseCopyWith<$Res> {
  factory $CollectionSearchResponseCopyWith(CollectionSearchResponse value,
          $Res Function(CollectionSearchResponse) then) =
      _$CollectionSearchResponseCopyWithImpl<$Res, CollectionSearchResponse>;
  @useResult
  $Res call({String query, int total, List<CollectionSearchResult> results});
}

/// @nodoc
class _$CollectionSearchResponseCopyWithImpl<$Res,
        $Val extends CollectionSearchResponse>
    implements $CollectionSearchResponseCopyWith<$Res> {
  _$CollectionSearchResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CollectionSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? total = null,
    Object? results = null,
  }) {
    return _then(_value.copyWith(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      results: null == results
          ? _value.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<CollectionSearchResult>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CollectionSearchResponseImplCopyWith<$Res>
    implements $CollectionSearchResponseCopyWith<$Res> {
  factory _$$CollectionSearchResponseImplCopyWith(
          _$CollectionSearchResponseImpl value,
          $Res Function(_$CollectionSearchResponseImpl) then) =
      __$$CollectionSearchResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String query, int total, List<CollectionSearchResult> results});
}

/// @nodoc
class __$$CollectionSearchResponseImplCopyWithImpl<$Res>
    extends _$CollectionSearchResponseCopyWithImpl<$Res,
        _$CollectionSearchResponseImpl>
    implements _$$CollectionSearchResponseImplCopyWith<$Res> {
  __$$CollectionSearchResponseImplCopyWithImpl(
      _$CollectionSearchResponseImpl _value,
      $Res Function(_$CollectionSearchResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of CollectionSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? total = null,
    Object? results = null,
  }) {
    return _then(_$CollectionSearchResponseImpl(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      results: null == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<CollectionSearchResult>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CollectionSearchResponseImpl implements _CollectionSearchResponse {
  const _$CollectionSearchResponseImpl(
      {required this.query,
      required this.total,
      final List<CollectionSearchResult> results = const []})
      : _results = results;

  factory _$CollectionSearchResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CollectionSearchResponseImplFromJson(json);

  @override
  final String query;
  @override
  final int total;
  final List<CollectionSearchResult> _results;
  @override
  @JsonKey()
  List<CollectionSearchResult> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'CollectionSearchResponse(query: $query, total: $total, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CollectionSearchResponseImpl &&
            (identical(other.query, query) || other.query == query) &&
            (identical(other.total, total) || other.total == total) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, query, total, const DeepCollectionEquality().hash(_results));

  /// Create a copy of CollectionSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CollectionSearchResponseImplCopyWith<_$CollectionSearchResponseImpl>
      get copyWith => __$$CollectionSearchResponseImplCopyWithImpl<
          _$CollectionSearchResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CollectionSearchResponseImplToJson(
      this,
    );
  }
}

abstract class _CollectionSearchResponse implements CollectionSearchResponse {
  const factory _CollectionSearchResponse(
          {required final String query,
          required final int total,
          final List<CollectionSearchResult> results}) =
      _$CollectionSearchResponseImpl;

  factory _CollectionSearchResponse.fromJson(Map<String, dynamic> json) =
      _$CollectionSearchResponseImpl.fromJson;

  @override
  String get query;
  @override
  int get total;
  @override
  List<CollectionSearchResult> get results;

  /// Create a copy of CollectionSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CollectionSearchResponseImplCopyWith<_$CollectionSearchResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

HybridSearchResult _$HybridSearchResultFromJson(Map<String, dynamic> json) {
  return _HybridSearchResult.fromJson(json);
}

/// @nodoc
mixin _$HybridSearchResult {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'canonical_name')
  String get canonicalName => throw _privateConstructorUsedError;
  @JsonKey(name: 'set_code')
  String? get setCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'collector_number')
  String? get collectorNumber => throw _privateConstructorUsedError;
  String? get rarity => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_line')
  String? get typeLine => throw _privateConstructorUsedError;
  @JsonKey(name: 'mana_cost')
  String? get manaCost => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_uri')
  String? get imageUri => throw _privateConstructorUsedError;
  @JsonKey(name: 'hybrid_score')
  double get hybridScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'fulltext_score')
  double? get fulltextScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'semantic_score')
  double? get semanticScore => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;

  /// Serializes this HybridSearchResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HybridSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HybridSearchResultCopyWith<HybridSearchResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HybridSearchResultCopyWith<$Res> {
  factory $HybridSearchResultCopyWith(
          HybridSearchResult value, $Res Function(HybridSearchResult) then) =
      _$HybridSearchResultCopyWithImpl<$Res, HybridSearchResult>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'canonical_name') String canonicalName,
      @JsonKey(name: 'set_code') String? setCode,
      @JsonKey(name: 'collector_number') String? collectorNumber,
      String? rarity,
      @JsonKey(name: 'type_line') String? typeLine,
      @JsonKey(name: 'mana_cost') String? manaCost,
      @JsonKey(name: 'image_uri') String? imageUri,
      @JsonKey(name: 'hybrid_score') double hybridScore,
      @JsonKey(name: 'fulltext_score') double? fulltextScore,
      @JsonKey(name: 'semantic_score') double? semanticScore,
      String source});
}

/// @nodoc
class _$HybridSearchResultCopyWithImpl<$Res, $Val extends HybridSearchResult>
    implements $HybridSearchResultCopyWith<$Res> {
  _$HybridSearchResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HybridSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? canonicalName = null,
    Object? setCode = freezed,
    Object? collectorNumber = freezed,
    Object? rarity = freezed,
    Object? typeLine = freezed,
    Object? manaCost = freezed,
    Object? imageUri = freezed,
    Object? hybridScore = null,
    Object? fulltextScore = freezed,
    Object? semanticScore = freezed,
    Object? source = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      canonicalName: null == canonicalName
          ? _value.canonicalName
          : canonicalName // ignore: cast_nullable_to_non_nullable
              as String,
      setCode: freezed == setCode
          ? _value.setCode
          : setCode // ignore: cast_nullable_to_non_nullable
              as String?,
      collectorNumber: freezed == collectorNumber
          ? _value.collectorNumber
          : collectorNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      rarity: freezed == rarity
          ? _value.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String?,
      typeLine: freezed == typeLine
          ? _value.typeLine
          : typeLine // ignore: cast_nullable_to_non_nullable
              as String?,
      manaCost: freezed == manaCost
          ? _value.manaCost
          : manaCost // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
      hybridScore: null == hybridScore
          ? _value.hybridScore
          : hybridScore // ignore: cast_nullable_to_non_nullable
              as double,
      fulltextScore: freezed == fulltextScore
          ? _value.fulltextScore
          : fulltextScore // ignore: cast_nullable_to_non_nullable
              as double?,
      semanticScore: freezed == semanticScore
          ? _value.semanticScore
          : semanticScore // ignore: cast_nullable_to_non_nullable
              as double?,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HybridSearchResultImplCopyWith<$Res>
    implements $HybridSearchResultCopyWith<$Res> {
  factory _$$HybridSearchResultImplCopyWith(_$HybridSearchResultImpl value,
          $Res Function(_$HybridSearchResultImpl) then) =
      __$$HybridSearchResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'canonical_name') String canonicalName,
      @JsonKey(name: 'set_code') String? setCode,
      @JsonKey(name: 'collector_number') String? collectorNumber,
      String? rarity,
      @JsonKey(name: 'type_line') String? typeLine,
      @JsonKey(name: 'mana_cost') String? manaCost,
      @JsonKey(name: 'image_uri') String? imageUri,
      @JsonKey(name: 'hybrid_score') double hybridScore,
      @JsonKey(name: 'fulltext_score') double? fulltextScore,
      @JsonKey(name: 'semantic_score') double? semanticScore,
      String source});
}

/// @nodoc
class __$$HybridSearchResultImplCopyWithImpl<$Res>
    extends _$HybridSearchResultCopyWithImpl<$Res, _$HybridSearchResultImpl>
    implements _$$HybridSearchResultImplCopyWith<$Res> {
  __$$HybridSearchResultImplCopyWithImpl(_$HybridSearchResultImpl _value,
      $Res Function(_$HybridSearchResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of HybridSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? canonicalName = null,
    Object? setCode = freezed,
    Object? collectorNumber = freezed,
    Object? rarity = freezed,
    Object? typeLine = freezed,
    Object? manaCost = freezed,
    Object? imageUri = freezed,
    Object? hybridScore = null,
    Object? fulltextScore = freezed,
    Object? semanticScore = freezed,
    Object? source = null,
  }) {
    return _then(_$HybridSearchResultImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      canonicalName: null == canonicalName
          ? _value.canonicalName
          : canonicalName // ignore: cast_nullable_to_non_nullable
              as String,
      setCode: freezed == setCode
          ? _value.setCode
          : setCode // ignore: cast_nullable_to_non_nullable
              as String?,
      collectorNumber: freezed == collectorNumber
          ? _value.collectorNumber
          : collectorNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      rarity: freezed == rarity
          ? _value.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String?,
      typeLine: freezed == typeLine
          ? _value.typeLine
          : typeLine // ignore: cast_nullable_to_non_nullable
              as String?,
      manaCost: freezed == manaCost
          ? _value.manaCost
          : manaCost // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUri: freezed == imageUri
          ? _value.imageUri
          : imageUri // ignore: cast_nullable_to_non_nullable
              as String?,
      hybridScore: null == hybridScore
          ? _value.hybridScore
          : hybridScore // ignore: cast_nullable_to_non_nullable
              as double,
      fulltextScore: freezed == fulltextScore
          ? _value.fulltextScore
          : fulltextScore // ignore: cast_nullable_to_non_nullable
              as double?,
      semanticScore: freezed == semanticScore
          ? _value.semanticScore
          : semanticScore // ignore: cast_nullable_to_non_nullable
              as double?,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HybridSearchResultImpl implements _HybridSearchResult {
  const _$HybridSearchResultImpl(
      {required this.id,
      @JsonKey(name: 'canonical_name') required this.canonicalName,
      @JsonKey(name: 'set_code') this.setCode,
      @JsonKey(name: 'collector_number') this.collectorNumber,
      this.rarity,
      @JsonKey(name: 'type_line') this.typeLine,
      @JsonKey(name: 'mana_cost') this.manaCost,
      @JsonKey(name: 'image_uri') this.imageUri,
      @JsonKey(name: 'hybrid_score') required this.hybridScore,
      @JsonKey(name: 'fulltext_score') this.fulltextScore,
      @JsonKey(name: 'semantic_score') this.semanticScore,
      required this.source});

  factory _$HybridSearchResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$HybridSearchResultImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'canonical_name')
  final String canonicalName;
  @override
  @JsonKey(name: 'set_code')
  final String? setCode;
  @override
  @JsonKey(name: 'collector_number')
  final String? collectorNumber;
  @override
  final String? rarity;
  @override
  @JsonKey(name: 'type_line')
  final String? typeLine;
  @override
  @JsonKey(name: 'mana_cost')
  final String? manaCost;
  @override
  @JsonKey(name: 'image_uri')
  final String? imageUri;
  @override
  @JsonKey(name: 'hybrid_score')
  final double hybridScore;
  @override
  @JsonKey(name: 'fulltext_score')
  final double? fulltextScore;
  @override
  @JsonKey(name: 'semantic_score')
  final double? semanticScore;
  @override
  final String source;

  @override
  String toString() {
    return 'HybridSearchResult(id: $id, canonicalName: $canonicalName, setCode: $setCode, collectorNumber: $collectorNumber, rarity: $rarity, typeLine: $typeLine, manaCost: $manaCost, imageUri: $imageUri, hybridScore: $hybridScore, fulltextScore: $fulltextScore, semanticScore: $semanticScore, source: $source)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HybridSearchResultImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.canonicalName, canonicalName) ||
                other.canonicalName == canonicalName) &&
            (identical(other.setCode, setCode) || other.setCode == setCode) &&
            (identical(other.collectorNumber, collectorNumber) ||
                other.collectorNumber == collectorNumber) &&
            (identical(other.rarity, rarity) || other.rarity == rarity) &&
            (identical(other.typeLine, typeLine) ||
                other.typeLine == typeLine) &&
            (identical(other.manaCost, manaCost) ||
                other.manaCost == manaCost) &&
            (identical(other.imageUri, imageUri) ||
                other.imageUri == imageUri) &&
            (identical(other.hybridScore, hybridScore) ||
                other.hybridScore == hybridScore) &&
            (identical(other.fulltextScore, fulltextScore) ||
                other.fulltextScore == fulltextScore) &&
            (identical(other.semanticScore, semanticScore) ||
                other.semanticScore == semanticScore) &&
            (identical(other.source, source) || other.source == source));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      canonicalName,
      setCode,
      collectorNumber,
      rarity,
      typeLine,
      manaCost,
      imageUri,
      hybridScore,
      fulltextScore,
      semanticScore,
      source);

  /// Create a copy of HybridSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HybridSearchResultImplCopyWith<_$HybridSearchResultImpl> get copyWith =>
      __$$HybridSearchResultImplCopyWithImpl<_$HybridSearchResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HybridSearchResultImplToJson(
      this,
    );
  }
}

abstract class _HybridSearchResult implements HybridSearchResult {
  const factory _HybridSearchResult(
      {required final String id,
      @JsonKey(name: 'canonical_name') required final String canonicalName,
      @JsonKey(name: 'set_code') final String? setCode,
      @JsonKey(name: 'collector_number') final String? collectorNumber,
      final String? rarity,
      @JsonKey(name: 'type_line') final String? typeLine,
      @JsonKey(name: 'mana_cost') final String? manaCost,
      @JsonKey(name: 'image_uri') final String? imageUri,
      @JsonKey(name: 'hybrid_score') required final double hybridScore,
      @JsonKey(name: 'fulltext_score') final double? fulltextScore,
      @JsonKey(name: 'semantic_score') final double? semanticScore,
      required final String source}) = _$HybridSearchResultImpl;

  factory _HybridSearchResult.fromJson(Map<String, dynamic> json) =
      _$HybridSearchResultImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'canonical_name')
  String get canonicalName;
  @override
  @JsonKey(name: 'set_code')
  String? get setCode;
  @override
  @JsonKey(name: 'collector_number')
  String? get collectorNumber;
  @override
  String? get rarity;
  @override
  @JsonKey(name: 'type_line')
  String? get typeLine;
  @override
  @JsonKey(name: 'mana_cost')
  String? get manaCost;
  @override
  @JsonKey(name: 'image_uri')
  String? get imageUri;
  @override
  @JsonKey(name: 'hybrid_score')
  double get hybridScore;
  @override
  @JsonKey(name: 'fulltext_score')
  double? get fulltextScore;
  @override
  @JsonKey(name: 'semantic_score')
  double? get semanticScore;
  @override
  String get source;

  /// Create a copy of HybridSearchResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HybridSearchResultImplCopyWith<_$HybridSearchResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HybridSearchMetadata _$HybridSearchMetadataFromJson(Map<String, dynamic> json) {
  return _HybridSearchMetadata.fromJson(json);
}

/// @nodoc
mixin _$HybridSearchMetadata {
  @JsonKey(name: 'search_type')
  String get searchType => throw _privateConstructorUsedError;
  @JsonKey(name: 'fulltext_count')
  int get fulltextCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'semantic_count')
  int get semanticCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'fulltext_weight')
  double get fulltextWeight => throw _privateConstructorUsedError;
  @JsonKey(name: 'semantic_weight')
  double get semanticWeight => throw _privateConstructorUsedError;

  /// Serializes this HybridSearchMetadata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HybridSearchMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HybridSearchMetadataCopyWith<HybridSearchMetadata> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HybridSearchMetadataCopyWith<$Res> {
  factory $HybridSearchMetadataCopyWith(HybridSearchMetadata value,
          $Res Function(HybridSearchMetadata) then) =
      _$HybridSearchMetadataCopyWithImpl<$Res, HybridSearchMetadata>;
  @useResult
  $Res call(
      {@JsonKey(name: 'search_type') String searchType,
      @JsonKey(name: 'fulltext_count') int fulltextCount,
      @JsonKey(name: 'semantic_count') int semanticCount,
      @JsonKey(name: 'fulltext_weight') double fulltextWeight,
      @JsonKey(name: 'semantic_weight') double semanticWeight});
}

/// @nodoc
class _$HybridSearchMetadataCopyWithImpl<$Res,
        $Val extends HybridSearchMetadata>
    implements $HybridSearchMetadataCopyWith<$Res> {
  _$HybridSearchMetadataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HybridSearchMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchType = null,
    Object? fulltextCount = null,
    Object? semanticCount = null,
    Object? fulltextWeight = null,
    Object? semanticWeight = null,
  }) {
    return _then(_value.copyWith(
      searchType: null == searchType
          ? _value.searchType
          : searchType // ignore: cast_nullable_to_non_nullable
              as String,
      fulltextCount: null == fulltextCount
          ? _value.fulltextCount
          : fulltextCount // ignore: cast_nullable_to_non_nullable
              as int,
      semanticCount: null == semanticCount
          ? _value.semanticCount
          : semanticCount // ignore: cast_nullable_to_non_nullable
              as int,
      fulltextWeight: null == fulltextWeight
          ? _value.fulltextWeight
          : fulltextWeight // ignore: cast_nullable_to_non_nullable
              as double,
      semanticWeight: null == semanticWeight
          ? _value.semanticWeight
          : semanticWeight // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HybridSearchMetadataImplCopyWith<$Res>
    implements $HybridSearchMetadataCopyWith<$Res> {
  factory _$$HybridSearchMetadataImplCopyWith(_$HybridSearchMetadataImpl value,
          $Res Function(_$HybridSearchMetadataImpl) then) =
      __$$HybridSearchMetadataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'search_type') String searchType,
      @JsonKey(name: 'fulltext_count') int fulltextCount,
      @JsonKey(name: 'semantic_count') int semanticCount,
      @JsonKey(name: 'fulltext_weight') double fulltextWeight,
      @JsonKey(name: 'semantic_weight') double semanticWeight});
}

/// @nodoc
class __$$HybridSearchMetadataImplCopyWithImpl<$Res>
    extends _$HybridSearchMetadataCopyWithImpl<$Res, _$HybridSearchMetadataImpl>
    implements _$$HybridSearchMetadataImplCopyWith<$Res> {
  __$$HybridSearchMetadataImplCopyWithImpl(_$HybridSearchMetadataImpl _value,
      $Res Function(_$HybridSearchMetadataImpl) _then)
      : super(_value, _then);

  /// Create a copy of HybridSearchMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchType = null,
    Object? fulltextCount = null,
    Object? semanticCount = null,
    Object? fulltextWeight = null,
    Object? semanticWeight = null,
  }) {
    return _then(_$HybridSearchMetadataImpl(
      searchType: null == searchType
          ? _value.searchType
          : searchType // ignore: cast_nullable_to_non_nullable
              as String,
      fulltextCount: null == fulltextCount
          ? _value.fulltextCount
          : fulltextCount // ignore: cast_nullable_to_non_nullable
              as int,
      semanticCount: null == semanticCount
          ? _value.semanticCount
          : semanticCount // ignore: cast_nullable_to_non_nullable
              as int,
      fulltextWeight: null == fulltextWeight
          ? _value.fulltextWeight
          : fulltextWeight // ignore: cast_nullable_to_non_nullable
              as double,
      semanticWeight: null == semanticWeight
          ? _value.semanticWeight
          : semanticWeight // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HybridSearchMetadataImpl implements _HybridSearchMetadata {
  const _$HybridSearchMetadataImpl(
      {@JsonKey(name: 'search_type') required this.searchType,
      @JsonKey(name: 'fulltext_count') required this.fulltextCount,
      @JsonKey(name: 'semantic_count') required this.semanticCount,
      @JsonKey(name: 'fulltext_weight') required this.fulltextWeight,
      @JsonKey(name: 'semantic_weight') required this.semanticWeight});

  factory _$HybridSearchMetadataImpl.fromJson(Map<String, dynamic> json) =>
      _$$HybridSearchMetadataImplFromJson(json);

  @override
  @JsonKey(name: 'search_type')
  final String searchType;
  @override
  @JsonKey(name: 'fulltext_count')
  final int fulltextCount;
  @override
  @JsonKey(name: 'semantic_count')
  final int semanticCount;
  @override
  @JsonKey(name: 'fulltext_weight')
  final double fulltextWeight;
  @override
  @JsonKey(name: 'semantic_weight')
  final double semanticWeight;

  @override
  String toString() {
    return 'HybridSearchMetadata(searchType: $searchType, fulltextCount: $fulltextCount, semanticCount: $semanticCount, fulltextWeight: $fulltextWeight, semanticWeight: $semanticWeight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HybridSearchMetadataImpl &&
            (identical(other.searchType, searchType) ||
                other.searchType == searchType) &&
            (identical(other.fulltextCount, fulltextCount) ||
                other.fulltextCount == fulltextCount) &&
            (identical(other.semanticCount, semanticCount) ||
                other.semanticCount == semanticCount) &&
            (identical(other.fulltextWeight, fulltextWeight) ||
                other.fulltextWeight == fulltextWeight) &&
            (identical(other.semanticWeight, semanticWeight) ||
                other.semanticWeight == semanticWeight));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, searchType, fulltextCount,
      semanticCount, fulltextWeight, semanticWeight);

  /// Create a copy of HybridSearchMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HybridSearchMetadataImplCopyWith<_$HybridSearchMetadataImpl>
      get copyWith =>
          __$$HybridSearchMetadataImplCopyWithImpl<_$HybridSearchMetadataImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HybridSearchMetadataImplToJson(
      this,
    );
  }
}

abstract class _HybridSearchMetadata implements HybridSearchMetadata {
  const factory _HybridSearchMetadata(
      {@JsonKey(name: 'search_type') required final String searchType,
      @JsonKey(name: 'fulltext_count') required final int fulltextCount,
      @JsonKey(name: 'semantic_count') required final int semanticCount,
      @JsonKey(name: 'fulltext_weight') required final double fulltextWeight,
      @JsonKey(name: 'semantic_weight')
      required final double semanticWeight}) = _$HybridSearchMetadataImpl;

  factory _HybridSearchMetadata.fromJson(Map<String, dynamic> json) =
      _$HybridSearchMetadataImpl.fromJson;

  @override
  @JsonKey(name: 'search_type')
  String get searchType;
  @override
  @JsonKey(name: 'fulltext_count')
  int get fulltextCount;
  @override
  @JsonKey(name: 'semantic_count')
  int get semanticCount;
  @override
  @JsonKey(name: 'fulltext_weight')
  double get fulltextWeight;
  @override
  @JsonKey(name: 'semantic_weight')
  double get semanticWeight;

  /// Create a copy of HybridSearchMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HybridSearchMetadataImplCopyWith<_$HybridSearchMetadataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

HybridSearchResponse _$HybridSearchResponseFromJson(Map<String, dynamic> json) {
  return _HybridSearchResponse.fromJson(json);
}

/// @nodoc
mixin _$HybridSearchResponse {
  String get query => throw _privateConstructorUsedError;
  List<HybridSearchResult> get results => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  HybridSearchMetadata get metadata => throw _privateConstructorUsedError;

  /// Serializes this HybridSearchResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HybridSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HybridSearchResponseCopyWith<HybridSearchResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HybridSearchResponseCopyWith<$Res> {
  factory $HybridSearchResponseCopyWith(HybridSearchResponse value,
          $Res Function(HybridSearchResponse) then) =
      _$HybridSearchResponseCopyWithImpl<$Res, HybridSearchResponse>;
  @useResult
  $Res call(
      {String query,
      List<HybridSearchResult> results,
      int total,
      HybridSearchMetadata metadata});

  $HybridSearchMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class _$HybridSearchResponseCopyWithImpl<$Res,
        $Val extends HybridSearchResponse>
    implements $HybridSearchResponseCopyWith<$Res> {
  _$HybridSearchResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HybridSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? results = null,
    Object? total = null,
    Object? metadata = null,
  }) {
    return _then(_value.copyWith(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      results: null == results
          ? _value.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<HybridSearchResult>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as HybridSearchMetadata,
    ) as $Val);
  }

  /// Create a copy of HybridSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HybridSearchMetadataCopyWith<$Res> get metadata {
    return $HybridSearchMetadataCopyWith<$Res>(_value.metadata, (value) {
      return _then(_value.copyWith(metadata: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HybridSearchResponseImplCopyWith<$Res>
    implements $HybridSearchResponseCopyWith<$Res> {
  factory _$$HybridSearchResponseImplCopyWith(_$HybridSearchResponseImpl value,
          $Res Function(_$HybridSearchResponseImpl) then) =
      __$$HybridSearchResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String query,
      List<HybridSearchResult> results,
      int total,
      HybridSearchMetadata metadata});

  @override
  $HybridSearchMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class __$$HybridSearchResponseImplCopyWithImpl<$Res>
    extends _$HybridSearchResponseCopyWithImpl<$Res, _$HybridSearchResponseImpl>
    implements _$$HybridSearchResponseImplCopyWith<$Res> {
  __$$HybridSearchResponseImplCopyWithImpl(_$HybridSearchResponseImpl _value,
      $Res Function(_$HybridSearchResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of HybridSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? results = null,
    Object? total = null,
    Object? metadata = null,
  }) {
    return _then(_$HybridSearchResponseImpl(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      results: null == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<HybridSearchResult>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as HybridSearchMetadata,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HybridSearchResponseImpl implements _HybridSearchResponse {
  const _$HybridSearchResponseImpl(
      {required this.query,
      required final List<HybridSearchResult> results,
      required this.total,
      required this.metadata})
      : _results = results;

  factory _$HybridSearchResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$HybridSearchResponseImplFromJson(json);

  @override
  final String query;
  final List<HybridSearchResult> _results;
  @override
  List<HybridSearchResult> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  final int total;
  @override
  final HybridSearchMetadata metadata;

  @override
  String toString() {
    return 'HybridSearchResponse(query: $query, results: $results, total: $total, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HybridSearchResponseImpl &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality().equals(other._results, _results) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, query,
      const DeepCollectionEquality().hash(_results), total, metadata);

  /// Create a copy of HybridSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HybridSearchResponseImplCopyWith<_$HybridSearchResponseImpl>
      get copyWith =>
          __$$HybridSearchResponseImplCopyWithImpl<_$HybridSearchResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HybridSearchResponseImplToJson(
      this,
    );
  }
}

abstract class _HybridSearchResponse implements HybridSearchResponse {
  const factory _HybridSearchResponse(
          {required final String query,
          required final List<HybridSearchResult> results,
          required final int total,
          required final HybridSearchMetadata metadata}) =
      _$HybridSearchResponseImpl;

  factory _HybridSearchResponse.fromJson(Map<String, dynamic> json) =
      _$HybridSearchResponseImpl.fromJson;

  @override
  String get query;
  @override
  List<HybridSearchResult> get results;
  @override
  int get total;
  @override
  HybridSearchMetadata get metadata;

  /// Create a copy of HybridSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HybridSearchResponseImplCopyWith<_$HybridSearchResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Deck _$DeckFromJson(Map<String, dynamic> json) {
  return _Deck.fromJson(json);
}

/// @nodoc
mixin _$Deck {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'game_id')
  String get gameId => throw _privateConstructorUsedError;
  @JsonKey(name: 'game_code')
  String? get gameCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'card_count')
  int get cardCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_archived')
  bool get isArchived => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'format_id')
  String? get formatId => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_id')
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'commander_id')
  String? get commanderId => throw _privateConstructorUsedError;

  /// Serializes this Deck to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Deck
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckCopyWith<Deck> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckCopyWith<$Res> {
  factory $DeckCopyWith(Deck value, $Res Function(Deck) then) =
      _$DeckCopyWithImpl<$Res, Deck>;
  @useResult
  $Res call(
      {String id,
      String name,
      @JsonKey(name: 'game_id') String gameId,
      @JsonKey(name: 'game_code') String? gameCode,
      @JsonKey(name: 'card_count') int cardCount,
      @JsonKey(name: 'is_archived') bool isArchived,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt,
      @JsonKey(name: 'format_id') String? formatId,
      String? description,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'commander_id') String? commanderId});
}

/// @nodoc
class _$DeckCopyWithImpl<$Res, $Val extends Deck>
    implements $DeckCopyWith<$Res> {
  _$DeckCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Deck
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? gameId = null,
    Object? gameCode = freezed,
    Object? cardCount = null,
    Object? isArchived = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? formatId = freezed,
    Object? description = freezed,
    Object? locationId = freezed,
    Object? commanderId = freezed,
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
      gameId: null == gameId
          ? _value.gameId
          : gameId // ignore: cast_nullable_to_non_nullable
              as String,
      gameCode: freezed == gameCode
          ? _value.gameCode
          : gameCode // ignore: cast_nullable_to_non_nullable
              as String?,
      cardCount: null == cardCount
          ? _value.cardCount
          : cardCount // ignore: cast_nullable_to_non_nullable
              as int,
      isArchived: null == isArchived
          ? _value.isArchived
          : isArchived // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      formatId: freezed == formatId
          ? _value.formatId
          : formatId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      commanderId: freezed == commanderId
          ? _value.commanderId
          : commanderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckImplCopyWith<$Res> implements $DeckCopyWith<$Res> {
  factory _$$DeckImplCopyWith(
          _$DeckImpl value, $Res Function(_$DeckImpl) then) =
      __$$DeckImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      @JsonKey(name: 'game_id') String gameId,
      @JsonKey(name: 'game_code') String? gameCode,
      @JsonKey(name: 'card_count') int cardCount,
      @JsonKey(name: 'is_archived') bool isArchived,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt,
      @JsonKey(name: 'format_id') String? formatId,
      String? description,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'commander_id') String? commanderId});
}

/// @nodoc
class __$$DeckImplCopyWithImpl<$Res>
    extends _$DeckCopyWithImpl<$Res, _$DeckImpl>
    implements _$$DeckImplCopyWith<$Res> {
  __$$DeckImplCopyWithImpl(_$DeckImpl _value, $Res Function(_$DeckImpl) _then)
      : super(_value, _then);

  /// Create a copy of Deck
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? gameId = null,
    Object? gameCode = freezed,
    Object? cardCount = null,
    Object? isArchived = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? formatId = freezed,
    Object? description = freezed,
    Object? locationId = freezed,
    Object? commanderId = freezed,
  }) {
    return _then(_$DeckImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      gameId: null == gameId
          ? _value.gameId
          : gameId // ignore: cast_nullable_to_non_nullable
              as String,
      gameCode: freezed == gameCode
          ? _value.gameCode
          : gameCode // ignore: cast_nullable_to_non_nullable
              as String?,
      cardCount: null == cardCount
          ? _value.cardCount
          : cardCount // ignore: cast_nullable_to_non_nullable
              as int,
      isArchived: null == isArchived
          ? _value.isArchived
          : isArchived // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      formatId: freezed == formatId
          ? _value.formatId
          : formatId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      commanderId: freezed == commanderId
          ? _value.commanderId
          : commanderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeckImpl implements _Deck {
  const _$DeckImpl(
      {required this.id,
      required this.name,
      @JsonKey(name: 'game_id') required this.gameId,
      @JsonKey(name: 'game_code') this.gameCode,
      @JsonKey(name: 'card_count') required this.cardCount,
      @JsonKey(name: 'is_archived') required this.isArchived,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt,
      @JsonKey(name: 'format_id') this.formatId,
      this.description,
      @JsonKey(name: 'location_id') this.locationId,
      @JsonKey(name: 'commander_id') this.commanderId});

  factory _$DeckImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeckImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'game_id')
  final String gameId;
  @override
  @JsonKey(name: 'game_code')
  final String? gameCode;
  @override
  @JsonKey(name: 'card_count')
  final int cardCount;
  @override
  @JsonKey(name: 'is_archived')
  final bool isArchived;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  @override
  @JsonKey(name: 'format_id')
  final String? formatId;
  @override
  final String? description;
  @override
  @JsonKey(name: 'location_id')
  final String? locationId;
  @override
  @JsonKey(name: 'commander_id')
  final String? commanderId;

  @override
  String toString() {
    return 'Deck(id: $id, name: $name, gameId: $gameId, gameCode: $gameCode, cardCount: $cardCount, isArchived: $isArchived, createdAt: $createdAt, updatedAt: $updatedAt, formatId: $formatId, description: $description, locationId: $locationId, commanderId: $commanderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.gameId, gameId) || other.gameId == gameId) &&
            (identical(other.gameCode, gameCode) ||
                other.gameCode == gameCode) &&
            (identical(other.cardCount, cardCount) ||
                other.cardCount == cardCount) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.formatId, formatId) ||
                other.formatId == formatId) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.commanderId, commanderId) ||
                other.commanderId == commanderId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      gameId,
      gameCode,
      cardCount,
      isArchived,
      createdAt,
      updatedAt,
      formatId,
      description,
      locationId,
      commanderId);

  /// Create a copy of Deck
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckImplCopyWith<_$DeckImpl> get copyWith =>
      __$$DeckImplCopyWithImpl<_$DeckImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeckImplToJson(
      this,
    );
  }
}

abstract class _Deck implements Deck {
  const factory _Deck(
      {required final String id,
      required final String name,
      @JsonKey(name: 'game_id') required final String gameId,
      @JsonKey(name: 'game_code') final String? gameCode,
      @JsonKey(name: 'card_count') required final int cardCount,
      @JsonKey(name: 'is_archived') required final bool isArchived,
      @JsonKey(name: 'created_at') required final String createdAt,
      @JsonKey(name: 'updated_at') required final String updatedAt,
      @JsonKey(name: 'format_id') final String? formatId,
      final String? description,
      @JsonKey(name: 'location_id') final String? locationId,
      @JsonKey(name: 'commander_id') final String? commanderId}) = _$DeckImpl;

  factory _Deck.fromJson(Map<String, dynamic> json) = _$DeckImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'game_id')
  String get gameId;
  @override
  @JsonKey(name: 'game_code')
  String? get gameCode;
  @override
  @JsonKey(name: 'card_count')
  int get cardCount;
  @override
  @JsonKey(name: 'is_archived')
  bool get isArchived;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String get updatedAt;
  @override
  @JsonKey(name: 'format_id')
  String? get formatId;
  @override
  String? get description;
  @override
  @JsonKey(name: 'location_id')
  String? get locationId;
  @override
  @JsonKey(name: 'commander_id')
  String? get commanderId;

  /// Create a copy of Deck
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckImplCopyWith<_$DeckImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateDeckRequest _$CreateDeckRequestFromJson(Map<String, dynamic> json) {
  return _CreateDeckRequest.fromJson(json);
}

/// @nodoc
mixin _$CreateDeckRequest {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'game_id')
  String get gameId => throw _privateConstructorUsedError;
  @JsonKey(name: 'format_id')
  String? get formatId => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_id')
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'commander_id')
  String? get commanderId => throw _privateConstructorUsedError;

  /// Serializes this CreateDeckRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateDeckRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateDeckRequestCopyWith<CreateDeckRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateDeckRequestCopyWith<$Res> {
  factory $CreateDeckRequestCopyWith(
          CreateDeckRequest value, $Res Function(CreateDeckRequest) then) =
      _$CreateDeckRequestCopyWithImpl<$Res, CreateDeckRequest>;
  @useResult
  $Res call(
      {String name,
      @JsonKey(name: 'game_id') String gameId,
      @JsonKey(name: 'format_id') String? formatId,
      String? description,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'commander_id') String? commanderId});
}

/// @nodoc
class _$CreateDeckRequestCopyWithImpl<$Res, $Val extends CreateDeckRequest>
    implements $CreateDeckRequestCopyWith<$Res> {
  _$CreateDeckRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateDeckRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? gameId = null,
    Object? formatId = freezed,
    Object? description = freezed,
    Object? locationId = freezed,
    Object? commanderId = freezed,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      gameId: null == gameId
          ? _value.gameId
          : gameId // ignore: cast_nullable_to_non_nullable
              as String,
      formatId: freezed == formatId
          ? _value.formatId
          : formatId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      commanderId: freezed == commanderId
          ? _value.commanderId
          : commanderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateDeckRequestImplCopyWith<$Res>
    implements $CreateDeckRequestCopyWith<$Res> {
  factory _$$CreateDeckRequestImplCopyWith(_$CreateDeckRequestImpl value,
          $Res Function(_$CreateDeckRequestImpl) then) =
      __$$CreateDeckRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      @JsonKey(name: 'game_id') String gameId,
      @JsonKey(name: 'format_id') String? formatId,
      String? description,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'commander_id') String? commanderId});
}

/// @nodoc
class __$$CreateDeckRequestImplCopyWithImpl<$Res>
    extends _$CreateDeckRequestCopyWithImpl<$Res, _$CreateDeckRequestImpl>
    implements _$$CreateDeckRequestImplCopyWith<$Res> {
  __$$CreateDeckRequestImplCopyWithImpl(_$CreateDeckRequestImpl _value,
      $Res Function(_$CreateDeckRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateDeckRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? gameId = null,
    Object? formatId = freezed,
    Object? description = freezed,
    Object? locationId = freezed,
    Object? commanderId = freezed,
  }) {
    return _then(_$CreateDeckRequestImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      gameId: null == gameId
          ? _value.gameId
          : gameId // ignore: cast_nullable_to_non_nullable
              as String,
      formatId: freezed == formatId
          ? _value.formatId
          : formatId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      commanderId: freezed == commanderId
          ? _value.commanderId
          : commanderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateDeckRequestImpl implements _CreateDeckRequest {
  const _$CreateDeckRequestImpl(
      {required this.name,
      @JsonKey(name: 'game_id') required this.gameId,
      @JsonKey(name: 'format_id') this.formatId,
      this.description,
      @JsonKey(name: 'location_id') this.locationId,
      @JsonKey(name: 'commander_id') this.commanderId});

  factory _$CreateDeckRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateDeckRequestImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'game_id')
  final String gameId;
  @override
  @JsonKey(name: 'format_id')
  final String? formatId;
  @override
  final String? description;
  @override
  @JsonKey(name: 'location_id')
  final String? locationId;
  @override
  @JsonKey(name: 'commander_id')
  final String? commanderId;

  @override
  String toString() {
    return 'CreateDeckRequest(name: $name, gameId: $gameId, formatId: $formatId, description: $description, locationId: $locationId, commanderId: $commanderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateDeckRequestImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.gameId, gameId) || other.gameId == gameId) &&
            (identical(other.formatId, formatId) ||
                other.formatId == formatId) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.commanderId, commanderId) ||
                other.commanderId == commanderId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, gameId, formatId,
      description, locationId, commanderId);

  /// Create a copy of CreateDeckRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateDeckRequestImplCopyWith<_$CreateDeckRequestImpl> get copyWith =>
      __$$CreateDeckRequestImplCopyWithImpl<_$CreateDeckRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateDeckRequestImplToJson(
      this,
    );
  }
}

abstract class _CreateDeckRequest implements CreateDeckRequest {
  const factory _CreateDeckRequest(
          {required final String name,
          @JsonKey(name: 'game_id') required final String gameId,
          @JsonKey(name: 'format_id') final String? formatId,
          final String? description,
          @JsonKey(name: 'location_id') final String? locationId,
          @JsonKey(name: 'commander_id') final String? commanderId}) =
      _$CreateDeckRequestImpl;

  factory _CreateDeckRequest.fromJson(Map<String, dynamic> json) =
      _$CreateDeckRequestImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'game_id')
  String get gameId;
  @override
  @JsonKey(name: 'format_id')
  String? get formatId;
  @override
  String? get description;
  @override
  @JsonKey(name: 'location_id')
  String? get locationId;
  @override
  @JsonKey(name: 'commander_id')
  String? get commanderId;

  /// Create a copy of CreateDeckRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateDeckRequestImplCopyWith<_$CreateDeckRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateDeckRequest _$UpdateDeckRequestFromJson(Map<String, dynamic> json) {
  return _UpdateDeckRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateDeckRequest {
  @JsonKey(includeIfNull: false)
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'description', includeIfNull: false)
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_id')
  String? get locationId =>
      throw _privateConstructorUsedError; // Can be explicitly set to null to clear
  @JsonKey(name: 'format_id', includeIfNull: false)
  String? get formatId => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_archived', includeIfNull: false)
  bool? get isArchived => throw _privateConstructorUsedError;
  @JsonKey(name: 'commander_id', includeIfNull: false)
  String? get commanderId => throw _privateConstructorUsedError;

  /// Serializes this UpdateDeckRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateDeckRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateDeckRequestCopyWith<UpdateDeckRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateDeckRequestCopyWith<$Res> {
  factory $UpdateDeckRequestCopyWith(
          UpdateDeckRequest value, $Res Function(UpdateDeckRequest) then) =
      _$UpdateDeckRequestCopyWithImpl<$Res, UpdateDeckRequest>;
  @useResult
  $Res call(
      {@JsonKey(includeIfNull: false) String? name,
      @JsonKey(name: 'description', includeIfNull: false) String? description,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'format_id', includeIfNull: false) String? formatId,
      @JsonKey(name: 'is_archived', includeIfNull: false) bool? isArchived,
      @JsonKey(name: 'commander_id', includeIfNull: false)
      String? commanderId});
}

/// @nodoc
class _$UpdateDeckRequestCopyWithImpl<$Res, $Val extends UpdateDeckRequest>
    implements $UpdateDeckRequestCopyWith<$Res> {
  _$UpdateDeckRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateDeckRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? locationId = freezed,
    Object? formatId = freezed,
    Object? isArchived = freezed,
    Object? commanderId = freezed,
  }) {
    return _then(_value.copyWith(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      formatId: freezed == formatId
          ? _value.formatId
          : formatId // ignore: cast_nullable_to_non_nullable
              as String?,
      isArchived: freezed == isArchived
          ? _value.isArchived
          : isArchived // ignore: cast_nullable_to_non_nullable
              as bool?,
      commanderId: freezed == commanderId
          ? _value.commanderId
          : commanderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateDeckRequestImplCopyWith<$Res>
    implements $UpdateDeckRequestCopyWith<$Res> {
  factory _$$UpdateDeckRequestImplCopyWith(_$UpdateDeckRequestImpl value,
          $Res Function(_$UpdateDeckRequestImpl) then) =
      __$$UpdateDeckRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(includeIfNull: false) String? name,
      @JsonKey(name: 'description', includeIfNull: false) String? description,
      @JsonKey(name: 'location_id') String? locationId,
      @JsonKey(name: 'format_id', includeIfNull: false) String? formatId,
      @JsonKey(name: 'is_archived', includeIfNull: false) bool? isArchived,
      @JsonKey(name: 'commander_id', includeIfNull: false)
      String? commanderId});
}

/// @nodoc
class __$$UpdateDeckRequestImplCopyWithImpl<$Res>
    extends _$UpdateDeckRequestCopyWithImpl<$Res, _$UpdateDeckRequestImpl>
    implements _$$UpdateDeckRequestImplCopyWith<$Res> {
  __$$UpdateDeckRequestImplCopyWithImpl(_$UpdateDeckRequestImpl _value,
      $Res Function(_$UpdateDeckRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateDeckRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? locationId = freezed,
    Object? formatId = freezed,
    Object? isArchived = freezed,
    Object? commanderId = freezed,
  }) {
    return _then(_$UpdateDeckRequestImpl(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      formatId: freezed == formatId
          ? _value.formatId
          : formatId // ignore: cast_nullable_to_non_nullable
              as String?,
      isArchived: freezed == isArchived
          ? _value.isArchived
          : isArchived // ignore: cast_nullable_to_non_nullable
              as bool?,
      commanderId: freezed == commanderId
          ? _value.commanderId
          : commanderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateDeckRequestImpl implements _UpdateDeckRequest {
  const _$UpdateDeckRequestImpl(
      {@JsonKey(includeIfNull: false) this.name,
      @JsonKey(name: 'description', includeIfNull: false) this.description,
      @JsonKey(name: 'location_id') this.locationId,
      @JsonKey(name: 'format_id', includeIfNull: false) this.formatId,
      @JsonKey(name: 'is_archived', includeIfNull: false) this.isArchived,
      @JsonKey(name: 'commander_id', includeIfNull: false) this.commanderId});

  factory _$UpdateDeckRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateDeckRequestImplFromJson(json);

  @override
  @JsonKey(includeIfNull: false)
  final String? name;
  @override
  @JsonKey(name: 'description', includeIfNull: false)
  final String? description;
  @override
  @JsonKey(name: 'location_id')
  final String? locationId;
// Can be explicitly set to null to clear
  @override
  @JsonKey(name: 'format_id', includeIfNull: false)
  final String? formatId;
  @override
  @JsonKey(name: 'is_archived', includeIfNull: false)
  final bool? isArchived;
  @override
  @JsonKey(name: 'commander_id', includeIfNull: false)
  final String? commanderId;

  @override
  String toString() {
    return 'UpdateDeckRequest(name: $name, description: $description, locationId: $locationId, formatId: $formatId, isArchived: $isArchived, commanderId: $commanderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateDeckRequestImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.formatId, formatId) ||
                other.formatId == formatId) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.commanderId, commanderId) ||
                other.commanderId == commanderId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description, locationId,
      formatId, isArchived, commanderId);

  /// Create a copy of UpdateDeckRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateDeckRequestImplCopyWith<_$UpdateDeckRequestImpl> get copyWith =>
      __$$UpdateDeckRequestImplCopyWithImpl<_$UpdateDeckRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateDeckRequestImplToJson(
      this,
    );
  }
}

abstract class _UpdateDeckRequest implements UpdateDeckRequest {
  const factory _UpdateDeckRequest(
      {@JsonKey(includeIfNull: false) final String? name,
      @JsonKey(name: 'description', includeIfNull: false)
      final String? description,
      @JsonKey(name: 'location_id') final String? locationId,
      @JsonKey(name: 'format_id', includeIfNull: false) final String? formatId,
      @JsonKey(name: 'is_archived', includeIfNull: false)
      final bool? isArchived,
      @JsonKey(name: 'commander_id', includeIfNull: false)
      final String? commanderId}) = _$UpdateDeckRequestImpl;

  factory _UpdateDeckRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateDeckRequestImpl.fromJson;

  @override
  @JsonKey(includeIfNull: false)
  String? get name;
  @override
  @JsonKey(name: 'description', includeIfNull: false)
  String? get description;
  @override
  @JsonKey(name: 'location_id')
  String? get locationId; // Can be explicitly set to null to clear
  @override
  @JsonKey(name: 'format_id', includeIfNull: false)
  String? get formatId;
  @override
  @JsonKey(name: 'is_archived', includeIfNull: false)
  bool? get isArchived;
  @override
  @JsonKey(name: 'commander_id', includeIfNull: false)
  String? get commanderId;

  /// Create a copy of UpdateDeckRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateDeckRequestImplCopyWith<_$UpdateDeckRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeckStats _$DeckStatsFromJson(Map<String, dynamic> json) {
  return _DeckStats.fromJson(json);
}

/// @nodoc
mixin _$DeckStats {
  @JsonKey(name: 'deck_id')
  String get deckId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'card_count')
  int get cardCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'item_count')
  int get itemCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'actual_card_count')
  int get actualCardCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_archived')
  bool get isArchived => throw _privateConstructorUsedError;
  @JsonKey(name: 'location_id')
  String? get locationId => throw _privateConstructorUsedError;

  /// Serializes this DeckStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeckStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckStatsCopyWith<DeckStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckStatsCopyWith<$Res> {
  factory $DeckStatsCopyWith(DeckStats value, $Res Function(DeckStats) then) =
      _$DeckStatsCopyWithImpl<$Res, DeckStats>;
  @useResult
  $Res call(
      {@JsonKey(name: 'deck_id') String deckId,
      String name,
      @JsonKey(name: 'card_count') int cardCount,
      @JsonKey(name: 'item_count') int itemCount,
      @JsonKey(name: 'actual_card_count') int actualCardCount,
      @JsonKey(name: 'is_archived') bool isArchived,
      @JsonKey(name: 'location_id') String? locationId});
}

/// @nodoc
class _$DeckStatsCopyWithImpl<$Res, $Val extends DeckStats>
    implements $DeckStatsCopyWith<$Res> {
  _$DeckStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeckStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deckId = null,
    Object? name = null,
    Object? cardCount = null,
    Object? itemCount = null,
    Object? actualCardCount = null,
    Object? isArchived = null,
    Object? locationId = freezed,
  }) {
    return _then(_value.copyWith(
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      cardCount: null == cardCount
          ? _value.cardCount
          : cardCount // ignore: cast_nullable_to_non_nullable
              as int,
      itemCount: null == itemCount
          ? _value.itemCount
          : itemCount // ignore: cast_nullable_to_non_nullable
              as int,
      actualCardCount: null == actualCardCount
          ? _value.actualCardCount
          : actualCardCount // ignore: cast_nullable_to_non_nullable
              as int,
      isArchived: null == isArchived
          ? _value.isArchived
          : isArchived // ignore: cast_nullable_to_non_nullable
              as bool,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckStatsImplCopyWith<$Res>
    implements $DeckStatsCopyWith<$Res> {
  factory _$$DeckStatsImplCopyWith(
          _$DeckStatsImpl value, $Res Function(_$DeckStatsImpl) then) =
      __$$DeckStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'deck_id') String deckId,
      String name,
      @JsonKey(name: 'card_count') int cardCount,
      @JsonKey(name: 'item_count') int itemCount,
      @JsonKey(name: 'actual_card_count') int actualCardCount,
      @JsonKey(name: 'is_archived') bool isArchived,
      @JsonKey(name: 'location_id') String? locationId});
}

/// @nodoc
class __$$DeckStatsImplCopyWithImpl<$Res>
    extends _$DeckStatsCopyWithImpl<$Res, _$DeckStatsImpl>
    implements _$$DeckStatsImplCopyWith<$Res> {
  __$$DeckStatsImplCopyWithImpl(
      _$DeckStatsImpl _value, $Res Function(_$DeckStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeckStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deckId = null,
    Object? name = null,
    Object? cardCount = null,
    Object? itemCount = null,
    Object? actualCardCount = null,
    Object? isArchived = null,
    Object? locationId = freezed,
  }) {
    return _then(_$DeckStatsImpl(
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      cardCount: null == cardCount
          ? _value.cardCount
          : cardCount // ignore: cast_nullable_to_non_nullable
              as int,
      itemCount: null == itemCount
          ? _value.itemCount
          : itemCount // ignore: cast_nullable_to_non_nullable
              as int,
      actualCardCount: null == actualCardCount
          ? _value.actualCardCount
          : actualCardCount // ignore: cast_nullable_to_non_nullable
              as int,
      isArchived: null == isArchived
          ? _value.isArchived
          : isArchived // ignore: cast_nullable_to_non_nullable
              as bool,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeckStatsImpl implements _DeckStats {
  const _$DeckStatsImpl(
      {@JsonKey(name: 'deck_id') required this.deckId,
      required this.name,
      @JsonKey(name: 'card_count') required this.cardCount,
      @JsonKey(name: 'item_count') required this.itemCount,
      @JsonKey(name: 'actual_card_count') required this.actualCardCount,
      @JsonKey(name: 'is_archived') required this.isArchived,
      @JsonKey(name: 'location_id') this.locationId});

  factory _$DeckStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeckStatsImplFromJson(json);

  @override
  @JsonKey(name: 'deck_id')
  final String deckId;
  @override
  final String name;
  @override
  @JsonKey(name: 'card_count')
  final int cardCount;
  @override
  @JsonKey(name: 'item_count')
  final int itemCount;
  @override
  @JsonKey(name: 'actual_card_count')
  final int actualCardCount;
  @override
  @JsonKey(name: 'is_archived')
  final bool isArchived;
  @override
  @JsonKey(name: 'location_id')
  final String? locationId;

  @override
  String toString() {
    return 'DeckStats(deckId: $deckId, name: $name, cardCount: $cardCount, itemCount: $itemCount, actualCardCount: $actualCardCount, isArchived: $isArchived, locationId: $locationId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckStatsImpl &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.cardCount, cardCount) ||
                other.cardCount == cardCount) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount) &&
            (identical(other.actualCardCount, actualCardCount) ||
                other.actualCardCount == actualCardCount) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deckId, name, cardCount,
      itemCount, actualCardCount, isArchived, locationId);

  /// Create a copy of DeckStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckStatsImplCopyWith<_$DeckStatsImpl> get copyWith =>
      __$$DeckStatsImplCopyWithImpl<_$DeckStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeckStatsImplToJson(
      this,
    );
  }
}

abstract class _DeckStats implements DeckStats {
  const factory _DeckStats(
      {@JsonKey(name: 'deck_id') required final String deckId,
      required final String name,
      @JsonKey(name: 'card_count') required final int cardCount,
      @JsonKey(name: 'item_count') required final int itemCount,
      @JsonKey(name: 'actual_card_count') required final int actualCardCount,
      @JsonKey(name: 'is_archived') required final bool isArchived,
      @JsonKey(name: 'location_id')
      final String? locationId}) = _$DeckStatsImpl;

  factory _DeckStats.fromJson(Map<String, dynamic> json) =
      _$DeckStatsImpl.fromJson;

  @override
  @JsonKey(name: 'deck_id')
  String get deckId;
  @override
  String get name;
  @override
  @JsonKey(name: 'card_count')
  int get cardCount;
  @override
  @JsonKey(name: 'item_count')
  int get itemCount;
  @override
  @JsonKey(name: 'actual_card_count')
  int get actualCardCount;
  @override
  @JsonKey(name: 'is_archived')
  bool get isArchived;
  @override
  @JsonKey(name: 'location_id')
  String? get locationId;

  /// Create a copy of DeckStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckStatsImplCopyWith<_$DeckStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

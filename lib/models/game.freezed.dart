// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Game _$GameFromJson(Map<String, dynamic> json) {
  return _Game.fromJson(json);
}

/// @nodoc
mixin _$Game {
  String get id => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this Game to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Game
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameCopyWith<Game> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameCopyWith<$Res> {
  factory $GameCopyWith(Game value, $Res Function(Game) then) =
      _$GameCopyWithImpl<$Res, Game>;
  @useResult
  $Res call(
      {String id,
      String code,
      String name,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class _$GameCopyWithImpl<$Res, $Val extends Game>
    implements $GameCopyWith<$Res> {
  _$GameCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Game
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? name = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GameImplCopyWith<$Res> implements $GameCopyWith<$Res> {
  factory _$$GameImplCopyWith(
          _$GameImpl value, $Res Function(_$GameImpl) then) =
      __$$GameImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String code,
      String name,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class __$$GameImplCopyWithImpl<$Res>
    extends _$GameCopyWithImpl<$Res, _$GameImpl>
    implements _$$GameImplCopyWith<$Res> {
  __$$GameImplCopyWithImpl(_$GameImpl _value, $Res Function(_$GameImpl) _then)
      : super(_value, _then);

  /// Create a copy of Game
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? name = null,
    Object? isActive = null,
  }) {
    return _then(_$GameImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GameImpl implements _Game {
  const _$GameImpl(
      {required this.id,
      required this.code,
      required this.name,
      @JsonKey(name: 'is_active') required this.isActive});

  factory _$GameImpl.fromJson(Map<String, dynamic> json) =>
      _$$GameImplFromJson(json);

  @override
  final String id;
  @override
  final String code;
  @override
  final String name;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;

  @override
  String toString() {
    return 'Game(id: $id, code: $code, name: $name, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, code, name, isActive);

  /// Create a copy of Game
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameImplCopyWith<_$GameImpl> get copyWith =>
      __$$GameImplCopyWithImpl<_$GameImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GameImplToJson(
      this,
    );
  }
}

abstract class _Game implements Game {
  const factory _Game(
      {required final String id,
      required final String code,
      required final String name,
      @JsonKey(name: 'is_active') required final bool isActive}) = _$GameImpl;

  factory _Game.fromJson(Map<String, dynamic> json) = _$GameImpl.fromJson;

  @override
  String get id;
  @override
  String get code;
  @override
  String get name;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;

  /// Create a copy of Game
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameImplCopyWith<_$GameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GameFormat _$GameFormatFromJson(Map<String, dynamic> json) {
  return _GameFormat.fromJson(json);
}

/// @nodoc
mixin _$GameFormat {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'game_id')
  String get gameId => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this GameFormat to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GameFormat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameFormatCopyWith<GameFormat> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameFormatCopyWith<$Res> {
  factory $GameFormatCopyWith(
          GameFormat value, $Res Function(GameFormat) then) =
      _$GameFormatCopyWithImpl<$Res, GameFormat>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'game_id') String gameId,
      String code,
      String name,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class _$GameFormatCopyWithImpl<$Res, $Val extends GameFormat>
    implements $GameFormatCopyWith<$Res> {
  _$GameFormatCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameFormat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? gameId = null,
    Object? code = null,
    Object? name = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      gameId: null == gameId
          ? _value.gameId
          : gameId // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GameFormatImplCopyWith<$Res>
    implements $GameFormatCopyWith<$Res> {
  factory _$$GameFormatImplCopyWith(
          _$GameFormatImpl value, $Res Function(_$GameFormatImpl) then) =
      __$$GameFormatImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'game_id') String gameId,
      String code,
      String name,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class __$$GameFormatImplCopyWithImpl<$Res>
    extends _$GameFormatCopyWithImpl<$Res, _$GameFormatImpl>
    implements _$$GameFormatImplCopyWith<$Res> {
  __$$GameFormatImplCopyWithImpl(
      _$GameFormatImpl _value, $Res Function(_$GameFormatImpl) _then)
      : super(_value, _then);

  /// Create a copy of GameFormat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? gameId = null,
    Object? code = null,
    Object? name = null,
    Object? isActive = null,
  }) {
    return _then(_$GameFormatImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      gameId: null == gameId
          ? _value.gameId
          : gameId // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GameFormatImpl implements _GameFormat {
  const _$GameFormatImpl(
      {required this.id,
      @JsonKey(name: 'game_id') required this.gameId,
      required this.code,
      required this.name,
      @JsonKey(name: 'is_active') required this.isActive});

  factory _$GameFormatImpl.fromJson(Map<String, dynamic> json) =>
      _$$GameFormatImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'game_id')
  final String gameId;
  @override
  final String code;
  @override
  final String name;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;

  @override
  String toString() {
    return 'GameFormat(id: $id, gameId: $gameId, code: $code, name: $name, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameFormatImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.gameId, gameId) || other.gameId == gameId) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, gameId, code, name, isActive);

  /// Create a copy of GameFormat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameFormatImplCopyWith<_$GameFormatImpl> get copyWith =>
      __$$GameFormatImplCopyWithImpl<_$GameFormatImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GameFormatImplToJson(
      this,
    );
  }
}

abstract class _GameFormat implements GameFormat {
  const factory _GameFormat(
          {required final String id,
          @JsonKey(name: 'game_id') required final String gameId,
          required final String code,
          required final String name,
          @JsonKey(name: 'is_active') required final bool isActive}) =
      _$GameFormatImpl;

  factory _GameFormat.fromJson(Map<String, dynamic> json) =
      _$GameFormatImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'game_id')
  String get gameId;
  @override
  String get code;
  @override
  String get name;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;

  /// Create a copy of GameFormat
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameFormatImplCopyWith<_$GameFormatImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GameConfig _$GameConfigFromJson(Map<String, dynamic> json) {
  return _GameConfig.fromJson(json);
}

/// @nodoc
mixin _$GameConfig {
  @JsonKey(name: 'game_id')
  String get gameId => throw _privateConstructorUsedError;
  @JsonKey(name: 'game_code')
  String get gameCode => throw _privateConstructorUsedError;
  List<String> get colors => throw _privateConstructorUsedError;
  @JsonKey(name: 'card_types')
  List<String> get cardTypes => throw _privateConstructorUsedError;
  List<String> get rarities => throw _privateConstructorUsedError;
  @JsonKey(name: 'basic_lands')
  List<String> get basicLands => throw _privateConstructorUsedError;
  @JsonKey(name: 'has_mana_cost')
  bool get hasManaColor => throw _privateConstructorUsedError;
  @JsonKey(name: 'has_sideboard')
  bool get hasSideboard => throw _privateConstructorUsedError;
  @JsonKey(name: 'has_commander')
  bool get hasCommander => throw _privateConstructorUsedError;

  /// Serializes this GameConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GameConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameConfigCopyWith<GameConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameConfigCopyWith<$Res> {
  factory $GameConfigCopyWith(
          GameConfig value, $Res Function(GameConfig) then) =
      _$GameConfigCopyWithImpl<$Res, GameConfig>;
  @useResult
  $Res call(
      {@JsonKey(name: 'game_id') String gameId,
      @JsonKey(name: 'game_code') String gameCode,
      List<String> colors,
      @JsonKey(name: 'card_types') List<String> cardTypes,
      List<String> rarities,
      @JsonKey(name: 'basic_lands') List<String> basicLands,
      @JsonKey(name: 'has_mana_cost') bool hasManaColor,
      @JsonKey(name: 'has_sideboard') bool hasSideboard,
      @JsonKey(name: 'has_commander') bool hasCommander});
}

/// @nodoc
class _$GameConfigCopyWithImpl<$Res, $Val extends GameConfig>
    implements $GameConfigCopyWith<$Res> {
  _$GameConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? gameId = null,
    Object? gameCode = null,
    Object? colors = null,
    Object? cardTypes = null,
    Object? rarities = null,
    Object? basicLands = null,
    Object? hasManaColor = null,
    Object? hasSideboard = null,
    Object? hasCommander = null,
  }) {
    return _then(_value.copyWith(
      gameId: null == gameId
          ? _value.gameId
          : gameId // ignore: cast_nullable_to_non_nullable
              as String,
      gameCode: null == gameCode
          ? _value.gameCode
          : gameCode // ignore: cast_nullable_to_non_nullable
              as String,
      colors: null == colors
          ? _value.colors
          : colors // ignore: cast_nullable_to_non_nullable
              as List<String>,
      cardTypes: null == cardTypes
          ? _value.cardTypes
          : cardTypes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      rarities: null == rarities
          ? _value.rarities
          : rarities // ignore: cast_nullable_to_non_nullable
              as List<String>,
      basicLands: null == basicLands
          ? _value.basicLands
          : basicLands // ignore: cast_nullable_to_non_nullable
              as List<String>,
      hasManaColor: null == hasManaColor
          ? _value.hasManaColor
          : hasManaColor // ignore: cast_nullable_to_non_nullable
              as bool,
      hasSideboard: null == hasSideboard
          ? _value.hasSideboard
          : hasSideboard // ignore: cast_nullable_to_non_nullable
              as bool,
      hasCommander: null == hasCommander
          ? _value.hasCommander
          : hasCommander // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GameConfigImplCopyWith<$Res>
    implements $GameConfigCopyWith<$Res> {
  factory _$$GameConfigImplCopyWith(
          _$GameConfigImpl value, $Res Function(_$GameConfigImpl) then) =
      __$$GameConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'game_id') String gameId,
      @JsonKey(name: 'game_code') String gameCode,
      List<String> colors,
      @JsonKey(name: 'card_types') List<String> cardTypes,
      List<String> rarities,
      @JsonKey(name: 'basic_lands') List<String> basicLands,
      @JsonKey(name: 'has_mana_cost') bool hasManaColor,
      @JsonKey(name: 'has_sideboard') bool hasSideboard,
      @JsonKey(name: 'has_commander') bool hasCommander});
}

/// @nodoc
class __$$GameConfigImplCopyWithImpl<$Res>
    extends _$GameConfigCopyWithImpl<$Res, _$GameConfigImpl>
    implements _$$GameConfigImplCopyWith<$Res> {
  __$$GameConfigImplCopyWithImpl(
      _$GameConfigImpl _value, $Res Function(_$GameConfigImpl) _then)
      : super(_value, _then);

  /// Create a copy of GameConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? gameId = null,
    Object? gameCode = null,
    Object? colors = null,
    Object? cardTypes = null,
    Object? rarities = null,
    Object? basicLands = null,
    Object? hasManaColor = null,
    Object? hasSideboard = null,
    Object? hasCommander = null,
  }) {
    return _then(_$GameConfigImpl(
      gameId: null == gameId
          ? _value.gameId
          : gameId // ignore: cast_nullable_to_non_nullable
              as String,
      gameCode: null == gameCode
          ? _value.gameCode
          : gameCode // ignore: cast_nullable_to_non_nullable
              as String,
      colors: null == colors
          ? _value._colors
          : colors // ignore: cast_nullable_to_non_nullable
              as List<String>,
      cardTypes: null == cardTypes
          ? _value._cardTypes
          : cardTypes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      rarities: null == rarities
          ? _value._rarities
          : rarities // ignore: cast_nullable_to_non_nullable
              as List<String>,
      basicLands: null == basicLands
          ? _value._basicLands
          : basicLands // ignore: cast_nullable_to_non_nullable
              as List<String>,
      hasManaColor: null == hasManaColor
          ? _value.hasManaColor
          : hasManaColor // ignore: cast_nullable_to_non_nullable
              as bool,
      hasSideboard: null == hasSideboard
          ? _value.hasSideboard
          : hasSideboard // ignore: cast_nullable_to_non_nullable
              as bool,
      hasCommander: null == hasCommander
          ? _value.hasCommander
          : hasCommander // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GameConfigImpl implements _GameConfig {
  const _$GameConfigImpl(
      {@JsonKey(name: 'game_id') required this.gameId,
      @JsonKey(name: 'game_code') required this.gameCode,
      required final List<String> colors,
      @JsonKey(name: 'card_types') required final List<String> cardTypes,
      required final List<String> rarities,
      @JsonKey(name: 'basic_lands') required final List<String> basicLands,
      @JsonKey(name: 'has_mana_cost') required this.hasManaColor,
      @JsonKey(name: 'has_sideboard') required this.hasSideboard,
      @JsonKey(name: 'has_commander') required this.hasCommander})
      : _colors = colors,
        _cardTypes = cardTypes,
        _rarities = rarities,
        _basicLands = basicLands;

  factory _$GameConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$GameConfigImplFromJson(json);

  @override
  @JsonKey(name: 'game_id')
  final String gameId;
  @override
  @JsonKey(name: 'game_code')
  final String gameCode;
  final List<String> _colors;
  @override
  List<String> get colors {
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colors);
  }

  final List<String> _cardTypes;
  @override
  @JsonKey(name: 'card_types')
  List<String> get cardTypes {
    if (_cardTypes is EqualUnmodifiableListView) return _cardTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cardTypes);
  }

  final List<String> _rarities;
  @override
  List<String> get rarities {
    if (_rarities is EqualUnmodifiableListView) return _rarities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rarities);
  }

  final List<String> _basicLands;
  @override
  @JsonKey(name: 'basic_lands')
  List<String> get basicLands {
    if (_basicLands is EqualUnmodifiableListView) return _basicLands;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_basicLands);
  }

  @override
  @JsonKey(name: 'has_mana_cost')
  final bool hasManaColor;
  @override
  @JsonKey(name: 'has_sideboard')
  final bool hasSideboard;
  @override
  @JsonKey(name: 'has_commander')
  final bool hasCommander;

  @override
  String toString() {
    return 'GameConfig(gameId: $gameId, gameCode: $gameCode, colors: $colors, cardTypes: $cardTypes, rarities: $rarities, basicLands: $basicLands, hasManaColor: $hasManaColor, hasSideboard: $hasSideboard, hasCommander: $hasCommander)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameConfigImpl &&
            (identical(other.gameId, gameId) || other.gameId == gameId) &&
            (identical(other.gameCode, gameCode) ||
                other.gameCode == gameCode) &&
            const DeepCollectionEquality().equals(other._colors, _colors) &&
            const DeepCollectionEquality()
                .equals(other._cardTypes, _cardTypes) &&
            const DeepCollectionEquality().equals(other._rarities, _rarities) &&
            const DeepCollectionEquality()
                .equals(other._basicLands, _basicLands) &&
            (identical(other.hasManaColor, hasManaColor) ||
                other.hasManaColor == hasManaColor) &&
            (identical(other.hasSideboard, hasSideboard) ||
                other.hasSideboard == hasSideboard) &&
            (identical(other.hasCommander, hasCommander) ||
                other.hasCommander == hasCommander));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      gameId,
      gameCode,
      const DeepCollectionEquality().hash(_colors),
      const DeepCollectionEquality().hash(_cardTypes),
      const DeepCollectionEquality().hash(_rarities),
      const DeepCollectionEquality().hash(_basicLands),
      hasManaColor,
      hasSideboard,
      hasCommander);

  /// Create a copy of GameConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameConfigImplCopyWith<_$GameConfigImpl> get copyWith =>
      __$$GameConfigImplCopyWithImpl<_$GameConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GameConfigImplToJson(
      this,
    );
  }
}

abstract class _GameConfig implements GameConfig {
  const factory _GameConfig(
          {@JsonKey(name: 'game_id') required final String gameId,
          @JsonKey(name: 'game_code') required final String gameCode,
          required final List<String> colors,
          @JsonKey(name: 'card_types') required final List<String> cardTypes,
          required final List<String> rarities,
          @JsonKey(name: 'basic_lands') required final List<String> basicLands,
          @JsonKey(name: 'has_mana_cost') required final bool hasManaColor,
          @JsonKey(name: 'has_sideboard') required final bool hasSideboard,
          @JsonKey(name: 'has_commander') required final bool hasCommander}) =
      _$GameConfigImpl;

  factory _GameConfig.fromJson(Map<String, dynamic> json) =
      _$GameConfigImpl.fromJson;

  @override
  @JsonKey(name: 'game_id')
  String get gameId;
  @override
  @JsonKey(name: 'game_code')
  String get gameCode;
  @override
  List<String> get colors;
  @override
  @JsonKey(name: 'card_types')
  List<String> get cardTypes;
  @override
  List<String> get rarities;
  @override
  @JsonKey(name: 'basic_lands')
  List<String> get basicLands;
  @override
  @JsonKey(name: 'has_mana_cost')
  bool get hasManaColor;
  @override
  @JsonKey(name: 'has_sideboard')
  bool get hasSideboard;
  @override
  @JsonKey(name: 'has_commander')
  bool get hasCommander;

  /// Create a copy of GameConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameConfigImplCopyWith<_$GameConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_analysis.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ManaCurvePoint _$ManaCurvePointFromJson(Map<String, dynamic> json) {
  return _ManaCurvePoint.fromJson(json);
}

/// @nodoc
mixin _$ManaCurvePoint {
  int get cmc => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  List<String> get cards => throw _privateConstructorUsedError;

  /// Serializes this ManaCurvePoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ManaCurvePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ManaCurvePointCopyWith<ManaCurvePoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ManaCurvePointCopyWith<$Res> {
  factory $ManaCurvePointCopyWith(
          ManaCurvePoint value, $Res Function(ManaCurvePoint) then) =
      _$ManaCurvePointCopyWithImpl<$Res, ManaCurvePoint>;
  @useResult
  $Res call({int cmc, int count, List<String> cards});
}

/// @nodoc
class _$ManaCurvePointCopyWithImpl<$Res, $Val extends ManaCurvePoint>
    implements $ManaCurvePointCopyWith<$Res> {
  _$ManaCurvePointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ManaCurvePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cmc = null,
    Object? count = null,
    Object? cards = null,
  }) {
    return _then(_value.copyWith(
      cmc: null == cmc
          ? _value.cmc
          : cmc // ignore: cast_nullable_to_non_nullable
              as int,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      cards: null == cards
          ? _value.cards
          : cards // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ManaCurvePointImplCopyWith<$Res>
    implements $ManaCurvePointCopyWith<$Res> {
  factory _$$ManaCurvePointImplCopyWith(_$ManaCurvePointImpl value,
          $Res Function(_$ManaCurvePointImpl) then) =
      __$$ManaCurvePointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int cmc, int count, List<String> cards});
}

/// @nodoc
class __$$ManaCurvePointImplCopyWithImpl<$Res>
    extends _$ManaCurvePointCopyWithImpl<$Res, _$ManaCurvePointImpl>
    implements _$$ManaCurvePointImplCopyWith<$Res> {
  __$$ManaCurvePointImplCopyWithImpl(
      _$ManaCurvePointImpl _value, $Res Function(_$ManaCurvePointImpl) _then)
      : super(_value, _then);

  /// Create a copy of ManaCurvePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cmc = null,
    Object? count = null,
    Object? cards = null,
  }) {
    return _then(_$ManaCurvePointImpl(
      cmc: null == cmc
          ? _value.cmc
          : cmc // ignore: cast_nullable_to_non_nullable
              as int,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      cards: null == cards
          ? _value._cards
          : cards // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ManaCurvePointImpl implements _ManaCurvePoint {
  const _$ManaCurvePointImpl(
      {required this.cmc,
      required this.count,
      required final List<String> cards})
      : _cards = cards;

  factory _$ManaCurvePointImpl.fromJson(Map<String, dynamic> json) =>
      _$$ManaCurvePointImplFromJson(json);

  @override
  final int cmc;
  @override
  final int count;
  final List<String> _cards;
  @override
  List<String> get cards {
    if (_cards is EqualUnmodifiableListView) return _cards;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cards);
  }

  @override
  String toString() {
    return 'ManaCurvePoint(cmc: $cmc, count: $count, cards: $cards)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ManaCurvePointImpl &&
            (identical(other.cmc, cmc) || other.cmc == cmc) &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other._cards, _cards));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, cmc, count, const DeepCollectionEquality().hash(_cards));

  /// Create a copy of ManaCurvePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ManaCurvePointImplCopyWith<_$ManaCurvePointImpl> get copyWith =>
      __$$ManaCurvePointImplCopyWithImpl<_$ManaCurvePointImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ManaCurvePointImplToJson(
      this,
    );
  }
}

abstract class _ManaCurvePoint implements ManaCurvePoint {
  const factory _ManaCurvePoint(
      {required final int cmc,
      required final int count,
      required final List<String> cards}) = _$ManaCurvePointImpl;

  factory _ManaCurvePoint.fromJson(Map<String, dynamic> json) =
      _$ManaCurvePointImpl.fromJson;

  @override
  int get cmc;
  @override
  int get count;
  @override
  List<String> get cards;

  /// Create a copy of ManaCurvePoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ManaCurvePointImplCopyWith<_$ManaCurvePointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ColorDistribution _$ColorDistributionFromJson(Map<String, dynamic> json) {
  return _ColorDistribution.fromJson(json);
}

/// @nodoc
mixin _$ColorDistribution {
  String get color => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  double get percentage => throw _privateConstructorUsedError;
  String get symbols => throw _privateConstructorUsedError;

  /// Serializes this ColorDistribution to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ColorDistribution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ColorDistributionCopyWith<ColorDistribution> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ColorDistributionCopyWith<$Res> {
  factory $ColorDistributionCopyWith(
          ColorDistribution value, $Res Function(ColorDistribution) then) =
      _$ColorDistributionCopyWithImpl<$Res, ColorDistribution>;
  @useResult
  $Res call({String color, int count, double percentage, String symbols});
}

/// @nodoc
class _$ColorDistributionCopyWithImpl<$Res, $Val extends ColorDistribution>
    implements $ColorDistributionCopyWith<$Res> {
  _$ColorDistributionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ColorDistribution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? color = null,
    Object? count = null,
    Object? percentage = null,
    Object? symbols = null,
  }) {
    return _then(_value.copyWith(
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      percentage: null == percentage
          ? _value.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as double,
      symbols: null == symbols
          ? _value.symbols
          : symbols // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ColorDistributionImplCopyWith<$Res>
    implements $ColorDistributionCopyWith<$Res> {
  factory _$$ColorDistributionImplCopyWith(_$ColorDistributionImpl value,
          $Res Function(_$ColorDistributionImpl) then) =
      __$$ColorDistributionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String color, int count, double percentage, String symbols});
}

/// @nodoc
class __$$ColorDistributionImplCopyWithImpl<$Res>
    extends _$ColorDistributionCopyWithImpl<$Res, _$ColorDistributionImpl>
    implements _$$ColorDistributionImplCopyWith<$Res> {
  __$$ColorDistributionImplCopyWithImpl(_$ColorDistributionImpl _value,
      $Res Function(_$ColorDistributionImpl) _then)
      : super(_value, _then);

  /// Create a copy of ColorDistribution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? color = null,
    Object? count = null,
    Object? percentage = null,
    Object? symbols = null,
  }) {
    return _then(_$ColorDistributionImpl(
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      percentage: null == percentage
          ? _value.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as double,
      symbols: null == symbols
          ? _value.symbols
          : symbols // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ColorDistributionImpl implements _ColorDistribution {
  const _$ColorDistributionImpl(
      {required this.color,
      required this.count,
      required this.percentage,
      required this.symbols});

  factory _$ColorDistributionImpl.fromJson(Map<String, dynamic> json) =>
      _$$ColorDistributionImplFromJson(json);

  @override
  final String color;
  @override
  final int count;
  @override
  final double percentage;
  @override
  final String symbols;

  @override
  String toString() {
    return 'ColorDistribution(color: $color, count: $count, percentage: $percentage, symbols: $symbols)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ColorDistributionImpl &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage) &&
            (identical(other.symbols, symbols) || other.symbols == symbols));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, color, count, percentage, symbols);

  /// Create a copy of ColorDistribution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ColorDistributionImplCopyWith<_$ColorDistributionImpl> get copyWith =>
      __$$ColorDistributionImplCopyWithImpl<_$ColorDistributionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ColorDistributionImplToJson(
      this,
    );
  }
}

abstract class _ColorDistribution implements ColorDistribution {
  const factory _ColorDistribution(
      {required final String color,
      required final int count,
      required final double percentage,
      required final String symbols}) = _$ColorDistributionImpl;

  factory _ColorDistribution.fromJson(Map<String, dynamic> json) =
      _$ColorDistributionImpl.fromJson;

  @override
  String get color;
  @override
  int get count;
  @override
  double get percentage;
  @override
  String get symbols;

  /// Create a copy of ColorDistribution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ColorDistributionImplCopyWith<_$ColorDistributionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TypeDistribution _$TypeDistributionFromJson(Map<String, dynamic> json) {
  return _TypeDistribution.fromJson(json);
}

/// @nodoc
mixin _$TypeDistribution {
  @JsonKey(name: 'type_name')
  String get typeName => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  double get percentage => throw _privateConstructorUsedError;

  /// Serializes this TypeDistribution to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TypeDistribution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TypeDistributionCopyWith<TypeDistribution> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TypeDistributionCopyWith<$Res> {
  factory $TypeDistributionCopyWith(
          TypeDistribution value, $Res Function(TypeDistribution) then) =
      _$TypeDistributionCopyWithImpl<$Res, TypeDistribution>;
  @useResult
  $Res call(
      {@JsonKey(name: 'type_name') String typeName,
      int count,
      double percentage});
}

/// @nodoc
class _$TypeDistributionCopyWithImpl<$Res, $Val extends TypeDistribution>
    implements $TypeDistributionCopyWith<$Res> {
  _$TypeDistributionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TypeDistribution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? typeName = null,
    Object? count = null,
    Object? percentage = null,
  }) {
    return _then(_value.copyWith(
      typeName: null == typeName
          ? _value.typeName
          : typeName // ignore: cast_nullable_to_non_nullable
              as String,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      percentage: null == percentage
          ? _value.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TypeDistributionImplCopyWith<$Res>
    implements $TypeDistributionCopyWith<$Res> {
  factory _$$TypeDistributionImplCopyWith(_$TypeDistributionImpl value,
          $Res Function(_$TypeDistributionImpl) then) =
      __$$TypeDistributionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'type_name') String typeName,
      int count,
      double percentage});
}

/// @nodoc
class __$$TypeDistributionImplCopyWithImpl<$Res>
    extends _$TypeDistributionCopyWithImpl<$Res, _$TypeDistributionImpl>
    implements _$$TypeDistributionImplCopyWith<$Res> {
  __$$TypeDistributionImplCopyWithImpl(_$TypeDistributionImpl _value,
      $Res Function(_$TypeDistributionImpl) _then)
      : super(_value, _then);

  /// Create a copy of TypeDistribution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? typeName = null,
    Object? count = null,
    Object? percentage = null,
  }) {
    return _then(_$TypeDistributionImpl(
      typeName: null == typeName
          ? _value.typeName
          : typeName // ignore: cast_nullable_to_non_nullable
              as String,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      percentage: null == percentage
          ? _value.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TypeDistributionImpl implements _TypeDistribution {
  const _$TypeDistributionImpl(
      {@JsonKey(name: 'type_name') required this.typeName,
      required this.count,
      required this.percentage});

  factory _$TypeDistributionImpl.fromJson(Map<String, dynamic> json) =>
      _$$TypeDistributionImplFromJson(json);

  @override
  @JsonKey(name: 'type_name')
  final String typeName;
  @override
  final int count;
  @override
  final double percentage;

  @override
  String toString() {
    return 'TypeDistribution(typeName: $typeName, count: $count, percentage: $percentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TypeDistributionImpl &&
            (identical(other.typeName, typeName) ||
                other.typeName == typeName) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, typeName, count, percentage);

  /// Create a copy of TypeDistribution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TypeDistributionImplCopyWith<_$TypeDistributionImpl> get copyWith =>
      __$$TypeDistributionImplCopyWithImpl<_$TypeDistributionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TypeDistributionImplToJson(
      this,
    );
  }
}

abstract class _TypeDistribution implements TypeDistribution {
  const factory _TypeDistribution(
      {@JsonKey(name: 'type_name') required final String typeName,
      required final int count,
      required final double percentage}) = _$TypeDistributionImpl;

  factory _TypeDistribution.fromJson(Map<String, dynamic> json) =
      _$TypeDistributionImpl.fromJson;

  @override
  @JsonKey(name: 'type_name')
  String get typeName;
  @override
  int get count;
  @override
  double get percentage;

  /// Create a copy of TypeDistribution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TypeDistributionImplCopyWith<_$TypeDistributionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeckAnalysis _$DeckAnalysisFromJson(Map<String, dynamic> json) {
  return _DeckAnalysis.fromJson(json);
}

/// @nodoc
mixin _$DeckAnalysis {
  @JsonKey(name: 'deck_id')
  String get deckId => throw _privateConstructorUsedError;
  @JsonKey(name: 'deck_name')
  String get deckName => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_cards')
  int get totalCards => throw _privateConstructorUsedError;
  @JsonKey(name: 'unique_cards')
  int get uniqueCards => throw _privateConstructorUsedError;
  @JsonKey(name: 'mana_curve')
  List<ManaCurvePoint> get manaCurve => throw _privateConstructorUsedError;
  @JsonKey(name: 'average_cmc')
  double get averageCmc => throw _privateConstructorUsedError;
  @JsonKey(name: 'color_distribution')
  List<ColorDistribution> get colorDistribution =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'color_identity')
  List<String> get colorIdentity => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_distribution')
  List<TypeDistribution> get typeDistribution =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'land_count')
  int get landCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'creature_count')
  int get creatureCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'spell_count')
  int get spellCount => throw _privateConstructorUsedError;
  String? get commander => throw _privateConstructorUsedError;
  @JsonKey(name: 'estimated_price_usd')
  double? get estimatedPriceUsd => throw _privateConstructorUsedError;

  /// Serializes this DeckAnalysis to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeckAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckAnalysisCopyWith<DeckAnalysis> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckAnalysisCopyWith<$Res> {
  factory $DeckAnalysisCopyWith(
          DeckAnalysis value, $Res Function(DeckAnalysis) then) =
      _$DeckAnalysisCopyWithImpl<$Res, DeckAnalysis>;
  @useResult
  $Res call(
      {@JsonKey(name: 'deck_id') String deckId,
      @JsonKey(name: 'deck_name') String deckName,
      @JsonKey(name: 'total_cards') int totalCards,
      @JsonKey(name: 'unique_cards') int uniqueCards,
      @JsonKey(name: 'mana_curve') List<ManaCurvePoint> manaCurve,
      @JsonKey(name: 'average_cmc') double averageCmc,
      @JsonKey(name: 'color_distribution')
      List<ColorDistribution> colorDistribution,
      @JsonKey(name: 'color_identity') List<String> colorIdentity,
      @JsonKey(name: 'type_distribution')
      List<TypeDistribution> typeDistribution,
      @JsonKey(name: 'land_count') int landCount,
      @JsonKey(name: 'creature_count') int creatureCount,
      @JsonKey(name: 'spell_count') int spellCount,
      String? commander,
      @JsonKey(name: 'estimated_price_usd') double? estimatedPriceUsd});
}

/// @nodoc
class _$DeckAnalysisCopyWithImpl<$Res, $Val extends DeckAnalysis>
    implements $DeckAnalysisCopyWith<$Res> {
  _$DeckAnalysisCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeckAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deckId = null,
    Object? deckName = null,
    Object? totalCards = null,
    Object? uniqueCards = null,
    Object? manaCurve = null,
    Object? averageCmc = null,
    Object? colorDistribution = null,
    Object? colorIdentity = null,
    Object? typeDistribution = null,
    Object? landCount = null,
    Object? creatureCount = null,
    Object? spellCount = null,
    Object? commander = freezed,
    Object? estimatedPriceUsd = freezed,
  }) {
    return _then(_value.copyWith(
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      deckName: null == deckName
          ? _value.deckName
          : deckName // ignore: cast_nullable_to_non_nullable
              as String,
      totalCards: null == totalCards
          ? _value.totalCards
          : totalCards // ignore: cast_nullable_to_non_nullable
              as int,
      uniqueCards: null == uniqueCards
          ? _value.uniqueCards
          : uniqueCards // ignore: cast_nullable_to_non_nullable
              as int,
      manaCurve: null == manaCurve
          ? _value.manaCurve
          : manaCurve // ignore: cast_nullable_to_non_nullable
              as List<ManaCurvePoint>,
      averageCmc: null == averageCmc
          ? _value.averageCmc
          : averageCmc // ignore: cast_nullable_to_non_nullable
              as double,
      colorDistribution: null == colorDistribution
          ? _value.colorDistribution
          : colorDistribution // ignore: cast_nullable_to_non_nullable
              as List<ColorDistribution>,
      colorIdentity: null == colorIdentity
          ? _value.colorIdentity
          : colorIdentity // ignore: cast_nullable_to_non_nullable
              as List<String>,
      typeDistribution: null == typeDistribution
          ? _value.typeDistribution
          : typeDistribution // ignore: cast_nullable_to_non_nullable
              as List<TypeDistribution>,
      landCount: null == landCount
          ? _value.landCount
          : landCount // ignore: cast_nullable_to_non_nullable
              as int,
      creatureCount: null == creatureCount
          ? _value.creatureCount
          : creatureCount // ignore: cast_nullable_to_non_nullable
              as int,
      spellCount: null == spellCount
          ? _value.spellCount
          : spellCount // ignore: cast_nullable_to_non_nullable
              as int,
      commander: freezed == commander
          ? _value.commander
          : commander // ignore: cast_nullable_to_non_nullable
              as String?,
      estimatedPriceUsd: freezed == estimatedPriceUsd
          ? _value.estimatedPriceUsd
          : estimatedPriceUsd // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckAnalysisImplCopyWith<$Res>
    implements $DeckAnalysisCopyWith<$Res> {
  factory _$$DeckAnalysisImplCopyWith(
          _$DeckAnalysisImpl value, $Res Function(_$DeckAnalysisImpl) then) =
      __$$DeckAnalysisImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'deck_id') String deckId,
      @JsonKey(name: 'deck_name') String deckName,
      @JsonKey(name: 'total_cards') int totalCards,
      @JsonKey(name: 'unique_cards') int uniqueCards,
      @JsonKey(name: 'mana_curve') List<ManaCurvePoint> manaCurve,
      @JsonKey(name: 'average_cmc') double averageCmc,
      @JsonKey(name: 'color_distribution')
      List<ColorDistribution> colorDistribution,
      @JsonKey(name: 'color_identity') List<String> colorIdentity,
      @JsonKey(name: 'type_distribution')
      List<TypeDistribution> typeDistribution,
      @JsonKey(name: 'land_count') int landCount,
      @JsonKey(name: 'creature_count') int creatureCount,
      @JsonKey(name: 'spell_count') int spellCount,
      String? commander,
      @JsonKey(name: 'estimated_price_usd') double? estimatedPriceUsd});
}

/// @nodoc
class __$$DeckAnalysisImplCopyWithImpl<$Res>
    extends _$DeckAnalysisCopyWithImpl<$Res, _$DeckAnalysisImpl>
    implements _$$DeckAnalysisImplCopyWith<$Res> {
  __$$DeckAnalysisImplCopyWithImpl(
      _$DeckAnalysisImpl _value, $Res Function(_$DeckAnalysisImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeckAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deckId = null,
    Object? deckName = null,
    Object? totalCards = null,
    Object? uniqueCards = null,
    Object? manaCurve = null,
    Object? averageCmc = null,
    Object? colorDistribution = null,
    Object? colorIdentity = null,
    Object? typeDistribution = null,
    Object? landCount = null,
    Object? creatureCount = null,
    Object? spellCount = null,
    Object? commander = freezed,
    Object? estimatedPriceUsd = freezed,
  }) {
    return _then(_$DeckAnalysisImpl(
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      deckName: null == deckName
          ? _value.deckName
          : deckName // ignore: cast_nullable_to_non_nullable
              as String,
      totalCards: null == totalCards
          ? _value.totalCards
          : totalCards // ignore: cast_nullable_to_non_nullable
              as int,
      uniqueCards: null == uniqueCards
          ? _value.uniqueCards
          : uniqueCards // ignore: cast_nullable_to_non_nullable
              as int,
      manaCurve: null == manaCurve
          ? _value._manaCurve
          : manaCurve // ignore: cast_nullable_to_non_nullable
              as List<ManaCurvePoint>,
      averageCmc: null == averageCmc
          ? _value.averageCmc
          : averageCmc // ignore: cast_nullable_to_non_nullable
              as double,
      colorDistribution: null == colorDistribution
          ? _value._colorDistribution
          : colorDistribution // ignore: cast_nullable_to_non_nullable
              as List<ColorDistribution>,
      colorIdentity: null == colorIdentity
          ? _value._colorIdentity
          : colorIdentity // ignore: cast_nullable_to_non_nullable
              as List<String>,
      typeDistribution: null == typeDistribution
          ? _value._typeDistribution
          : typeDistribution // ignore: cast_nullable_to_non_nullable
              as List<TypeDistribution>,
      landCount: null == landCount
          ? _value.landCount
          : landCount // ignore: cast_nullable_to_non_nullable
              as int,
      creatureCount: null == creatureCount
          ? _value.creatureCount
          : creatureCount // ignore: cast_nullable_to_non_nullable
              as int,
      spellCount: null == spellCount
          ? _value.spellCount
          : spellCount // ignore: cast_nullable_to_non_nullable
              as int,
      commander: freezed == commander
          ? _value.commander
          : commander // ignore: cast_nullable_to_non_nullable
              as String?,
      estimatedPriceUsd: freezed == estimatedPriceUsd
          ? _value.estimatedPriceUsd
          : estimatedPriceUsd // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeckAnalysisImpl implements _DeckAnalysis {
  const _$DeckAnalysisImpl(
      {@JsonKey(name: 'deck_id') required this.deckId,
      @JsonKey(name: 'deck_name') required this.deckName,
      @JsonKey(name: 'total_cards') required this.totalCards,
      @JsonKey(name: 'unique_cards') required this.uniqueCards,
      @JsonKey(name: 'mana_curve')
      required final List<ManaCurvePoint> manaCurve,
      @JsonKey(name: 'average_cmc') required this.averageCmc,
      @JsonKey(name: 'color_distribution')
      required final List<ColorDistribution> colorDistribution,
      @JsonKey(name: 'color_identity')
      required final List<String> colorIdentity,
      @JsonKey(name: 'type_distribution')
      required final List<TypeDistribution> typeDistribution,
      @JsonKey(name: 'land_count') required this.landCount,
      @JsonKey(name: 'creature_count') required this.creatureCount,
      @JsonKey(name: 'spell_count') required this.spellCount,
      this.commander,
      @JsonKey(name: 'estimated_price_usd') this.estimatedPriceUsd})
      : _manaCurve = manaCurve,
        _colorDistribution = colorDistribution,
        _colorIdentity = colorIdentity,
        _typeDistribution = typeDistribution;

  factory _$DeckAnalysisImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeckAnalysisImplFromJson(json);

  @override
  @JsonKey(name: 'deck_id')
  final String deckId;
  @override
  @JsonKey(name: 'deck_name')
  final String deckName;
  @override
  @JsonKey(name: 'total_cards')
  final int totalCards;
  @override
  @JsonKey(name: 'unique_cards')
  final int uniqueCards;
  final List<ManaCurvePoint> _manaCurve;
  @override
  @JsonKey(name: 'mana_curve')
  List<ManaCurvePoint> get manaCurve {
    if (_manaCurve is EqualUnmodifiableListView) return _manaCurve;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_manaCurve);
  }

  @override
  @JsonKey(name: 'average_cmc')
  final double averageCmc;
  final List<ColorDistribution> _colorDistribution;
  @override
  @JsonKey(name: 'color_distribution')
  List<ColorDistribution> get colorDistribution {
    if (_colorDistribution is EqualUnmodifiableListView)
      return _colorDistribution;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colorDistribution);
  }

  final List<String> _colorIdentity;
  @override
  @JsonKey(name: 'color_identity')
  List<String> get colorIdentity {
    if (_colorIdentity is EqualUnmodifiableListView) return _colorIdentity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colorIdentity);
  }

  final List<TypeDistribution> _typeDistribution;
  @override
  @JsonKey(name: 'type_distribution')
  List<TypeDistribution> get typeDistribution {
    if (_typeDistribution is EqualUnmodifiableListView)
      return _typeDistribution;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_typeDistribution);
  }

  @override
  @JsonKey(name: 'land_count')
  final int landCount;
  @override
  @JsonKey(name: 'creature_count')
  final int creatureCount;
  @override
  @JsonKey(name: 'spell_count')
  final int spellCount;
  @override
  final String? commander;
  @override
  @JsonKey(name: 'estimated_price_usd')
  final double? estimatedPriceUsd;

  @override
  String toString() {
    return 'DeckAnalysis(deckId: $deckId, deckName: $deckName, totalCards: $totalCards, uniqueCards: $uniqueCards, manaCurve: $manaCurve, averageCmc: $averageCmc, colorDistribution: $colorDistribution, colorIdentity: $colorIdentity, typeDistribution: $typeDistribution, landCount: $landCount, creatureCount: $creatureCount, spellCount: $spellCount, commander: $commander, estimatedPriceUsd: $estimatedPriceUsd)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckAnalysisImpl &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.deckName, deckName) ||
                other.deckName == deckName) &&
            (identical(other.totalCards, totalCards) ||
                other.totalCards == totalCards) &&
            (identical(other.uniqueCards, uniqueCards) ||
                other.uniqueCards == uniqueCards) &&
            const DeepCollectionEquality()
                .equals(other._manaCurve, _manaCurve) &&
            (identical(other.averageCmc, averageCmc) ||
                other.averageCmc == averageCmc) &&
            const DeepCollectionEquality()
                .equals(other._colorDistribution, _colorDistribution) &&
            const DeepCollectionEquality()
                .equals(other._colorIdentity, _colorIdentity) &&
            const DeepCollectionEquality()
                .equals(other._typeDistribution, _typeDistribution) &&
            (identical(other.landCount, landCount) ||
                other.landCount == landCount) &&
            (identical(other.creatureCount, creatureCount) ||
                other.creatureCount == creatureCount) &&
            (identical(other.spellCount, spellCount) ||
                other.spellCount == spellCount) &&
            (identical(other.commander, commander) ||
                other.commander == commander) &&
            (identical(other.estimatedPriceUsd, estimatedPriceUsd) ||
                other.estimatedPriceUsd == estimatedPriceUsd));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      deckId,
      deckName,
      totalCards,
      uniqueCards,
      const DeepCollectionEquality().hash(_manaCurve),
      averageCmc,
      const DeepCollectionEquality().hash(_colorDistribution),
      const DeepCollectionEquality().hash(_colorIdentity),
      const DeepCollectionEquality().hash(_typeDistribution),
      landCount,
      creatureCount,
      spellCount,
      commander,
      estimatedPriceUsd);

  /// Create a copy of DeckAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckAnalysisImplCopyWith<_$DeckAnalysisImpl> get copyWith =>
      __$$DeckAnalysisImplCopyWithImpl<_$DeckAnalysisImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeckAnalysisImplToJson(
      this,
    );
  }
}

abstract class _DeckAnalysis implements DeckAnalysis {
  const factory _DeckAnalysis(
      {@JsonKey(name: 'deck_id') required final String deckId,
      @JsonKey(name: 'deck_name') required final String deckName,
      @JsonKey(name: 'total_cards') required final int totalCards,
      @JsonKey(name: 'unique_cards') required final int uniqueCards,
      @JsonKey(name: 'mana_curve')
      required final List<ManaCurvePoint> manaCurve,
      @JsonKey(name: 'average_cmc') required final double averageCmc,
      @JsonKey(name: 'color_distribution')
      required final List<ColorDistribution> colorDistribution,
      @JsonKey(name: 'color_identity')
      required final List<String> colorIdentity,
      @JsonKey(name: 'type_distribution')
      required final List<TypeDistribution> typeDistribution,
      @JsonKey(name: 'land_count') required final int landCount,
      @JsonKey(name: 'creature_count') required final int creatureCount,
      @JsonKey(name: 'spell_count') required final int spellCount,
      final String? commander,
      @JsonKey(name: 'estimated_price_usd')
      final double? estimatedPriceUsd}) = _$DeckAnalysisImpl;

  factory _DeckAnalysis.fromJson(Map<String, dynamic> json) =
      _$DeckAnalysisImpl.fromJson;

  @override
  @JsonKey(name: 'deck_id')
  String get deckId;
  @override
  @JsonKey(name: 'deck_name')
  String get deckName;
  @override
  @JsonKey(name: 'total_cards')
  int get totalCards;
  @override
  @JsonKey(name: 'unique_cards')
  int get uniqueCards;
  @override
  @JsonKey(name: 'mana_curve')
  List<ManaCurvePoint> get manaCurve;
  @override
  @JsonKey(name: 'average_cmc')
  double get averageCmc;
  @override
  @JsonKey(name: 'color_distribution')
  List<ColorDistribution> get colorDistribution;
  @override
  @JsonKey(name: 'color_identity')
  List<String> get colorIdentity;
  @override
  @JsonKey(name: 'type_distribution')
  List<TypeDistribution> get typeDistribution;
  @override
  @JsonKey(name: 'land_count')
  int get landCount;
  @override
  @JsonKey(name: 'creature_count')
  int get creatureCount;
  @override
  @JsonKey(name: 'spell_count')
  int get spellCount;
  @override
  String? get commander;
  @override
  @JsonKey(name: 'estimated_price_usd')
  double? get estimatedPriceUsd;

  /// Create a copy of DeckAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckAnalysisImplCopyWith<_$DeckAnalysisImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

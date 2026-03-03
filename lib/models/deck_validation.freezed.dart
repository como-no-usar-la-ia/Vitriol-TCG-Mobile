// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_validation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ValidationIssue _$ValidationIssueFromJson(Map<String, dynamic> json) {
  return _ValidationIssue.fromJson(json);
}

/// @nodoc
mixin _$ValidationIssue {
  String get severity =>
      throw _privateConstructorUsedError; // "error"|"warning"|"info"
  String get code => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  Map<String, dynamic> get details => throw _privateConstructorUsedError;

  /// Serializes this ValidationIssue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ValidationIssue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ValidationIssueCopyWith<ValidationIssue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ValidationIssueCopyWith<$Res> {
  factory $ValidationIssueCopyWith(
          ValidationIssue value, $Res Function(ValidationIssue) then) =
      _$ValidationIssueCopyWithImpl<$Res, ValidationIssue>;
  @useResult
  $Res call(
      {String severity,
      String code,
      String message,
      Map<String, dynamic> details});
}

/// @nodoc
class _$ValidationIssueCopyWithImpl<$Res, $Val extends ValidationIssue>
    implements $ValidationIssueCopyWith<$Res> {
  _$ValidationIssueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ValidationIssue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? severity = null,
    Object? code = null,
    Object? message = null,
    Object? details = null,
  }) {
    return _then(_value.copyWith(
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      details: null == details
          ? _value.details
          : details // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ValidationIssueImplCopyWith<$Res>
    implements $ValidationIssueCopyWith<$Res> {
  factory _$$ValidationIssueImplCopyWith(_$ValidationIssueImpl value,
          $Res Function(_$ValidationIssueImpl) then) =
      __$$ValidationIssueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String severity,
      String code,
      String message,
      Map<String, dynamic> details});
}

/// @nodoc
class __$$ValidationIssueImplCopyWithImpl<$Res>
    extends _$ValidationIssueCopyWithImpl<$Res, _$ValidationIssueImpl>
    implements _$$ValidationIssueImplCopyWith<$Res> {
  __$$ValidationIssueImplCopyWithImpl(
      _$ValidationIssueImpl _value, $Res Function(_$ValidationIssueImpl) _then)
      : super(_value, _then);

  /// Create a copy of ValidationIssue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? severity = null,
    Object? code = null,
    Object? message = null,
    Object? details = null,
  }) {
    return _then(_$ValidationIssueImpl(
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      details: null == details
          ? _value._details
          : details // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ValidationIssueImpl implements _ValidationIssue {
  const _$ValidationIssueImpl(
      {required this.severity,
      required this.code,
      required this.message,
      required final Map<String, dynamic> details})
      : _details = details;

  factory _$ValidationIssueImpl.fromJson(Map<String, dynamic> json) =>
      _$$ValidationIssueImplFromJson(json);

  @override
  final String severity;
// "error"|"warning"|"info"
  @override
  final String code;
  @override
  final String message;
  final Map<String, dynamic> _details;
  @override
  Map<String, dynamic> get details {
    if (_details is EqualUnmodifiableMapView) return _details;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_details);
  }

  @override
  String toString() {
    return 'ValidationIssue(severity: $severity, code: $code, message: $message, details: $details)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValidationIssueImpl &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._details, _details));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, severity, code, message,
      const DeepCollectionEquality().hash(_details));

  /// Create a copy of ValidationIssue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ValidationIssueImplCopyWith<_$ValidationIssueImpl> get copyWith =>
      __$$ValidationIssueImplCopyWithImpl<_$ValidationIssueImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ValidationIssueImplToJson(
      this,
    );
  }
}

abstract class _ValidationIssue implements ValidationIssue {
  const factory _ValidationIssue(
      {required final String severity,
      required final String code,
      required final String message,
      required final Map<String, dynamic> details}) = _$ValidationIssueImpl;

  factory _ValidationIssue.fromJson(Map<String, dynamic> json) =
      _$ValidationIssueImpl.fromJson;

  @override
  String get severity; // "error"|"warning"|"info"
  @override
  String get code;
  @override
  String get message;
  @override
  Map<String, dynamic> get details;

  /// Create a copy of ValidationIssue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ValidationIssueImplCopyWith<_$ValidationIssueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeckValidation _$DeckValidationFromJson(Map<String, dynamic> json) {
  return _DeckValidation.fromJson(json);
}

/// @nodoc
mixin _$DeckValidation {
  @JsonKey(name: 'deck_id')
  String get deckId => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_valid')
  bool get isValid => throw _privateConstructorUsedError;
  @JsonKey(name: 'format_name')
  String get formatName => throw _privateConstructorUsedError;
  List<ValidationIssue> get issues => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_cards')
  int get totalCards => throw _privateConstructorUsedError;
  @JsonKey(name: 'unique_cards')
  int get uniqueCards => throw _privateConstructorUsedError;
  String? get commander => throw _privateConstructorUsedError;

  /// Serializes this DeckValidation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeckValidation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeckValidationCopyWith<DeckValidation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeckValidationCopyWith<$Res> {
  factory $DeckValidationCopyWith(
          DeckValidation value, $Res Function(DeckValidation) then) =
      _$DeckValidationCopyWithImpl<$Res, DeckValidation>;
  @useResult
  $Res call(
      {@JsonKey(name: 'deck_id') String deckId,
      @JsonKey(name: 'is_valid') bool isValid,
      @JsonKey(name: 'format_name') String formatName,
      List<ValidationIssue> issues,
      @JsonKey(name: 'total_cards') int totalCards,
      @JsonKey(name: 'unique_cards') int uniqueCards,
      String? commander});
}

/// @nodoc
class _$DeckValidationCopyWithImpl<$Res, $Val extends DeckValidation>
    implements $DeckValidationCopyWith<$Res> {
  _$DeckValidationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeckValidation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deckId = null,
    Object? isValid = null,
    Object? formatName = null,
    Object? issues = null,
    Object? totalCards = null,
    Object? uniqueCards = null,
    Object? commander = freezed,
  }) {
    return _then(_value.copyWith(
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      isValid: null == isValid
          ? _value.isValid
          : isValid // ignore: cast_nullable_to_non_nullable
              as bool,
      formatName: null == formatName
          ? _value.formatName
          : formatName // ignore: cast_nullable_to_non_nullable
              as String,
      issues: null == issues
          ? _value.issues
          : issues // ignore: cast_nullable_to_non_nullable
              as List<ValidationIssue>,
      totalCards: null == totalCards
          ? _value.totalCards
          : totalCards // ignore: cast_nullable_to_non_nullable
              as int,
      uniqueCards: null == uniqueCards
          ? _value.uniqueCards
          : uniqueCards // ignore: cast_nullable_to_non_nullable
              as int,
      commander: freezed == commander
          ? _value.commander
          : commander // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeckValidationImplCopyWith<$Res>
    implements $DeckValidationCopyWith<$Res> {
  factory _$$DeckValidationImplCopyWith(_$DeckValidationImpl value,
          $Res Function(_$DeckValidationImpl) then) =
      __$$DeckValidationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'deck_id') String deckId,
      @JsonKey(name: 'is_valid') bool isValid,
      @JsonKey(name: 'format_name') String formatName,
      List<ValidationIssue> issues,
      @JsonKey(name: 'total_cards') int totalCards,
      @JsonKey(name: 'unique_cards') int uniqueCards,
      String? commander});
}

/// @nodoc
class __$$DeckValidationImplCopyWithImpl<$Res>
    extends _$DeckValidationCopyWithImpl<$Res, _$DeckValidationImpl>
    implements _$$DeckValidationImplCopyWith<$Res> {
  __$$DeckValidationImplCopyWithImpl(
      _$DeckValidationImpl _value, $Res Function(_$DeckValidationImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeckValidation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deckId = null,
    Object? isValid = null,
    Object? formatName = null,
    Object? issues = null,
    Object? totalCards = null,
    Object? uniqueCards = null,
    Object? commander = freezed,
  }) {
    return _then(_$DeckValidationImpl(
      deckId: null == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String,
      isValid: null == isValid
          ? _value.isValid
          : isValid // ignore: cast_nullable_to_non_nullable
              as bool,
      formatName: null == formatName
          ? _value.formatName
          : formatName // ignore: cast_nullable_to_non_nullable
              as String,
      issues: null == issues
          ? _value._issues
          : issues // ignore: cast_nullable_to_non_nullable
              as List<ValidationIssue>,
      totalCards: null == totalCards
          ? _value.totalCards
          : totalCards // ignore: cast_nullable_to_non_nullable
              as int,
      uniqueCards: null == uniqueCards
          ? _value.uniqueCards
          : uniqueCards // ignore: cast_nullable_to_non_nullable
              as int,
      commander: freezed == commander
          ? _value.commander
          : commander // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeckValidationImpl implements _DeckValidation {
  const _$DeckValidationImpl(
      {@JsonKey(name: 'deck_id') required this.deckId,
      @JsonKey(name: 'is_valid') required this.isValid,
      @JsonKey(name: 'format_name') required this.formatName,
      required final List<ValidationIssue> issues,
      @JsonKey(name: 'total_cards') required this.totalCards,
      @JsonKey(name: 'unique_cards') required this.uniqueCards,
      this.commander})
      : _issues = issues;

  factory _$DeckValidationImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeckValidationImplFromJson(json);

  @override
  @JsonKey(name: 'deck_id')
  final String deckId;
  @override
  @JsonKey(name: 'is_valid')
  final bool isValid;
  @override
  @JsonKey(name: 'format_name')
  final String formatName;
  final List<ValidationIssue> _issues;
  @override
  List<ValidationIssue> get issues {
    if (_issues is EqualUnmodifiableListView) return _issues;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_issues);
  }

  @override
  @JsonKey(name: 'total_cards')
  final int totalCards;
  @override
  @JsonKey(name: 'unique_cards')
  final int uniqueCards;
  @override
  final String? commander;

  @override
  String toString() {
    return 'DeckValidation(deckId: $deckId, isValid: $isValid, formatName: $formatName, issues: $issues, totalCards: $totalCards, uniqueCards: $uniqueCards, commander: $commander)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeckValidationImpl &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.isValid, isValid) || other.isValid == isValid) &&
            (identical(other.formatName, formatName) ||
                other.formatName == formatName) &&
            const DeepCollectionEquality().equals(other._issues, _issues) &&
            (identical(other.totalCards, totalCards) ||
                other.totalCards == totalCards) &&
            (identical(other.uniqueCards, uniqueCards) ||
                other.uniqueCards == uniqueCards) &&
            (identical(other.commander, commander) ||
                other.commander == commander));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      deckId,
      isValid,
      formatName,
      const DeepCollectionEquality().hash(_issues),
      totalCards,
      uniqueCards,
      commander);

  /// Create a copy of DeckValidation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeckValidationImplCopyWith<_$DeckValidationImpl> get copyWith =>
      __$$DeckValidationImplCopyWithImpl<_$DeckValidationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeckValidationImplToJson(
      this,
    );
  }
}

abstract class _DeckValidation implements DeckValidation {
  const factory _DeckValidation(
      {@JsonKey(name: 'deck_id') required final String deckId,
      @JsonKey(name: 'is_valid') required final bool isValid,
      @JsonKey(name: 'format_name') required final String formatName,
      required final List<ValidationIssue> issues,
      @JsonKey(name: 'total_cards') required final int totalCards,
      @JsonKey(name: 'unique_cards') required final int uniqueCards,
      final String? commander}) = _$DeckValidationImpl;

  factory _DeckValidation.fromJson(Map<String, dynamic> json) =
      _$DeckValidationImpl.fromJson;

  @override
  @JsonKey(name: 'deck_id')
  String get deckId;
  @override
  @JsonKey(name: 'is_valid')
  bool get isValid;
  @override
  @JsonKey(name: 'format_name')
  String get formatName;
  @override
  List<ValidationIssue> get issues;
  @override
  @JsonKey(name: 'total_cards')
  int get totalCards;
  @override
  @JsonKey(name: 'unique_cards')
  int get uniqueCards;
  @override
  String? get commander;

  /// Create a copy of DeckValidation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeckValidationImplCopyWith<_$DeckValidationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

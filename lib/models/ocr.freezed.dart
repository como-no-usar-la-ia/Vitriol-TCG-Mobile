// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ocr.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OcrCandidate _$OcrCandidateFromJson(Map<String, dynamic> json) {
  return _OcrCandidate.fromJson(json);
}

/// @nodoc
mixin _$OcrCandidate {
  String get text => throw _privateConstructorUsedError;
  double? get confidence => throw _privateConstructorUsedError;

  /// Serializes this OcrCandidate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OcrCandidate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OcrCandidateCopyWith<OcrCandidate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OcrCandidateCopyWith<$Res> {
  factory $OcrCandidateCopyWith(
          OcrCandidate value, $Res Function(OcrCandidate) then) =
      _$OcrCandidateCopyWithImpl<$Res, OcrCandidate>;
  @useResult
  $Res call({String text, double? confidence});
}

/// @nodoc
class _$OcrCandidateCopyWithImpl<$Res, $Val extends OcrCandidate>
    implements $OcrCandidateCopyWith<$Res> {
  _$OcrCandidateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OcrCandidate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? confidence = freezed,
  }) {
    return _then(_value.copyWith(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: freezed == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OcrCandidateImplCopyWith<$Res>
    implements $OcrCandidateCopyWith<$Res> {
  factory _$$OcrCandidateImplCopyWith(
          _$OcrCandidateImpl value, $Res Function(_$OcrCandidateImpl) then) =
      __$$OcrCandidateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String text, double? confidence});
}

/// @nodoc
class __$$OcrCandidateImplCopyWithImpl<$Res>
    extends _$OcrCandidateCopyWithImpl<$Res, _$OcrCandidateImpl>
    implements _$$OcrCandidateImplCopyWith<$Res> {
  __$$OcrCandidateImplCopyWithImpl(
      _$OcrCandidateImpl _value, $Res Function(_$OcrCandidateImpl) _then)
      : super(_value, _then);

  /// Create a copy of OcrCandidate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? confidence = freezed,
  }) {
    return _then(_$OcrCandidateImpl(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: freezed == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OcrCandidateImpl implements _OcrCandidate {
  const _$OcrCandidateImpl({required this.text, this.confidence});

  factory _$OcrCandidateImpl.fromJson(Map<String, dynamic> json) =>
      _$$OcrCandidateImplFromJson(json);

  @override
  final String text;
  @override
  final double? confidence;

  @override
  String toString() {
    return 'OcrCandidate(text: $text, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OcrCandidateImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text, confidence);

  /// Create a copy of OcrCandidate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OcrCandidateImplCopyWith<_$OcrCandidateImpl> get copyWith =>
      __$$OcrCandidateImplCopyWithImpl<_$OcrCandidateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OcrCandidateImplToJson(
      this,
    );
  }
}

abstract class _OcrCandidate implements OcrCandidate {
  const factory _OcrCandidate(
      {required final String text,
      final double? confidence}) = _$OcrCandidateImpl;

  factory _OcrCandidate.fromJson(Map<String, dynamic> json) =
      _$OcrCandidateImpl.fromJson;

  @override
  String get text;
  @override
  double? get confidence;

  /// Create a copy of OcrCandidate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OcrCandidateImplCopyWith<_$OcrCandidateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SetInfo _$SetInfoFromJson(Map<String, dynamic> json) {
  return _SetInfo.fromJson(json);
}

/// @nodoc
mixin _$SetInfo {
  @JsonKey(name: 'set_code')
  String? get setCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'collector_number')
  String? get collectorNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'raw_text')
  String? get rawText => throw _privateConstructorUsedError;

  /// Serializes this SetInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SetInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SetInfoCopyWith<SetInfo> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SetInfoCopyWith<$Res> {
  factory $SetInfoCopyWith(SetInfo value, $Res Function(SetInfo) then) =
      _$SetInfoCopyWithImpl<$Res, SetInfo>;
  @useResult
  $Res call(
      {@JsonKey(name: 'set_code') String? setCode,
      @JsonKey(name: 'collector_number') String? collectorNumber,
      @JsonKey(name: 'raw_text') String? rawText});
}

/// @nodoc
class _$SetInfoCopyWithImpl<$Res, $Val extends SetInfo>
    implements $SetInfoCopyWith<$Res> {
  _$SetInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SetInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? setCode = freezed,
    Object? collectorNumber = freezed,
    Object? rawText = freezed,
  }) {
    return _then(_value.copyWith(
      setCode: freezed == setCode
          ? _value.setCode
          : setCode // ignore: cast_nullable_to_non_nullable
              as String?,
      collectorNumber: freezed == collectorNumber
          ? _value.collectorNumber
          : collectorNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      rawText: freezed == rawText
          ? _value.rawText
          : rawText // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SetInfoImplCopyWith<$Res> implements $SetInfoCopyWith<$Res> {
  factory _$$SetInfoImplCopyWith(
          _$SetInfoImpl value, $Res Function(_$SetInfoImpl) then) =
      __$$SetInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'set_code') String? setCode,
      @JsonKey(name: 'collector_number') String? collectorNumber,
      @JsonKey(name: 'raw_text') String? rawText});
}

/// @nodoc
class __$$SetInfoImplCopyWithImpl<$Res>
    extends _$SetInfoCopyWithImpl<$Res, _$SetInfoImpl>
    implements _$$SetInfoImplCopyWith<$Res> {
  __$$SetInfoImplCopyWithImpl(
      _$SetInfoImpl _value, $Res Function(_$SetInfoImpl) _then)
      : super(_value, _then);

  /// Create a copy of SetInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? setCode = freezed,
    Object? collectorNumber = freezed,
    Object? rawText = freezed,
  }) {
    return _then(_$SetInfoImpl(
      setCode: freezed == setCode
          ? _value.setCode
          : setCode // ignore: cast_nullable_to_non_nullable
              as String?,
      collectorNumber: freezed == collectorNumber
          ? _value.collectorNumber
          : collectorNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      rawText: freezed == rawText
          ? _value.rawText
          : rawText // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SetInfoImpl implements _SetInfo {
  const _$SetInfoImpl(
      {@JsonKey(name: 'set_code') this.setCode,
      @JsonKey(name: 'collector_number') this.collectorNumber,
      @JsonKey(name: 'raw_text') this.rawText});

  factory _$SetInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SetInfoImplFromJson(json);

  @override
  @JsonKey(name: 'set_code')
  final String? setCode;
  @override
  @JsonKey(name: 'collector_number')
  final String? collectorNumber;
  @override
  @JsonKey(name: 'raw_text')
  final String? rawText;

  @override
  String toString() {
    return 'SetInfo(setCode: $setCode, collectorNumber: $collectorNumber, rawText: $rawText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetInfoImpl &&
            (identical(other.setCode, setCode) || other.setCode == setCode) &&
            (identical(other.collectorNumber, collectorNumber) ||
                other.collectorNumber == collectorNumber) &&
            (identical(other.rawText, rawText) || other.rawText == rawText));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, setCode, collectorNumber, rawText);

  /// Create a copy of SetInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetInfoImplCopyWith<_$SetInfoImpl> get copyWith =>
      __$$SetInfoImplCopyWithImpl<_$SetInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SetInfoImplToJson(
      this,
    );
  }
}

abstract class _SetInfo implements SetInfo {
  const factory _SetInfo(
      {@JsonKey(name: 'set_code') final String? setCode,
      @JsonKey(name: 'collector_number') final String? collectorNumber,
      @JsonKey(name: 'raw_text') final String? rawText}) = _$SetInfoImpl;

  factory _SetInfo.fromJson(Map<String, dynamic> json) = _$SetInfoImpl.fromJson;

  @override
  @JsonKey(name: 'set_code')
  String? get setCode;
  @override
  @JsonKey(name: 'collector_number')
  String? get collectorNumber;
  @override
  @JsonKey(name: 'raw_text')
  String? get rawText;

  /// Create a copy of SetInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetInfoImplCopyWith<_$SetInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OcrResponse _$OcrResponseFromJson(Map<String, dynamic> json) {
  return _OcrResponse.fromJson(json);
}

/// @nodoc
mixin _$OcrResponse {
  String get text => throw _privateConstructorUsedError;
  double? get confidence => throw _privateConstructorUsedError;
  @JsonKey(name: 'set_info')
  SetInfo? get setInfo => throw _privateConstructorUsedError;
  @JsonKey(name: 'detected_language')
  String? get detectedLanguage => throw _privateConstructorUsedError;
  @JsonKey(name: 'canonical_name')
  String? get canonicalName => throw _privateConstructorUsedError;
  @JsonKey(name: 'region_used')
  String? get regionUsed => throw _privateConstructorUsedError;
  @JsonKey(name: 'processing_time_ms')
  int? get processingTimeMs => throw _privateConstructorUsedError;
  @JsonKey(name: 'card_detected')
  bool? get cardDetected => throw _privateConstructorUsedError;
  List<OcrCandidate> get candidates => throw _privateConstructorUsedError;
  @JsonKey(name: 'semantic_candidates')
  List<Map<String, dynamic>> get semanticCandidates =>
      throw _privateConstructorUsedError;

  /// Serializes this OcrResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OcrResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OcrResponseCopyWith<OcrResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OcrResponseCopyWith<$Res> {
  factory $OcrResponseCopyWith(
          OcrResponse value, $Res Function(OcrResponse) then) =
      _$OcrResponseCopyWithImpl<$Res, OcrResponse>;
  @useResult
  $Res call(
      {String text,
      double? confidence,
      @JsonKey(name: 'set_info') SetInfo? setInfo,
      @JsonKey(name: 'detected_language') String? detectedLanguage,
      @JsonKey(name: 'canonical_name') String? canonicalName,
      @JsonKey(name: 'region_used') String? regionUsed,
      @JsonKey(name: 'processing_time_ms') int? processingTimeMs,
      @JsonKey(name: 'card_detected') bool? cardDetected,
      List<OcrCandidate> candidates,
      @JsonKey(name: 'semantic_candidates')
      List<Map<String, dynamic>> semanticCandidates});

  $SetInfoCopyWith<$Res>? get setInfo;
}

/// @nodoc
class _$OcrResponseCopyWithImpl<$Res, $Val extends OcrResponse>
    implements $OcrResponseCopyWith<$Res> {
  _$OcrResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OcrResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? confidence = freezed,
    Object? setInfo = freezed,
    Object? detectedLanguage = freezed,
    Object? canonicalName = freezed,
    Object? regionUsed = freezed,
    Object? processingTimeMs = freezed,
    Object? cardDetected = freezed,
    Object? candidates = null,
    Object? semanticCandidates = null,
  }) {
    return _then(_value.copyWith(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: freezed == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double?,
      setInfo: freezed == setInfo
          ? _value.setInfo
          : setInfo // ignore: cast_nullable_to_non_nullable
              as SetInfo?,
      detectedLanguage: freezed == detectedLanguage
          ? _value.detectedLanguage
          : detectedLanguage // ignore: cast_nullable_to_non_nullable
              as String?,
      canonicalName: freezed == canonicalName
          ? _value.canonicalName
          : canonicalName // ignore: cast_nullable_to_non_nullable
              as String?,
      regionUsed: freezed == regionUsed
          ? _value.regionUsed
          : regionUsed // ignore: cast_nullable_to_non_nullable
              as String?,
      processingTimeMs: freezed == processingTimeMs
          ? _value.processingTimeMs
          : processingTimeMs // ignore: cast_nullable_to_non_nullable
              as int?,
      cardDetected: freezed == cardDetected
          ? _value.cardDetected
          : cardDetected // ignore: cast_nullable_to_non_nullable
              as bool?,
      candidates: null == candidates
          ? _value.candidates
          : candidates // ignore: cast_nullable_to_non_nullable
              as List<OcrCandidate>,
      semanticCandidates: null == semanticCandidates
          ? _value.semanticCandidates
          : semanticCandidates // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
    ) as $Val);
  }

  /// Create a copy of OcrResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SetInfoCopyWith<$Res>? get setInfo {
    if (_value.setInfo == null) {
      return null;
    }

    return $SetInfoCopyWith<$Res>(_value.setInfo!, (value) {
      return _then(_value.copyWith(setInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OcrResponseImplCopyWith<$Res>
    implements $OcrResponseCopyWith<$Res> {
  factory _$$OcrResponseImplCopyWith(
          _$OcrResponseImpl value, $Res Function(_$OcrResponseImpl) then) =
      __$$OcrResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String text,
      double? confidence,
      @JsonKey(name: 'set_info') SetInfo? setInfo,
      @JsonKey(name: 'detected_language') String? detectedLanguage,
      @JsonKey(name: 'canonical_name') String? canonicalName,
      @JsonKey(name: 'region_used') String? regionUsed,
      @JsonKey(name: 'processing_time_ms') int? processingTimeMs,
      @JsonKey(name: 'card_detected') bool? cardDetected,
      List<OcrCandidate> candidates,
      @JsonKey(name: 'semantic_candidates')
      List<Map<String, dynamic>> semanticCandidates});

  @override
  $SetInfoCopyWith<$Res>? get setInfo;
}

/// @nodoc
class __$$OcrResponseImplCopyWithImpl<$Res>
    extends _$OcrResponseCopyWithImpl<$Res, _$OcrResponseImpl>
    implements _$$OcrResponseImplCopyWith<$Res> {
  __$$OcrResponseImplCopyWithImpl(
      _$OcrResponseImpl _value, $Res Function(_$OcrResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of OcrResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? confidence = freezed,
    Object? setInfo = freezed,
    Object? detectedLanguage = freezed,
    Object? canonicalName = freezed,
    Object? regionUsed = freezed,
    Object? processingTimeMs = freezed,
    Object? cardDetected = freezed,
    Object? candidates = null,
    Object? semanticCandidates = null,
  }) {
    return _then(_$OcrResponseImpl(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: freezed == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double?,
      setInfo: freezed == setInfo
          ? _value.setInfo
          : setInfo // ignore: cast_nullable_to_non_nullable
              as SetInfo?,
      detectedLanguage: freezed == detectedLanguage
          ? _value.detectedLanguage
          : detectedLanguage // ignore: cast_nullable_to_non_nullable
              as String?,
      canonicalName: freezed == canonicalName
          ? _value.canonicalName
          : canonicalName // ignore: cast_nullable_to_non_nullable
              as String?,
      regionUsed: freezed == regionUsed
          ? _value.regionUsed
          : regionUsed // ignore: cast_nullable_to_non_nullable
              as String?,
      processingTimeMs: freezed == processingTimeMs
          ? _value.processingTimeMs
          : processingTimeMs // ignore: cast_nullable_to_non_nullable
              as int?,
      cardDetected: freezed == cardDetected
          ? _value.cardDetected
          : cardDetected // ignore: cast_nullable_to_non_nullable
              as bool?,
      candidates: null == candidates
          ? _value._candidates
          : candidates // ignore: cast_nullable_to_non_nullable
              as List<OcrCandidate>,
      semanticCandidates: null == semanticCandidates
          ? _value._semanticCandidates
          : semanticCandidates // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OcrResponseImpl implements _OcrResponse {
  const _$OcrResponseImpl(
      {required this.text,
      this.confidence,
      @JsonKey(name: 'set_info') this.setInfo,
      @JsonKey(name: 'detected_language') this.detectedLanguage,
      @JsonKey(name: 'canonical_name') this.canonicalName,
      @JsonKey(name: 'region_used') this.regionUsed,
      @JsonKey(name: 'processing_time_ms') this.processingTimeMs,
      @JsonKey(name: 'card_detected') this.cardDetected,
      final List<OcrCandidate> candidates = const [],
      @JsonKey(name: 'semantic_candidates')
      final List<Map<String, dynamic>> semanticCandidates = const []})
      : _candidates = candidates,
        _semanticCandidates = semanticCandidates;

  factory _$OcrResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$OcrResponseImplFromJson(json);

  @override
  final String text;
  @override
  final double? confidence;
  @override
  @JsonKey(name: 'set_info')
  final SetInfo? setInfo;
  @override
  @JsonKey(name: 'detected_language')
  final String? detectedLanguage;
  @override
  @JsonKey(name: 'canonical_name')
  final String? canonicalName;
  @override
  @JsonKey(name: 'region_used')
  final String? regionUsed;
  @override
  @JsonKey(name: 'processing_time_ms')
  final int? processingTimeMs;
  @override
  @JsonKey(name: 'card_detected')
  final bool? cardDetected;
  final List<OcrCandidate> _candidates;
  @override
  @JsonKey()
  List<OcrCandidate> get candidates {
    if (_candidates is EqualUnmodifiableListView) return _candidates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_candidates);
  }

  final List<Map<String, dynamic>> _semanticCandidates;
  @override
  @JsonKey(name: 'semantic_candidates')
  List<Map<String, dynamic>> get semanticCandidates {
    if (_semanticCandidates is EqualUnmodifiableListView)
      return _semanticCandidates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_semanticCandidates);
  }

  @override
  String toString() {
    return 'OcrResponse(text: $text, confidence: $confidence, setInfo: $setInfo, detectedLanguage: $detectedLanguage, canonicalName: $canonicalName, regionUsed: $regionUsed, processingTimeMs: $processingTimeMs, cardDetected: $cardDetected, candidates: $candidates, semanticCandidates: $semanticCandidates)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OcrResponseImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.setInfo, setInfo) || other.setInfo == setInfo) &&
            (identical(other.detectedLanguage, detectedLanguage) ||
                other.detectedLanguage == detectedLanguage) &&
            (identical(other.canonicalName, canonicalName) ||
                other.canonicalName == canonicalName) &&
            (identical(other.regionUsed, regionUsed) ||
                other.regionUsed == regionUsed) &&
            (identical(other.processingTimeMs, processingTimeMs) ||
                other.processingTimeMs == processingTimeMs) &&
            (identical(other.cardDetected, cardDetected) ||
                other.cardDetected == cardDetected) &&
            const DeepCollectionEquality()
                .equals(other._candidates, _candidates) &&
            const DeepCollectionEquality()
                .equals(other._semanticCandidates, _semanticCandidates));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      text,
      confidence,
      setInfo,
      detectedLanguage,
      canonicalName,
      regionUsed,
      processingTimeMs,
      cardDetected,
      const DeepCollectionEquality().hash(_candidates),
      const DeepCollectionEquality().hash(_semanticCandidates));

  /// Create a copy of OcrResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OcrResponseImplCopyWith<_$OcrResponseImpl> get copyWith =>
      __$$OcrResponseImplCopyWithImpl<_$OcrResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OcrResponseImplToJson(
      this,
    );
  }
}

abstract class _OcrResponse implements OcrResponse {
  const factory _OcrResponse(
      {required final String text,
      final double? confidence,
      @JsonKey(name: 'set_info') final SetInfo? setInfo,
      @JsonKey(name: 'detected_language') final String? detectedLanguage,
      @JsonKey(name: 'canonical_name') final String? canonicalName,
      @JsonKey(name: 'region_used') final String? regionUsed,
      @JsonKey(name: 'processing_time_ms') final int? processingTimeMs,
      @JsonKey(name: 'card_detected') final bool? cardDetected,
      final List<OcrCandidate> candidates,
      @JsonKey(name: 'semantic_candidates')
      final List<Map<String, dynamic>> semanticCandidates}) = _$OcrResponseImpl;

  factory _OcrResponse.fromJson(Map<String, dynamic> json) =
      _$OcrResponseImpl.fromJson;

  @override
  String get text;
  @override
  double? get confidence;
  @override
  @JsonKey(name: 'set_info')
  SetInfo? get setInfo;
  @override
  @JsonKey(name: 'detected_language')
  String? get detectedLanguage;
  @override
  @JsonKey(name: 'canonical_name')
  String? get canonicalName;
  @override
  @JsonKey(name: 'region_used')
  String? get regionUsed;
  @override
  @JsonKey(name: 'processing_time_ms')
  int? get processingTimeMs;
  @override
  @JsonKey(name: 'card_detected')
  bool? get cardDetected;
  @override
  List<OcrCandidate> get candidates;
  @override
  @JsonKey(name: 'semantic_candidates')
  List<Map<String, dynamic>> get semanticCandidates;

  /// Create a copy of OcrResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OcrResponseImplCopyWith<_$OcrResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

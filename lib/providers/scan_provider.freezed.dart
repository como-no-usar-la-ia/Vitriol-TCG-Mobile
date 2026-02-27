// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$BatchConfig {
  String? get locationId => throw _privateConstructorUsedError;
  String? get locationName => throw _privateConstructorUsedError;
  String? get deckId => throw _privateConstructorUsedError;
  String? get deckName => throw _privateConstructorUsedError;

  /// Create a copy of BatchConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BatchConfigCopyWith<BatchConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BatchConfigCopyWith<$Res> {
  factory $BatchConfigCopyWith(
          BatchConfig value, $Res Function(BatchConfig) then) =
      _$BatchConfigCopyWithImpl<$Res, BatchConfig>;
  @useResult
  $Res call(
      {String? locationId,
      String? locationName,
      String? deckId,
      String? deckName});
}

/// @nodoc
class _$BatchConfigCopyWithImpl<$Res, $Val extends BatchConfig>
    implements $BatchConfigCopyWith<$Res> {
  _$BatchConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BatchConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationId = freezed,
    Object? locationName = freezed,
    Object? deckId = freezed,
    Object? deckName = freezed,
  }) {
    return _then(_value.copyWith(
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BatchConfigImplCopyWith<$Res>
    implements $BatchConfigCopyWith<$Res> {
  factory _$$BatchConfigImplCopyWith(
          _$BatchConfigImpl value, $Res Function(_$BatchConfigImpl) then) =
      __$$BatchConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? locationId,
      String? locationName,
      String? deckId,
      String? deckName});
}

/// @nodoc
class __$$BatchConfigImplCopyWithImpl<$Res>
    extends _$BatchConfigCopyWithImpl<$Res, _$BatchConfigImpl>
    implements _$$BatchConfigImplCopyWith<$Res> {
  __$$BatchConfigImplCopyWithImpl(
      _$BatchConfigImpl _value, $Res Function(_$BatchConfigImpl) _then)
      : super(_value, _then);

  /// Create a copy of BatchConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationId = freezed,
    Object? locationName = freezed,
    Object? deckId = freezed,
    Object? deckName = freezed,
  }) {
    return _then(_$BatchConfigImpl(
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
    ));
  }
}

/// @nodoc

class _$BatchConfigImpl extends _BatchConfig {
  const _$BatchConfigImpl(
      {this.locationId, this.locationName, this.deckId, this.deckName})
      : super._();

  @override
  final String? locationId;
  @override
  final String? locationName;
  @override
  final String? deckId;
  @override
  final String? deckName;

  @override
  String toString() {
    return 'BatchConfig(locationId: $locationId, locationName: $locationName, deckId: $deckId, deckName: $deckName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BatchConfigImpl &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.deckName, deckName) ||
                other.deckName == deckName));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, locationId, locationName, deckId, deckName);

  /// Create a copy of BatchConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BatchConfigImplCopyWith<_$BatchConfigImpl> get copyWith =>
      __$$BatchConfigImplCopyWithImpl<_$BatchConfigImpl>(this, _$identity);
}

abstract class _BatchConfig extends BatchConfig {
  const factory _BatchConfig(
      {final String? locationId,
      final String? locationName,
      final String? deckId,
      final String? deckName}) = _$BatchConfigImpl;
  const _BatchConfig._() : super._();

  @override
  String? get locationId;
  @override
  String? get locationName;
  @override
  String? get deckId;
  @override
  String? get deckName;

  /// Create a copy of BatchConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BatchConfigImplCopyWith<_$BatchConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ScanState {
  ProcessingStage get stage => throw _privateConstructorUsedError;
  Uint8List? get capturedImage => throw _privateConstructorUsedError;
  OcrResponse? get ocrResult => throw _privateConstructorUsedError;
  String? get ocrError => throw _privateConstructorUsedError;
  String? get selectedGame => throw _privateConstructorUsedError;
  int get sessionScanned => throw _privateConstructorUsedError;
  int get sessionAdded => throw _privateConstructorUsedError;
  BatchConfig? get batchConfig => throw _privateConstructorUsedError;

  /// Create a copy of ScanState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScanStateCopyWith<ScanState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScanStateCopyWith<$Res> {
  factory $ScanStateCopyWith(ScanState value, $Res Function(ScanState) then) =
      _$ScanStateCopyWithImpl<$Res, ScanState>;
  @useResult
  $Res call(
      {ProcessingStage stage,
      Uint8List? capturedImage,
      OcrResponse? ocrResult,
      String? ocrError,
      String? selectedGame,
      int sessionScanned,
      int sessionAdded,
      BatchConfig? batchConfig});

  $OcrResponseCopyWith<$Res>? get ocrResult;
  $BatchConfigCopyWith<$Res>? get batchConfig;
}

/// @nodoc
class _$ScanStateCopyWithImpl<$Res, $Val extends ScanState>
    implements $ScanStateCopyWith<$Res> {
  _$ScanStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScanState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stage = null,
    Object? capturedImage = freezed,
    Object? ocrResult = freezed,
    Object? ocrError = freezed,
    Object? selectedGame = freezed,
    Object? sessionScanned = null,
    Object? sessionAdded = null,
    Object? batchConfig = freezed,
  }) {
    return _then(_value.copyWith(
      stage: null == stage
          ? _value.stage
          : stage // ignore: cast_nullable_to_non_nullable
              as ProcessingStage,
      capturedImage: freezed == capturedImage
          ? _value.capturedImage
          : capturedImage // ignore: cast_nullable_to_non_nullable
              as Uint8List?,
      ocrResult: freezed == ocrResult
          ? _value.ocrResult
          : ocrResult // ignore: cast_nullable_to_non_nullable
              as OcrResponse?,
      ocrError: freezed == ocrError
          ? _value.ocrError
          : ocrError // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedGame: freezed == selectedGame
          ? _value.selectedGame
          : selectedGame // ignore: cast_nullable_to_non_nullable
              as String?,
      sessionScanned: null == sessionScanned
          ? _value.sessionScanned
          : sessionScanned // ignore: cast_nullable_to_non_nullable
              as int,
      sessionAdded: null == sessionAdded
          ? _value.sessionAdded
          : sessionAdded // ignore: cast_nullable_to_non_nullable
              as int,
      batchConfig: freezed == batchConfig
          ? _value.batchConfig
          : batchConfig // ignore: cast_nullable_to_non_nullable
              as BatchConfig?,
    ) as $Val);
  }

  /// Create a copy of ScanState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OcrResponseCopyWith<$Res>? get ocrResult {
    if (_value.ocrResult == null) {
      return null;
    }

    return $OcrResponseCopyWith<$Res>(_value.ocrResult!, (value) {
      return _then(_value.copyWith(ocrResult: value) as $Val);
    });
  }

  /// Create a copy of ScanState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BatchConfigCopyWith<$Res>? get batchConfig {
    if (_value.batchConfig == null) {
      return null;
    }

    return $BatchConfigCopyWith<$Res>(_value.batchConfig!, (value) {
      return _then(_value.copyWith(batchConfig: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ScanStateImplCopyWith<$Res>
    implements $ScanStateCopyWith<$Res> {
  factory _$$ScanStateImplCopyWith(
          _$ScanStateImpl value, $Res Function(_$ScanStateImpl) then) =
      __$$ScanStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {ProcessingStage stage,
      Uint8List? capturedImage,
      OcrResponse? ocrResult,
      String? ocrError,
      String? selectedGame,
      int sessionScanned,
      int sessionAdded,
      BatchConfig? batchConfig});

  @override
  $OcrResponseCopyWith<$Res>? get ocrResult;
  @override
  $BatchConfigCopyWith<$Res>? get batchConfig;
}

/// @nodoc
class __$$ScanStateImplCopyWithImpl<$Res>
    extends _$ScanStateCopyWithImpl<$Res, _$ScanStateImpl>
    implements _$$ScanStateImplCopyWith<$Res> {
  __$$ScanStateImplCopyWithImpl(
      _$ScanStateImpl _value, $Res Function(_$ScanStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ScanState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stage = null,
    Object? capturedImage = freezed,
    Object? ocrResult = freezed,
    Object? ocrError = freezed,
    Object? selectedGame = freezed,
    Object? sessionScanned = null,
    Object? sessionAdded = null,
    Object? batchConfig = freezed,
  }) {
    return _then(_$ScanStateImpl(
      stage: null == stage
          ? _value.stage
          : stage // ignore: cast_nullable_to_non_nullable
              as ProcessingStage,
      capturedImage: freezed == capturedImage
          ? _value.capturedImage
          : capturedImage // ignore: cast_nullable_to_non_nullable
              as Uint8List?,
      ocrResult: freezed == ocrResult
          ? _value.ocrResult
          : ocrResult // ignore: cast_nullable_to_non_nullable
              as OcrResponse?,
      ocrError: freezed == ocrError
          ? _value.ocrError
          : ocrError // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedGame: freezed == selectedGame
          ? _value.selectedGame
          : selectedGame // ignore: cast_nullable_to_non_nullable
              as String?,
      sessionScanned: null == sessionScanned
          ? _value.sessionScanned
          : sessionScanned // ignore: cast_nullable_to_non_nullable
              as int,
      sessionAdded: null == sessionAdded
          ? _value.sessionAdded
          : sessionAdded // ignore: cast_nullable_to_non_nullable
              as int,
      batchConfig: freezed == batchConfig
          ? _value.batchConfig
          : batchConfig // ignore: cast_nullable_to_non_nullable
              as BatchConfig?,
    ));
  }
}

/// @nodoc

class _$ScanStateImpl extends _ScanState {
  const _$ScanStateImpl(
      {this.stage = ProcessingStage.idle,
      this.capturedImage,
      this.ocrResult,
      this.ocrError,
      this.selectedGame,
      this.sessionScanned = 0,
      this.sessionAdded = 0,
      this.batchConfig})
      : super._();

  @override
  @JsonKey()
  final ProcessingStage stage;
  @override
  final Uint8List? capturedImage;
  @override
  final OcrResponse? ocrResult;
  @override
  final String? ocrError;
  @override
  final String? selectedGame;
  @override
  @JsonKey()
  final int sessionScanned;
  @override
  @JsonKey()
  final int sessionAdded;
  @override
  final BatchConfig? batchConfig;

  @override
  String toString() {
    return 'ScanState(stage: $stage, capturedImage: $capturedImage, ocrResult: $ocrResult, ocrError: $ocrError, selectedGame: $selectedGame, sessionScanned: $sessionScanned, sessionAdded: $sessionAdded, batchConfig: $batchConfig)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScanStateImpl &&
            (identical(other.stage, stage) || other.stage == stage) &&
            const DeepCollectionEquality()
                .equals(other.capturedImage, capturedImage) &&
            (identical(other.ocrResult, ocrResult) ||
                other.ocrResult == ocrResult) &&
            (identical(other.ocrError, ocrError) ||
                other.ocrError == ocrError) &&
            (identical(other.selectedGame, selectedGame) ||
                other.selectedGame == selectedGame) &&
            (identical(other.sessionScanned, sessionScanned) ||
                other.sessionScanned == sessionScanned) &&
            (identical(other.sessionAdded, sessionAdded) ||
                other.sessionAdded == sessionAdded) &&
            (identical(other.batchConfig, batchConfig) ||
                other.batchConfig == batchConfig));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      stage,
      const DeepCollectionEquality().hash(capturedImage),
      ocrResult,
      ocrError,
      selectedGame,
      sessionScanned,
      sessionAdded,
      batchConfig);

  /// Create a copy of ScanState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScanStateImplCopyWith<_$ScanStateImpl> get copyWith =>
      __$$ScanStateImplCopyWithImpl<_$ScanStateImpl>(this, _$identity);
}

abstract class _ScanState extends ScanState {
  const factory _ScanState(
      {final ProcessingStage stage,
      final Uint8List? capturedImage,
      final OcrResponse? ocrResult,
      final String? ocrError,
      final String? selectedGame,
      final int sessionScanned,
      final int sessionAdded,
      final BatchConfig? batchConfig}) = _$ScanStateImpl;
  const _ScanState._() : super._();

  @override
  ProcessingStage get stage;
  @override
  Uint8List? get capturedImage;
  @override
  OcrResponse? get ocrResult;
  @override
  String? get ocrError;
  @override
  String? get selectedGame;
  @override
  int get sessionScanned;
  @override
  int get sessionAdded;
  @override
  BatchConfig? get batchConfig;

  /// Create a copy of ScanState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScanStateImplCopyWith<_$ScanStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

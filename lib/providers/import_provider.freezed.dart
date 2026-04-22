// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ImportState {
  ImportStep get step => throw _privateConstructorUsedError;
  File? get selectedFile => throw _privateConstructorUsedError;
  ImportPreview? get preview => throw _privateConstructorUsedError;
  Map<String, String?> get columnMapping => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  String? get deckId => throw _privateConstructorUsedError;
  String? get jobId => throw _privateConstructorUsedError;
  ImportJobStatus? get jobStatus => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;

  /// Create a copy of ImportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportStateCopyWith<ImportState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportStateCopyWith<$Res> {
  factory $ImportStateCopyWith(
          ImportState value, $Res Function(ImportState) then) =
      _$ImportStateCopyWithImpl<$Res, ImportState>;
  @useResult
  $Res call(
      {ImportStep step,
      File? selectedFile,
      ImportPreview? preview,
      Map<String, String?> columnMapping,
      String? locationId,
      String? deckId,
      String? jobId,
      ImportJobStatus? jobStatus,
      String? errorMessage,
      bool isLoading});

  $ImportPreviewCopyWith<$Res>? get preview;
  $ImportJobStatusCopyWith<$Res>? get jobStatus;
}

/// @nodoc
class _$ImportStateCopyWithImpl<$Res, $Val extends ImportState>
    implements $ImportStateCopyWith<$Res> {
  _$ImportStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? step = null,
    Object? selectedFile = freezed,
    Object? preview = freezed,
    Object? columnMapping = null,
    Object? locationId = freezed,
    Object? deckId = freezed,
    Object? jobId = freezed,
    Object? jobStatus = freezed,
    Object? errorMessage = freezed,
    Object? isLoading = null,
  }) {
    return _then(_value.copyWith(
      step: null == step
          ? _value.step
          : step // ignore: cast_nullable_to_non_nullable
              as ImportStep,
      selectedFile: freezed == selectedFile
          ? _value.selectedFile
          : selectedFile // ignore: cast_nullable_to_non_nullable
              as File?,
      preview: freezed == preview
          ? _value.preview
          : preview // ignore: cast_nullable_to_non_nullable
              as ImportPreview?,
      columnMapping: null == columnMapping
          ? _value.columnMapping
          : columnMapping // ignore: cast_nullable_to_non_nullable
              as Map<String, String?>,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      deckId: freezed == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String?,
      jobId: freezed == jobId
          ? _value.jobId
          : jobId // ignore: cast_nullable_to_non_nullable
              as String?,
      jobStatus: freezed == jobStatus
          ? _value.jobStatus
          : jobStatus // ignore: cast_nullable_to_non_nullable
              as ImportJobStatus?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  /// Create a copy of ImportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ImportPreviewCopyWith<$Res>? get preview {
    if (_value.preview == null) {
      return null;
    }

    return $ImportPreviewCopyWith<$Res>(_value.preview!, (value) {
      return _then(_value.copyWith(preview: value) as $Val);
    });
  }

  /// Create a copy of ImportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ImportJobStatusCopyWith<$Res>? get jobStatus {
    if (_value.jobStatus == null) {
      return null;
    }

    return $ImportJobStatusCopyWith<$Res>(_value.jobStatus!, (value) {
      return _then(_value.copyWith(jobStatus: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ImportStateImplCopyWith<$Res>
    implements $ImportStateCopyWith<$Res> {
  factory _$$ImportStateImplCopyWith(
          _$ImportStateImpl value, $Res Function(_$ImportStateImpl) then) =
      __$$ImportStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {ImportStep step,
      File? selectedFile,
      ImportPreview? preview,
      Map<String, String?> columnMapping,
      String? locationId,
      String? deckId,
      String? jobId,
      ImportJobStatus? jobStatus,
      String? errorMessage,
      bool isLoading});

  @override
  $ImportPreviewCopyWith<$Res>? get preview;
  @override
  $ImportJobStatusCopyWith<$Res>? get jobStatus;
}

/// @nodoc
class __$$ImportStateImplCopyWithImpl<$Res>
    extends _$ImportStateCopyWithImpl<$Res, _$ImportStateImpl>
    implements _$$ImportStateImplCopyWith<$Res> {
  __$$ImportStateImplCopyWithImpl(
      _$ImportStateImpl _value, $Res Function(_$ImportStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ImportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? step = null,
    Object? selectedFile = freezed,
    Object? preview = freezed,
    Object? columnMapping = null,
    Object? locationId = freezed,
    Object? deckId = freezed,
    Object? jobId = freezed,
    Object? jobStatus = freezed,
    Object? errorMessage = freezed,
    Object? isLoading = null,
  }) {
    return _then(_$ImportStateImpl(
      step: null == step
          ? _value.step
          : step // ignore: cast_nullable_to_non_nullable
              as ImportStep,
      selectedFile: freezed == selectedFile
          ? _value.selectedFile
          : selectedFile // ignore: cast_nullable_to_non_nullable
              as File?,
      preview: freezed == preview
          ? _value.preview
          : preview // ignore: cast_nullable_to_non_nullable
              as ImportPreview?,
      columnMapping: null == columnMapping
          ? _value._columnMapping
          : columnMapping // ignore: cast_nullable_to_non_nullable
              as Map<String, String?>,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
      deckId: freezed == deckId
          ? _value.deckId
          : deckId // ignore: cast_nullable_to_non_nullable
              as String?,
      jobId: freezed == jobId
          ? _value.jobId
          : jobId // ignore: cast_nullable_to_non_nullable
              as String?,
      jobStatus: freezed == jobStatus
          ? _value.jobStatus
          : jobStatus // ignore: cast_nullable_to_non_nullable
              as ImportJobStatus?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ImportStateImpl with DiagnosticableTreeMixin implements _ImportState {
  const _$ImportStateImpl(
      {this.step = ImportStep.file,
      this.selectedFile,
      this.preview,
      final Map<String, String?> columnMapping = const {},
      this.locationId,
      this.deckId,
      this.jobId,
      this.jobStatus,
      this.errorMessage,
      this.isLoading = false})
      : _columnMapping = columnMapping;

  @override
  @JsonKey()
  final ImportStep step;
  @override
  final File? selectedFile;
  @override
  final ImportPreview? preview;
  final Map<String, String?> _columnMapping;
  @override
  @JsonKey()
  Map<String, String?> get columnMapping {
    if (_columnMapping is EqualUnmodifiableMapView) return _columnMapping;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_columnMapping);
  }

  @override
  final String? locationId;
  @override
  final String? deckId;
  @override
  final String? jobId;
  @override
  final ImportJobStatus? jobStatus;
  @override
  final String? errorMessage;
  @override
  @JsonKey()
  final bool isLoading;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ImportState(step: $step, selectedFile: $selectedFile, preview: $preview, columnMapping: $columnMapping, locationId: $locationId, deckId: $deckId, jobId: $jobId, jobStatus: $jobStatus, errorMessage: $errorMessage, isLoading: $isLoading)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ImportState'))
      ..add(DiagnosticsProperty('step', step))
      ..add(DiagnosticsProperty('selectedFile', selectedFile))
      ..add(DiagnosticsProperty('preview', preview))
      ..add(DiagnosticsProperty('columnMapping', columnMapping))
      ..add(DiagnosticsProperty('locationId', locationId))
      ..add(DiagnosticsProperty('deckId', deckId))
      ..add(DiagnosticsProperty('jobId', jobId))
      ..add(DiagnosticsProperty('jobStatus', jobStatus))
      ..add(DiagnosticsProperty('errorMessage', errorMessage))
      ..add(DiagnosticsProperty('isLoading', isLoading));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportStateImpl &&
            (identical(other.step, step) || other.step == step) &&
            (identical(other.selectedFile, selectedFile) ||
                other.selectedFile == selectedFile) &&
            (identical(other.preview, preview) || other.preview == preview) &&
            const DeepCollectionEquality()
                .equals(other._columnMapping, _columnMapping) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.deckId, deckId) || other.deckId == deckId) &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.jobStatus, jobStatus) ||
                other.jobStatus == jobStatus) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      step,
      selectedFile,
      preview,
      const DeepCollectionEquality().hash(_columnMapping),
      locationId,
      deckId,
      jobId,
      jobStatus,
      errorMessage,
      isLoading);

  /// Create a copy of ImportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportStateImplCopyWith<_$ImportStateImpl> get copyWith =>
      __$$ImportStateImplCopyWithImpl<_$ImportStateImpl>(this, _$identity);
}

abstract class _ImportState implements ImportState {
  const factory _ImportState(
      {final ImportStep step,
      final File? selectedFile,
      final ImportPreview? preview,
      final Map<String, String?> columnMapping,
      final String? locationId,
      final String? deckId,
      final String? jobId,
      final ImportJobStatus? jobStatus,
      final String? errorMessage,
      final bool isLoading}) = _$ImportStateImpl;

  @override
  ImportStep get step;
  @override
  File? get selectedFile;
  @override
  ImportPreview? get preview;
  @override
  Map<String, String?> get columnMapping;
  @override
  String? get locationId;
  @override
  String? get deckId;
  @override
  String? get jobId;
  @override
  ImportJobStatus? get jobStatus;
  @override
  String? get errorMessage;
  @override
  bool get isLoading;

  /// Create a copy of ImportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportStateImplCopyWith<_$ImportStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ImportPreview _$ImportPreviewFromJson(Map<String, dynamic> json) {
  return _ImportPreview.fromJson(json);
}

/// @nodoc
mixin _$ImportPreview {
  List<String> get columns => throw _privateConstructorUsedError;
  @JsonKey(name: 'detected_mapping')
  Map<String, String?> get detectedMapping =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'sample_rows')
  List<Map<String, dynamic>> get sampleRows =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'all_rows')
  List<Map<String, dynamic>> get allRows => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_rows')
  int get totalRows => throw _privateConstructorUsedError;

  /// Serializes this ImportPreview to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportPreviewCopyWith<ImportPreview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportPreviewCopyWith<$Res> {
  factory $ImportPreviewCopyWith(
          ImportPreview value, $Res Function(ImportPreview) then) =
      _$ImportPreviewCopyWithImpl<$Res, ImportPreview>;
  @useResult
  $Res call(
      {List<String> columns,
      @JsonKey(name: 'detected_mapping') Map<String, String?> detectedMapping,
      @JsonKey(name: 'sample_rows') List<Map<String, dynamic>> sampleRows,
      @JsonKey(name: 'all_rows') List<Map<String, dynamic>> allRows,
      @JsonKey(name: 'total_rows') int totalRows});
}

/// @nodoc
class _$ImportPreviewCopyWithImpl<$Res, $Val extends ImportPreview>
    implements $ImportPreviewCopyWith<$Res> {
  _$ImportPreviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? columns = null,
    Object? detectedMapping = null,
    Object? sampleRows = null,
    Object? allRows = null,
    Object? totalRows = null,
  }) {
    return _then(_value.copyWith(
      columns: null == columns
          ? _value.columns
          : columns // ignore: cast_nullable_to_non_nullable
              as List<String>,
      detectedMapping: null == detectedMapping
          ? _value.detectedMapping
          : detectedMapping // ignore: cast_nullable_to_non_nullable
              as Map<String, String?>,
      sampleRows: null == sampleRows
          ? _value.sampleRows
          : sampleRows // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      allRows: null == allRows
          ? _value.allRows
          : allRows // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      totalRows: null == totalRows
          ? _value.totalRows
          : totalRows // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ImportPreviewImplCopyWith<$Res>
    implements $ImportPreviewCopyWith<$Res> {
  factory _$$ImportPreviewImplCopyWith(
          _$ImportPreviewImpl value, $Res Function(_$ImportPreviewImpl) then) =
      __$$ImportPreviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<String> columns,
      @JsonKey(name: 'detected_mapping') Map<String, String?> detectedMapping,
      @JsonKey(name: 'sample_rows') List<Map<String, dynamic>> sampleRows,
      @JsonKey(name: 'all_rows') List<Map<String, dynamic>> allRows,
      @JsonKey(name: 'total_rows') int totalRows});
}

/// @nodoc
class __$$ImportPreviewImplCopyWithImpl<$Res>
    extends _$ImportPreviewCopyWithImpl<$Res, _$ImportPreviewImpl>
    implements _$$ImportPreviewImplCopyWith<$Res> {
  __$$ImportPreviewImplCopyWithImpl(
      _$ImportPreviewImpl _value, $Res Function(_$ImportPreviewImpl) _then)
      : super(_value, _then);

  /// Create a copy of ImportPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? columns = null,
    Object? detectedMapping = null,
    Object? sampleRows = null,
    Object? allRows = null,
    Object? totalRows = null,
  }) {
    return _then(_$ImportPreviewImpl(
      columns: null == columns
          ? _value._columns
          : columns // ignore: cast_nullable_to_non_nullable
              as List<String>,
      detectedMapping: null == detectedMapping
          ? _value._detectedMapping
          : detectedMapping // ignore: cast_nullable_to_non_nullable
              as Map<String, String?>,
      sampleRows: null == sampleRows
          ? _value._sampleRows
          : sampleRows // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      allRows: null == allRows
          ? _value._allRows
          : allRows // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      totalRows: null == totalRows
          ? _value.totalRows
          : totalRows // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportPreviewImpl implements _ImportPreview {
  const _$ImportPreviewImpl(
      {required final List<String> columns,
      @JsonKey(name: 'detected_mapping')
      required final Map<String, String?> detectedMapping,
      @JsonKey(name: 'sample_rows')
      required final List<Map<String, dynamic>> sampleRows,
      @JsonKey(name: 'all_rows')
      required final List<Map<String, dynamic>> allRows,
      @JsonKey(name: 'total_rows') required this.totalRows})
      : _columns = columns,
        _detectedMapping = detectedMapping,
        _sampleRows = sampleRows,
        _allRows = allRows;

  factory _$ImportPreviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportPreviewImplFromJson(json);

  final List<String> _columns;
  @override
  List<String> get columns {
    if (_columns is EqualUnmodifiableListView) return _columns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_columns);
  }

  final Map<String, String?> _detectedMapping;
  @override
  @JsonKey(name: 'detected_mapping')
  Map<String, String?> get detectedMapping {
    if (_detectedMapping is EqualUnmodifiableMapView) return _detectedMapping;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_detectedMapping);
  }

  final List<Map<String, dynamic>> _sampleRows;
  @override
  @JsonKey(name: 'sample_rows')
  List<Map<String, dynamic>> get sampleRows {
    if (_sampleRows is EqualUnmodifiableListView) return _sampleRows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sampleRows);
  }

  final List<Map<String, dynamic>> _allRows;
  @override
  @JsonKey(name: 'all_rows')
  List<Map<String, dynamic>> get allRows {
    if (_allRows is EqualUnmodifiableListView) return _allRows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allRows);
  }

  @override
  @JsonKey(name: 'total_rows')
  final int totalRows;

  @override
  String toString() {
    return 'ImportPreview(columns: $columns, detectedMapping: $detectedMapping, sampleRows: $sampleRows, allRows: $allRows, totalRows: $totalRows)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportPreviewImpl &&
            const DeepCollectionEquality().equals(other._columns, _columns) &&
            const DeepCollectionEquality()
                .equals(other._detectedMapping, _detectedMapping) &&
            const DeepCollectionEquality()
                .equals(other._sampleRows, _sampleRows) &&
            const DeepCollectionEquality().equals(other._allRows, _allRows) &&
            (identical(other.totalRows, totalRows) ||
                other.totalRows == totalRows));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_columns),
      const DeepCollectionEquality().hash(_detectedMapping),
      const DeepCollectionEquality().hash(_sampleRows),
      const DeepCollectionEquality().hash(_allRows),
      totalRows);

  /// Create a copy of ImportPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportPreviewImplCopyWith<_$ImportPreviewImpl> get copyWith =>
      __$$ImportPreviewImplCopyWithImpl<_$ImportPreviewImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportPreviewImplToJson(
      this,
    );
  }
}

abstract class _ImportPreview implements ImportPreview {
  const factory _ImportPreview(
          {required final List<String> columns,
          @JsonKey(name: 'detected_mapping')
          required final Map<String, String?> detectedMapping,
          @JsonKey(name: 'sample_rows')
          required final List<Map<String, dynamic>> sampleRows,
          @JsonKey(name: 'all_rows')
          required final List<Map<String, dynamic>> allRows,
          @JsonKey(name: 'total_rows') required final int totalRows}) =
      _$ImportPreviewImpl;

  factory _ImportPreview.fromJson(Map<String, dynamic> json) =
      _$ImportPreviewImpl.fromJson;

  @override
  List<String> get columns;
  @override
  @JsonKey(name: 'detected_mapping')
  Map<String, String?> get detectedMapping;
  @override
  @JsonKey(name: 'sample_rows')
  List<Map<String, dynamic>> get sampleRows;
  @override
  @JsonKey(name: 'all_rows')
  List<Map<String, dynamic>> get allRows;
  @override
  @JsonKey(name: 'total_rows')
  int get totalRows;

  /// Create a copy of ImportPreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportPreviewImplCopyWith<_$ImportPreviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportStartResponse _$ImportStartResponseFromJson(Map<String, dynamic> json) {
  return _ImportStartResponse.fromJson(json);
}

/// @nodoc
mixin _$ImportStartResponse {
  @JsonKey(name: 'job_id')
  String get jobId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  /// Serializes this ImportStartResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportStartResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportStartResponseCopyWith<ImportStartResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportStartResponseCopyWith<$Res> {
  factory $ImportStartResponseCopyWith(
          ImportStartResponse value, $Res Function(ImportStartResponse) then) =
      _$ImportStartResponseCopyWithImpl<$Res, ImportStartResponse>;
  @useResult
  $Res call({@JsonKey(name: 'job_id') String jobId, String status, int total});
}

/// @nodoc
class _$ImportStartResponseCopyWithImpl<$Res, $Val extends ImportStartResponse>
    implements $ImportStartResponseCopyWith<$Res> {
  _$ImportStartResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportStartResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? status = null,
    Object? total = null,
  }) {
    return _then(_value.copyWith(
      jobId: null == jobId
          ? _value.jobId
          : jobId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ImportStartResponseImplCopyWith<$Res>
    implements $ImportStartResponseCopyWith<$Res> {
  factory _$$ImportStartResponseImplCopyWith(_$ImportStartResponseImpl value,
          $Res Function(_$ImportStartResponseImpl) then) =
      __$$ImportStartResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'job_id') String jobId, String status, int total});
}

/// @nodoc
class __$$ImportStartResponseImplCopyWithImpl<$Res>
    extends _$ImportStartResponseCopyWithImpl<$Res, _$ImportStartResponseImpl>
    implements _$$ImportStartResponseImplCopyWith<$Res> {
  __$$ImportStartResponseImplCopyWithImpl(_$ImportStartResponseImpl _value,
      $Res Function(_$ImportStartResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ImportStartResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? status = null,
    Object? total = null,
  }) {
    return _then(_$ImportStartResponseImpl(
      jobId: null == jobId
          ? _value.jobId
          : jobId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportStartResponseImpl implements _ImportStartResponse {
  const _$ImportStartResponseImpl(
      {@JsonKey(name: 'job_id') required this.jobId,
      required this.status,
      required this.total});

  factory _$ImportStartResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportStartResponseImplFromJson(json);

  @override
  @JsonKey(name: 'job_id')
  final String jobId;
  @override
  final String status;
  @override
  final int total;

  @override
  String toString() {
    return 'ImportStartResponse(jobId: $jobId, status: $status, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportStartResponseImpl &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, jobId, status, total);

  /// Create a copy of ImportStartResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportStartResponseImplCopyWith<_$ImportStartResponseImpl> get copyWith =>
      __$$ImportStartResponseImplCopyWithImpl<_$ImportStartResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportStartResponseImplToJson(
      this,
    );
  }
}

abstract class _ImportStartResponse implements ImportStartResponse {
  const factory _ImportStartResponse(
      {@JsonKey(name: 'job_id') required final String jobId,
      required final String status,
      required final int total}) = _$ImportStartResponseImpl;

  factory _ImportStartResponse.fromJson(Map<String, dynamic> json) =
      _$ImportStartResponseImpl.fromJson;

  @override
  @JsonKey(name: 'job_id')
  String get jobId;
  @override
  String get status;
  @override
  int get total;

  /// Create a copy of ImportStartResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportStartResponseImplCopyWith<_$ImportStartResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportJobStatus _$ImportJobStatusFromJson(Map<String, dynamic> json) {
  return _ImportJobStatus.fromJson(json);
}

/// @nodoc
mixin _$ImportJobStatus {
  @JsonKey(name: 'job_id')
  String get jobId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get processed => throw _privateConstructorUsedError;
  int get created => throw _privateConstructorUsedError;
  int get skipped => throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get errors => throw _privateConstructorUsedError;

  /// Serializes this ImportJobStatus to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportJobStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportJobStatusCopyWith<ImportJobStatus> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportJobStatusCopyWith<$Res> {
  factory $ImportJobStatusCopyWith(
          ImportJobStatus value, $Res Function(ImportJobStatus) then) =
      _$ImportJobStatusCopyWithImpl<$Res, ImportJobStatus>;
  @useResult
  $Res call(
      {@JsonKey(name: 'job_id') String jobId,
      String status,
      int total,
      int processed,
      int created,
      int skipped,
      List<Map<String, dynamic>> errors});
}

/// @nodoc
class _$ImportJobStatusCopyWithImpl<$Res, $Val extends ImportJobStatus>
    implements $ImportJobStatusCopyWith<$Res> {
  _$ImportJobStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportJobStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? status = null,
    Object? total = null,
    Object? processed = null,
    Object? created = null,
    Object? skipped = null,
    Object? errors = null,
  }) {
    return _then(_value.copyWith(
      jobId: null == jobId
          ? _value.jobId
          : jobId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      processed: null == processed
          ? _value.processed
          : processed // ignore: cast_nullable_to_non_nullable
              as int,
      created: null == created
          ? _value.created
          : created // ignore: cast_nullable_to_non_nullable
              as int,
      skipped: null == skipped
          ? _value.skipped
          : skipped // ignore: cast_nullable_to_non_nullable
              as int,
      errors: null == errors
          ? _value.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ImportJobStatusImplCopyWith<$Res>
    implements $ImportJobStatusCopyWith<$Res> {
  factory _$$ImportJobStatusImplCopyWith(_$ImportJobStatusImpl value,
          $Res Function(_$ImportJobStatusImpl) then) =
      __$$ImportJobStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'job_id') String jobId,
      String status,
      int total,
      int processed,
      int created,
      int skipped,
      List<Map<String, dynamic>> errors});
}

/// @nodoc
class __$$ImportJobStatusImplCopyWithImpl<$Res>
    extends _$ImportJobStatusCopyWithImpl<$Res, _$ImportJobStatusImpl>
    implements _$$ImportJobStatusImplCopyWith<$Res> {
  __$$ImportJobStatusImplCopyWithImpl(
      _$ImportJobStatusImpl _value, $Res Function(_$ImportJobStatusImpl) _then)
      : super(_value, _then);

  /// Create a copy of ImportJobStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? status = null,
    Object? total = null,
    Object? processed = null,
    Object? created = null,
    Object? skipped = null,
    Object? errors = null,
  }) {
    return _then(_$ImportJobStatusImpl(
      jobId: null == jobId
          ? _value.jobId
          : jobId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      processed: null == processed
          ? _value.processed
          : processed // ignore: cast_nullable_to_non_nullable
              as int,
      created: null == created
          ? _value.created
          : created // ignore: cast_nullable_to_non_nullable
              as int,
      skipped: null == skipped
          ? _value.skipped
          : skipped // ignore: cast_nullable_to_non_nullable
              as int,
      errors: null == errors
          ? _value._errors
          : errors // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportJobStatusImpl implements _ImportJobStatus {
  const _$ImportJobStatusImpl(
      {@JsonKey(name: 'job_id') required this.jobId,
      required this.status,
      required this.total,
      required this.processed,
      required this.created,
      required this.skipped,
      final List<Map<String, dynamic>> errors = const []})
      : _errors = errors;

  factory _$ImportJobStatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportJobStatusImplFromJson(json);

  @override
  @JsonKey(name: 'job_id')
  final String jobId;
  @override
  final String status;
  @override
  final int total;
  @override
  final int processed;
  @override
  final int created;
  @override
  final int skipped;
  final List<Map<String, dynamic>> _errors;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get errors {
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errors);
  }

  @override
  String toString() {
    return 'ImportJobStatus(jobId: $jobId, status: $status, total: $total, processed: $processed, created: $created, skipped: $skipped, errors: $errors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportJobStatusImpl &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.processed, processed) ||
                other.processed == processed) &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            const DeepCollectionEquality().equals(other._errors, _errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, jobId, status, total, processed,
      created, skipped, const DeepCollectionEquality().hash(_errors));

  /// Create a copy of ImportJobStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportJobStatusImplCopyWith<_$ImportJobStatusImpl> get copyWith =>
      __$$ImportJobStatusImplCopyWithImpl<_$ImportJobStatusImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportJobStatusImplToJson(
      this,
    );
  }
}

abstract class _ImportJobStatus implements ImportJobStatus {
  const factory _ImportJobStatus(
      {@JsonKey(name: 'job_id') required final String jobId,
      required final String status,
      required final int total,
      required final int processed,
      required final int created,
      required final int skipped,
      final List<Map<String, dynamic>> errors}) = _$ImportJobStatusImpl;

  factory _ImportJobStatus.fromJson(Map<String, dynamic> json) =
      _$ImportJobStatusImpl.fromJson;

  @override
  @JsonKey(name: 'job_id')
  String get jobId;
  @override
  String get status;
  @override
  int get total;
  @override
  int get processed;
  @override
  int get created;
  @override
  int get skipped;
  @override
  List<Map<String, dynamic>> get errors;

  /// Create a copy of ImportJobStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportJobStatusImplCopyWith<_$ImportJobStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

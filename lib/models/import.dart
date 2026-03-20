import 'package:freezed_annotation/freezed_annotation.dart';

part 'import.freezed.dart';
part 'import.g.dart';

@freezed
class ImportPreview with _$ImportPreview {
  const factory ImportPreview({
    required List<String> columns,
    @JsonKey(name: 'detected_mapping') required Map<String, String?> detectedMapping,
    @JsonKey(name: 'sample_rows') required List<Map<String, dynamic>> sampleRows,
    @JsonKey(name: 'all_rows') required List<Map<String, dynamic>> allRows,
    @JsonKey(name: 'total_rows') required int totalRows,
  }) = _ImportPreview;

  factory ImportPreview.fromJson(Map<String, dynamic> json) =>
      _$ImportPreviewFromJson(json);
}

@freezed
class ImportStartResponse with _$ImportStartResponse {
  const factory ImportStartResponse({
    @JsonKey(name: 'job_id') required String jobId,
    required String status,
    required int total,
  }) = _ImportStartResponse;

  factory ImportStartResponse.fromJson(Map<String, dynamic> json) =>
      _$ImportStartResponseFromJson(json);
}

@freezed
class ImportJobStatus with _$ImportJobStatus {
  const factory ImportJobStatus({
    @JsonKey(name: 'job_id') required String jobId,
    required String status,
    required int total,
    required int processed,
    required int created,
    required int skipped,
    @Default([]) List<Map<String, dynamic>> errors,
  }) = _ImportJobStatus;

  factory ImportJobStatus.fromJson(Map<String, dynamic> json) =>
      _$ImportJobStatusFromJson(json);
}

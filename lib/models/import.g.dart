// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ImportPreviewImpl _$$ImportPreviewImplFromJson(Map<String, dynamic> json) =>
    _$ImportPreviewImpl(
      columns:
          (json['columns'] as List<dynamic>).map((e) => e as String).toList(),
      detectedMapping:
          Map<String, String?>.from(json['detected_mapping'] as Map),
      sampleRows: (json['sample_rows'] as List<dynamic>)
          .map((e) => e as Map<String, dynamic>)
          .toList(),
      allRows: (json['all_rows'] as List<dynamic>)
          .map((e) => e as Map<String, dynamic>)
          .toList(),
      totalRows: (json['total_rows'] as num).toInt(),
    );

Map<String, dynamic> _$$ImportPreviewImplToJson(_$ImportPreviewImpl instance) =>
    <String, dynamic>{
      'columns': instance.columns,
      'detected_mapping': instance.detectedMapping,
      'sample_rows': instance.sampleRows,
      'all_rows': instance.allRows,
      'total_rows': instance.totalRows,
    };

_$ImportStartResponseImpl _$$ImportStartResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ImportStartResponseImpl(
      jobId: json['job_id'] as String,
      status: json['status'] as String,
      total: (json['total'] as num).toInt(),
    );

Map<String, dynamic> _$$ImportStartResponseImplToJson(
        _$ImportStartResponseImpl instance) =>
    <String, dynamic>{
      'job_id': instance.jobId,
      'status': instance.status,
      'total': instance.total,
    };

_$ImportJobStatusImpl _$$ImportJobStatusImplFromJson(
        Map<String, dynamic> json) =>
    _$ImportJobStatusImpl(
      jobId: json['job_id'] as String,
      status: json['status'] as String,
      total: (json['total'] as num).toInt(),
      processed: (json['processed'] as num).toInt(),
      created: (json['created'] as num).toInt(),
      skipped: (json['skipped'] as num).toInt(),
      errors: (json['errors'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ImportJobStatusImplToJson(
        _$ImportJobStatusImpl instance) =>
    <String, dynamic>{
      'job_id': instance.jobId,
      'status': instance.status,
      'total': instance.total,
      'processed': instance.processed,
      'created': instance.created,
      'skipped': instance.skipped,
      'errors': instance.errors,
    };

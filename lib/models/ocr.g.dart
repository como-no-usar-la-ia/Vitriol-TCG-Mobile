// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ocr.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OcrCandidateImpl _$$OcrCandidateImplFromJson(Map<String, dynamic> json) =>
    _$OcrCandidateImpl(
      text: json['text'] as String,
      confidence: (json['confidence'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$OcrCandidateImplToJson(_$OcrCandidateImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'confidence': instance.confidence,
    };

_$SetInfoImpl _$$SetInfoImplFromJson(Map<String, dynamic> json) =>
    _$SetInfoImpl(
      setCode: json['set_code'] as String?,
      collectorNumber: json['collector_number'] as String?,
      rawText: json['raw_text'] as String?,
    );

Map<String, dynamic> _$$SetInfoImplToJson(_$SetInfoImpl instance) =>
    <String, dynamic>{
      'set_code': instance.setCode,
      'collector_number': instance.collectorNumber,
      'raw_text': instance.rawText,
    };

_$OcrResponseImpl _$$OcrResponseImplFromJson(Map<String, dynamic> json) =>
    _$OcrResponseImpl(
      text: json['text'] as String,
      confidence: (json['confidence'] as num?)?.toDouble(),
      setInfo: json['set_info'] == null
          ? null
          : SetInfo.fromJson(json['set_info'] as Map<String, dynamic>),
      detectedLanguage: json['detected_language'] as String?,
      canonicalName: json['canonical_name'] as String?,
      regionUsed: json['region_used'] as String?,
      processingTimeMs: (json['processing_time_ms'] as num?)?.toInt(),
      cardDetected: json['card_detected'] as bool?,
      candidates: (json['candidates'] as List<dynamic>?)
              ?.map((e) => OcrCandidate.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      semanticCandidates: (json['semantic_candidates'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$OcrResponseImplToJson(_$OcrResponseImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'confidence': instance.confidence,
      'set_info': instance.setInfo,
      'detected_language': instance.detectedLanguage,
      'canonical_name': instance.canonicalName,
      'region_used': instance.regionUsed,
      'processing_time_ms': instance.processingTimeMs,
      'card_detected': instance.cardDetected,
      'candidates': instance.candidates,
      'semantic_candidates': instance.semanticCandidates,
    };

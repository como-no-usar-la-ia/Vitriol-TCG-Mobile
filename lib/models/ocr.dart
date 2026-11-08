import 'package:freezed_annotation/freezed_annotation.dart';

part 'ocr.freezed.dart';
part 'ocr.g.dart';

@freezed
class OcrCandidate with _$OcrCandidate {
  const factory OcrCandidate({
    required String text,
    double? confidence,
  }) = _OcrCandidate;

  factory OcrCandidate.fromJson(Map<String, dynamic> json) =>
      _$OcrCandidateFromJson(json);
}

@freezed
class SetInfo with _$SetInfo {
  const factory SetInfo({
    @JsonKey(name: 'set_code') String? setCode,
    @JsonKey(name: 'collector_number') String? collectorNumber,
    @JsonKey(name: 'raw_text') String? rawText,
  }) = _SetInfo;

  factory SetInfo.fromJson(Map<String, dynamic> json) =>
      _$SetInfoFromJson(json);
}

@freezed
class OcrResponse with _$OcrResponse {
  const factory OcrResponse({
    required String text,
    double? confidence,
    @JsonKey(name: 'set_info') SetInfo? setInfo,
    @JsonKey(name: 'detected_language') String? detectedLanguage,
    @JsonKey(name: 'canonical_name') String? canonicalName,
    @JsonKey(name: 'region_used') String? regionUsed,
    @JsonKey(name: 'processing_time_ms') int? processingTimeMs,
    @JsonKey(name: 'card_detected') bool? cardDetected,
    @Default([]) List<OcrCandidate> candidates,
    @JsonKey(name: 'semantic_candidates') @Default([]) List<Map<String, dynamic>> semanticCandidates,
  }) = _OcrResponse;

  factory OcrResponse.fromJson(Map<String, dynamic> json) =>
      _$OcrResponseFromJson(json);
}

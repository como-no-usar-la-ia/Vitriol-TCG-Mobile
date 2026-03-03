import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_validation.freezed.dart';
part 'deck_validation.g.dart';

@freezed
class ValidationIssue with _$ValidationIssue {
  const factory ValidationIssue({
    required String severity, // "error"|"warning"|"info"
    required String code,
    required String message,
    required Map<String, dynamic> details,
  }) = _ValidationIssue;

  factory ValidationIssue.fromJson(Map<String, dynamic> json) =>
      _$ValidationIssueFromJson(json);
}

@freezed
class DeckValidation with _$DeckValidation {
  const factory DeckValidation({
    @JsonKey(name: 'deck_id') required String deckId,
    @JsonKey(name: 'is_valid') required bool isValid,
    @JsonKey(name: 'format_name') required String formatName,
    required List<ValidationIssue> issues,
    @JsonKey(name: 'total_cards') required int totalCards,
    @JsonKey(name: 'unique_cards') required int uniqueCards,
    String? commander,
  }) = _DeckValidation;

  factory DeckValidation.fromJson(Map<String, dynamic> json) =>
      _$DeckValidationFromJson(json);
}

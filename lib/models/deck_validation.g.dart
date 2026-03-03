// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_validation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ValidationIssueImpl _$$ValidationIssueImplFromJson(
        Map<String, dynamic> json) =>
    _$ValidationIssueImpl(
      severity: json['severity'] as String,
      code: json['code'] as String,
      message: json['message'] as String,
      details: json['details'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$$ValidationIssueImplToJson(
        _$ValidationIssueImpl instance) =>
    <String, dynamic>{
      'severity': instance.severity,
      'code': instance.code,
      'message': instance.message,
      'details': instance.details,
    };

_$DeckValidationImpl _$$DeckValidationImplFromJson(Map<String, dynamic> json) =>
    _$DeckValidationImpl(
      deckId: json['deck_id'] as String,
      isValid: json['is_valid'] as bool,
      formatName: json['format_name'] as String,
      issues: (json['issues'] as List<dynamic>)
          .map((e) => ValidationIssue.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCards: (json['total_cards'] as num).toInt(),
      uniqueCards: (json['unique_cards'] as num).toInt(),
      commander: json['commander'] as String?,
    );

Map<String, dynamic> _$$DeckValidationImplToJson(
        _$DeckValidationImpl instance) =>
    <String, dynamic>{
      'deck_id': instance.deckId,
      'is_valid': instance.isValid,
      'format_name': instance.formatName,
      'issues': instance.issues,
      'total_cards': instance.totalCards,
      'unique_cards': instance.uniqueCards,
      'commander': instance.commander,
    };

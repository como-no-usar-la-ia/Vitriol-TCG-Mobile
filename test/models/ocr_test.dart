import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/models/ocr.dart';

void main() {
  group('OcrCandidate', () {
    test('fromJson with all fields', () {
      final json = {'text': 'Lightning Bolt', 'confidence': 0.98};
      final candidate = OcrCandidate.fromJson(json);
      expect(candidate.text, 'Lightning Bolt');
      expect(candidate.confidence, 0.98);
    });

    test('fromJson without confidence', () {
      final json = {'text': 'Counterspell'};
      final candidate = OcrCandidate.fromJson(json);
      expect(candidate.text, 'Counterspell');
      expect(candidate.confidence, isNull);
    });
  });

  group('SetInfo', () {
    test('fromJson snake_case mapping', () {
      final json = {
        'set_code': 'M21',
        'collector_number': '123',
        'raw_text': 'M21 · EN',
      };
      final setInfo = SetInfo.fromJson(json);
      expect(setInfo.setCode, 'M21');
      expect(setInfo.collectorNumber, '123');
      expect(setInfo.rawText, 'M21 · EN');
    });

    test('fromJson all nulls', () {
      final json = <String, dynamic>{};
      final setInfo = SetInfo.fromJson(json);
      expect(setInfo.setCode, isNull);
      expect(setInfo.collectorNumber, isNull);
      expect(setInfo.rawText, isNull);
    });
  });

  group('OcrResponse', () {
    test('fromJson with all optional fields', () {
      final json = {
        'text': 'Lightning Bolt',
        'confidence': 0.95,
        'set_info': {
          'set_code': 'M21',
          'collector_number': '123',
        },
        'detected_language': 'en',
        'canonical_name': 'Lightning Bolt',
        'region_used': 'auto',
        'processing_time_ms': 450,
        'candidates': [
          {'text': 'Lightning Bolt', 'confidence': 0.95},
          {'text': 'Lightning Strike'},
        ],
      };
      final response = OcrResponse.fromJson(json);
      expect(response.text, 'Lightning Bolt');
      expect(response.confidence, 0.95);
      expect(response.setInfo?.setCode, 'M21');
      expect(response.setInfo?.collectorNumber, '123');
      expect(response.detectedLanguage, 'en');
      expect(response.canonicalName, 'Lightning Bolt');
      expect(response.regionUsed, 'auto');
      expect(response.processingTimeMs, 450);
      expect(response.candidates.length, 2);
      expect(response.candidates.first.text, 'Lightning Bolt');
    });

    test('fromJson minimal — defaults apply', () {
      final json = {'text': 'Rayo'};
      final response = OcrResponse.fromJson(json);
      expect(response.text, 'Rayo');
      expect(response.canonicalName, isNull);
      expect(response.setInfo, isNull);
      expect(response.candidates, isEmpty);
      expect(response.semanticCandidates, isEmpty);
    });

    test('canonical_name is null when not present', () {
      final json = {'text': 'Tolsimir Sangrelobo', 'detected_language': 'es'};
      final response = OcrResponse.fromJson(json);
      expect(response.canonicalName, isNull);
      expect(response.detectedLanguage, 'es');
    });

    test('candidates defaults to empty list when field absent', () {
      final json = {'text': 'Dark Ritual'};
      final response = OcrResponse.fromJson(json);
      expect(response.candidates, isEmpty);
    });

    test('card_detected maps from snake_case (telemetría del OCR)', () {
      final json = {
        'text': 'Lightning Bolt',
        'card_detected': true,
      };
      final response = OcrResponse.fromJson(json);
      expect(response.cardDetected, isTrue);
    });
  });
}

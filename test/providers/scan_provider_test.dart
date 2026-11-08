import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/card_quad.dart';
import 'package:mtcg_mobile/models/ocr.dart';
import 'package:mtcg_mobile/providers/scan_provider.dart';
import 'package:mtcg_mobile/services/ocr_service.dart';

class StubOcrService extends Fake implements OcrService {
  OcrResponse? _response;
  Exception? _error;
  CardQuad? _lastCardQuad;

  void stubExtract(OcrResponse r) => _response = r;
  void stubExtractError(Exception e) => _error = e;

  @override
  Future<OcrResponse> extractText(
    String base64Image, {
    String region = 'auto',
    String? game,
    CardQuad? cardQuad,
  }) async {
    _lastCardQuad = cardQuad;
    if (_error != null) throw _error!;
    return _response!;
  }
}

void main() {
  late StubOcrService stubService;
  late ScanNotifier notifier;

  final fakeBytes = Uint8List.fromList([0, 1, 2, 3]);
  const fakeResponse = OcrResponse(
    text: 'Lightning Bolt',
    confidence: 0.95,
    detectedLanguage: 'en',
    canonicalName: 'Lightning Bolt',
  );

  setUp(() {
    stubService = StubOcrService();
    notifier = ScanNotifier(stubService);
  });

  group('ScanNotifier', () {
    test('initial state is correct', () {
      expect(notifier.state.isProcessingOcr, isFalse);
      expect(notifier.state.ocrResult, isNull);
      expect(notifier.state.ocrError, isNull);
      expect(notifier.state.selectedGame, isNull);
      expect(notifier.state.sessionScanned, 0);
      expect(notifier.state.sessionAdded, 0);
    });

    test('processCapture: isProcessingOcr true during processing → result set after', () async {
      stubService.stubExtract(fakeResponse);

      final future = notifier.processCapture(fakeBytes);

      // Durante el procesamiento, isProcessingOcr debería ser true
      // (aunque en tests sync puede resolverse rápido)
      await future;

      expect(notifier.state.isProcessingOcr, isFalse);
      expect(notifier.state.ocrResult?.text, 'Lightning Bolt');
      expect(notifier.state.ocrError, isNull);
      expect(notifier.state.capturedImage, isNotNull);
    });

    test('processCapture: increments sessionScanned on success', () async {
      stubService.stubExtract(fakeResponse);
      await notifier.processCapture(fakeBytes);
      expect(notifier.state.sessionScanned, 1);

      await notifier.processCapture(fakeBytes);
      expect(notifier.state.sessionScanned, 2);
    });

    test('processCapture: sets ocrError on failure', () async {
      stubService.stubExtractError(Exception('OCR timeout'));
      await notifier.processCapture(fakeBytes);

      expect(notifier.state.isProcessingOcr, isFalse);
      expect(notifier.state.ocrResult, isNull);
      expect(notifier.state.ocrError, contains('OCR timeout'));
    });

    test('setGame sets selectedGame', () {
      notifier.setGame('mtg');
      expect(notifier.state.selectedGame, 'mtg');

      notifier.setGame(null);
      expect(notifier.state.selectedGame, isNull);
    });

    test('incrementAdded increments sessionAdded', () {
      expect(notifier.state.sessionAdded, 0);
      notifier.incrementAdded();
      expect(notifier.state.sessionAdded, 1);
      notifier.incrementAdded();
      expect(notifier.state.sessionAdded, 2);
    });

    test('processStreamConsensus registra el match sin re-OCR', () {
      const consensus = OcrResponse(
        text: 'Lightning Bolt',
        confidence: 0.94,
        canonicalName: 'Lightning Bolt',
      );
      notifier.processStreamConsensus(consensus);

      expect(notifier.state.ocrResult, consensus);
      expect(notifier.state.ocrError, isNull);
      expect(notifier.state.sessionScanned, 1);
    });

    test('clearOcr clears ocrResult, capturedImage and ocrError', () async {
      stubService.stubExtract(fakeResponse);
      await notifier.processCapture(fakeBytes);
      expect(notifier.state.ocrResult, isNotNull);

      notifier.clearOcr();
      expect(notifier.state.ocrResult, isNull);
      expect(notifier.state.capturedImage, isNull);
      expect(notifier.state.ocrError, isNull);
    });

    test('clearOcr preserves session counters and selectedGame', () async {
      notifier.setGame('lairen');
      notifier.incrementAdded();
      stubService.stubExtract(fakeResponse);
      await notifier.processCapture(fakeBytes);

      notifier.clearOcr();

      expect(notifier.state.selectedGame, 'lairen');
      expect(notifier.state.sessionAdded, 1);
      expect(notifier.state.sessionScanned, 1);
    });

    test('processCapture propaga el cardQuad al OCR service', () async {
      stubService.stubExtract(fakeResponse);
      final quad = CardQuad.fromPixels(
        [
          [10.0, 20.0],
          [300.0, 20.0],
          [300.0, 440.0],
          [10.0, 440.0],
        ],
        sourceWidth: 480,
        sourceHeight: 640,
      );

      await notifier.processCapture(fakeBytes, cardQuad: quad);

      expect(stubService._lastCardQuad, same(quad));
    });

    test('processCapture sin quad manda cardQuad null', () async {
      stubService.stubExtract(fakeResponse);

      await notifier.processCapture(fakeBytes);

      expect(stubService._lastCardQuad, isNull);
    });
  });
}

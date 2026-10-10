import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:mtcg_mobile/services/ocr_service.dart';
import 'package:mtcg_mobile/models/ocr.dart';

void main() {
  late Dio dio;
  late DioAdapter dioAdapter;
  late OcrService ocrService;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://test.api'));
    dioAdapter = DioAdapter(dio: dio);
    ocrService = OcrService(dio);
  });

  group('OcrService.extractText', () {
    const b64 = 'abc123base64data';

    test('sends POST to /ocr/extract with data URL and game param', () async {
      dioAdapter.onPost(
        '/ocr/extract',
        (server) => server.reply(200, {
          'text': 'Lightning Bolt',
          'confidence': 0.95,
          'detected_language': 'en',
          'candidates': [],
        }),
        data: {
          'image': 'data:image/jpeg;base64,$b64',
          'region': 'auto',
          'game': 'mtg',
        },
      );

      final result = await ocrService.extractText(b64, game: 'mtg');
      expect(result, isA<OcrResponse>());
      expect(result.text, 'Lightning Bolt');
      expect(result.confidence, 0.95);
    });

    test('sends POST without game param when not provided', () async {
      dioAdapter.onPost(
        '/ocr/extract',
        (server) => server.reply(200, {
          'text': 'Counterspell',
          'candidates': [],
        }),
        data: {
          'image': 'data:image/jpeg;base64,$b64',
          'region': 'auto',
        },
      );

      final result = await ocrService.extractText(b64);
      expect(result.text, 'Counterspell');
    });

    test('includes canonical_name when present in response', () async {
      dioAdapter.onPost(
        '/ocr/extract',
        (server) => server.reply(200, {
          'text': 'Rayo',
          'detected_language': 'es',
          'canonical_name': 'Lightning Bolt',
          'candidates': [],
        }),
        data: {
          'image': 'data:image/jpeg;base64,$b64',
          'region': 'auto',
        },
      );

      final result = await ocrService.extractText(b64);
      expect(result.canonicalName, 'Lightning Bolt');
      expect(result.detectedLanguage, 'es');
    });
  });

  group('OcrService.checkHealth', () {
    test('returns true on 200', () async {
      dioAdapter.onGet(
        '/ocr/health',
        (server) => server.reply(200, {'status': 'ok'}),
      );
      final result = await ocrService.checkHealth();
      expect(result, isTrue);
    });

    test('returns false on network error', () async {
      // Silenciar debugPrint: el servicio loguea la excepción esperada y
      // DioException.toString() imprime "Error: ..." en línea propia, lo que
      // contamina la salida de la suite (y los logs de CI).
      final originalPrint = debugPrint;
      debugPrint = (String? message, {int? wrapWidth}) {};
      addTearDown(() => debugPrint = originalPrint);

      // No mock registered → error
      final dio2 = Dio(BaseOptions(baseUrl: 'https://unreachable.invalid'));
      final service2 = OcrService(dio2);
      final result = await service2.checkHealth();
      expect(result, isFalse);
    });
  });
}

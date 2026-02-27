import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api/client.dart';
import '../models/ocr.dart';

class OcrService {
  final Dio _dio;

  OcrService(this._dio);

  /// POST /ocr/extract
  /// La imagen se envía como data URL: "data:image/jpeg;base64,<b64>"
  /// Timeout extendido a 90s: el pipeline OCR + resolución semántica puede tardar.
  Future<OcrResponse> extractText(
    String base64Image, {
    String region = 'auto',
    String? game,
  }) async {
    try {
      final body = <String, dynamic>{
        'image': 'data:image/jpeg;base64,$base64Image',
        'region': region,
      };
      if (game != null) body['game'] = game;

      final response = await _dio.post<Map<String, dynamic>>(
        '/ocr/extract',
        data: body,
        options: Options(receiveTimeout: const Duration(seconds: 90)),
      );
      return OcrResponse.fromJson(response.data!);
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<bool> checkHealth() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/ocr/health');
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}

final ocrServiceProvider = Provider<OcrService>((ref) {
  return OcrService(ref.read(dioProvider));
});

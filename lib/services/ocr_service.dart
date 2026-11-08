import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api/api_error.dart';
import '../core/api/client.dart';
import '../features/scan/utils/card_quad.dart';
import '../models/ocr.dart';

class OcrService {
  final Dio _dio;

  OcrService(this._dio);

  /// POST /ocr/extract
  /// La imagen se envía como data URL: "data:image/jpeg;base64,<b64>"
  /// Timeout extendido a 90s: el pipeline OCR + resolución semántica puede tardar.
  ///
  /// [cardQuad]: contorno de la carta detectado on-device, en píxeles de
  /// la imagen enviada. El OCR lo usa para rectificar perspectiva sin
  /// correr su detección propia (campo opcional del contrato).
  Future<OcrResponse> extractText(
    String base64Image, {
    String region = 'auto',
    String? game,
    CardQuad? cardQuad,
  }) async {
    try {
      final body = <String, dynamic>{
        'image': 'data:image/jpeg;base64,$base64Image',
        'region': region,
      };
      if (game != null) body['game'] = game;
      if (cardQuad != null) body['card_quad'] = cardQuad.toPixelList();

      final response = await _dio.post<Map<String, dynamic>>(
        '/ocr/extract',
        data: body,
        options: Options(receiveTimeout: const Duration(seconds: 90)),
      );
      return OcrResponse.fromJson(response.data ?? (throw const ApiError(message: 'Respuesta vacía del servidor', statusCode: 0)));
    } on DioException catch (e) {
      throw parseDioError(e);
    }
  }

  Future<bool> checkHealth() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/ocr/health');
      return response.statusCode == 200;
    } catch (e) {
      debugPrint('[OcrService] Health check falló: $e');
      return false;
    }
  }
}

final ocrServiceProvider = Provider<OcrService>((ref) {
  return OcrService(ref.read(dioProvider));
});

import 'dart:ui' show Offset, Rect;

import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/card_quad.dart';

/// Quad perimetral (horario desde TL) de w x h en (left, top).
List<Offset> _rectPoints(double left, double top, double w, double h) {
  return [
    Offset(left, top),
    Offset(left + w, top),
    Offset(left + w, top + h),
    Offset(left, top + h),
  ];
}

void main() {
  group('CardQuad geometría', () {
    test('test_aspect_cuadrado_perfecto_5_7', () {
      final quad = CardQuad(
        corners: _rectPoints(100, 80, 350, 490),
        sourceWidth: 640,
        sourceHeight: 800,
      );

      expect(quad.aspect, closeTo(5 / 7, 0.01));
    });

    test('test_area_ratio_sobre_frame_completo', () {
      // 350x490 en un frame 500x700 = 0.49
      final quad = CardQuad(
        corners: _rectPoints(75, 105, 350, 490),
        sourceWidth: 500,
        sourceHeight: 700,
      );

      expect(quad.areaRatio, closeTo(0.49, 0.01));
    });

    test('test_bounding_rect_cubre_esquinas', () {
      // Quad con vértices en orden NO canónico: el bounding debe igual.
      final quad = CardQuad(
        corners: [
          const Offset(400, 500),
          const Offset(100, 500),
          const Offset(100, 100),
          const Offset(400, 100),
        ],
        sourceWidth: 500,
        sourceHeight: 700,
      );

      expect(quad.boundingRect, const Rect.fromLTWH(100, 100, 300, 400));
    });

    test('test_es_valido_para_carta_en_rango', () {
      // Carta 5:7 al 50% del frame: caso feliz.
      final quad = CardQuad(
        corners: _rectPoints(90, 125, 320, 450),
        sourceWidth: 500,
        sourceHeight: 700,
      );

      expect(quad.isValidForCard, isTrue);
    });

    test('test_rechaza_contorno_alargado', () {
      // Rect 2:1 (una mesa, no una carta).
      final quad = CardQuad(
        corners: _rectPoints(50, 100, 400, 200),
        sourceWidth: 500,
        sourceHeight: 700,
      );

      expect(quad.isValidForCard, isFalse);
    });

    test('test_rechaza_area_demasiado_chica', () {
      // 5:7 pero al 10% del frame: detalle, no carta para capturar.
      final quad = CardQuad(
        corners: _rectPoints(200, 300, 100, 140),
        sourceWidth: 500,
        sourceHeight: 700,
      );

      expect(quad.areaRatio, lessThan(CardQuad.minAreaRatio));
      expect(quad.isValidForCard, isFalse);
    });
  });

  group('CardQuad transformaciones', () {
    test('test_scale_to_reexpresa_en_otra_resolucion', () {
      final quad = CardQuad(
        corners: _rectPoints(160, 240, 320, 448),
        sourceWidth: 640,
        sourceHeight: 960,
      );

      final escalado = quad.scaleTo(width: 1920, height: 2880);

      expect(escalado.sourceWidth, 1920);
      final rect = escalado.boundingRect;
      expect(rect.left, closeTo(480, 1));
      expect(rect.top, closeTo(720, 1));
      expect(rect.width, closeTo(960, 2));
      expect(rect.height, closeTo(1344, 2));
    });

    test('test_rotate_90_mapea_sensor_a_display', () {
      // Frame de sensor landscape 1920x1080; carta centrada.
      // Convención de frame_encoder: copyRotate(90) gira horario.
      // Un punto (x, y) del sensor → (H-1-y, x) del display.
      final quad = CardQuad(
        corners: _rectPoints(560, 240, 800, 600),
        sourceWidth: 1920,
        sourceHeight: 1080,
      );

      final rotado = quad.rotate(90);

      expect(rotado.sourceWidth, 1080);
      expect(rotado.sourceHeight, 1920);
      // El TL del sensor (560,240) → display (1079-240, 560) = (839, 560).
      // Como el bounding se recalcula sobre los 4 puntos, validamos el rect:
      final rect = rotado.boundingRect;
      expect(rect.left, closeTo(839 - 600 + 1, 2)); // ancho del rect rotado
      expect(rect.top, closeTo(560, 2));
      expect(rect.width, closeTo(600, 2));
      expect(rect.height, closeTo(800, 2));
    });

    test('test_rotate_0_no_cambia', () {
      final puntos = _rectPoints(10, 20, 300, 420);
      final quad = CardQuad(
        corners: puntos,
        sourceWidth: 640,
        sourceHeight: 800,
      );

      expect(identical(quad.rotate(0), quad), isTrue);
      expect(identical(quad.rotate(360), quad), isTrue);
    });

    test('test_iou_mismo_quad_es_uno', () {
      final quad = CardQuad(
        corners: _rectPoints(100, 100, 300, 420),
        sourceWidth: 640,
        sourceHeight: 800,
      );

      expect(quad.iou(quad), closeTo(1.0, 0.001));
    });

    test('test_iou_quads_desplazados', () {
      final a = CardQuad(
        corners: _rectPoints(0, 0, 200, 280),
        sourceWidth: 640,
        sourceHeight: 800,
      );
      final b = CardQuad(
        corners: _rectPoints(100, 0, 200, 280), // 50% de solape horizontal
        sourceWidth: 640,
        sourceHeight: 800,
      );

      // Intersección 100x280, unión 300x280 → IoU = 1/3.
      expect(a.iou(b), closeTo(1 / 3, 0.01));
    });

    test('test_to_pixel_list_serializa_cuatro_puntos', () {
      final quad = CardQuad(
        corners: _rectPoints(10, 20, 300, 420),
        sourceWidth: 640,
        sourceHeight: 800,
      );

      final pixeles = quad.toPixelList();

      expect(pixeles, hasLength(4));
      expect(pixeles.first, [10.0, 20.0]);
      expect(pixeles[2], [310.0, 440.0]);
    });

    test('test_from_pixels_reconstruye', () {
      final quad = CardQuad.fromPixels(
        [
          [10.0, 20.0],
          [310.0, 20.0],
          [310.0, 440.0],
          [10.0, 440.0],
        ],
        sourceWidth: 640,
        sourceHeight: 800,
      );

      expect(quad.aspect, closeTo(300 / 420, 0.01));
    });
  });

  group('cornersTlBr', () {
    test('test_ordena_esquinas_en_orden_canonico', () {
      // Orden de entrada deliberadamente no canónico.
      final quad = [
        const Offset(300, 400), // BL
        const Offset(100, 100), // TL
        const Offset(300, 100), // TR
        const Offset(100, 400), // BR... (en perimetral sería BL)
      ];

      final (tl, tr, br, bl) = cornersTlBr(quad);

      expect(tl, const Offset(100, 100));
      expect(tr, const Offset(300, 100));
      expect(br, const Offset(300, 400));
      expect(bl, const Offset(100, 400));
    });
  });
}

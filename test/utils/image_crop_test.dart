import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:mtcg_mobile/features/scan/utils/card_quad.dart';
import 'package:mtcg_mobile/features/scan/utils/image_crop.dart';

/// Imagen sintética 1000x1400 (portrait) con rectángulo contrastado.
Uint8List _imagenConCarta() {
  final src = img.Image(width: 1000, height: 1400);
  img.fill(src, color: img.ColorRgb8(10, 10, 10));
  img.fillRect(
    src,
    x1: 200,
    y1: 280,
    x2: 800,
    y2: 1120, // 600x840 = ratio 5:7 al 36% del área
    color: img.ColorRgb8(240, 240, 240),
  );
  return Uint8List.fromList(img.encodeJpg(src, quality: 90));
}

CardQuad _quadCarta() {
  return CardQuad(
    corners: const [
      Offset(200, 280),
      Offset(800, 280),
      Offset(800, 1120),
      Offset(200, 1120),
    ],
    sourceWidth: 1000,
    sourceHeight: 1400,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('cropToCardRegionWithQuad', () {
    test('test_sin_quad_recorte_fijo_historico', () {
      final result = cropToCardRegionWithQuad(_imagenConCarta());

      // Recorte fijo: 80% del ancho (800), ratio 7:5 → alto min(1120, 95%).
      final decoded = img.decodeImage(result.jpeg)!;
      expect(decoded.width, 800);
      expect(decoded.height, 1120);
      expect(result.quad, isNull);
    });

    test('test_con_quad_recorta_bounding_con_margen', () {
      final result = cropToCardRegionWithQuad(_imagenConCarta(), quad: _quadCarta());

      final decoded = img.decodeImage(result.jpeg)!;
      // Bounding 600x840 + margen 2% del lado menor (12px) por lado:
      // 624x864 con el margen repartido.
      expect(decoded.width, inInclusiveRange(614, 634));
      expect(decoded.height, inInclusiveRange(854, 874));
    });

    test('test_con_quad_reexpresa_puntos_en_coords_del_crop', () {
      final result = cropToCardRegionWithQuad(_imagenConCarta(), quad: _quadCarta());

      final quad = result.quad!;
      expect(quad.sourceWidth, greaterThan(600));
      // El quad original empezaba en (200,280); tras el recorte con margen,
      // la esquina TL queda a ~margen (12px) del origen del crop.
      final rect = quad.boundingRect;
      expect(rect.left, inInclusiveRange(4, 24));
      expect(rect.top, inInclusiveRange(4, 24));
      // El tamaño del quad dentro del crop es el original: 600x840.
      expect(rect.width, closeTo(600, 2));
      expect(rect.height, closeTo(840, 2));
    });

    test('test_carta_lejana_recorta_por_quad_pese_a_area_baja', () {
      // FIX del bug original: una carta al ~18% del frame (lejos de la
      // cámara) tiene área < minAreaRatio (0.30, gate de captura) pero
      // >= minCropAreaRatio (0.12): el recorte pegado la normaliza igual.
      // 460x644 (5:7) en 1000x1400 → área 0.21: bajo el gate de captura
      // (0.30) pero sobre el piso de recorte (0.12).
      final quadLejano = CardQuad(
        corners: const [
          Offset(270, 380),
          Offset(730, 380),
          Offset(730, 1024),
          Offset(270, 1024),
        ],
        sourceWidth: 1000,
        sourceHeight: 1400,
      );
      expect(quadLejano.areaRatio, lessThan(0.30));
      expect(quadLejano.isCropableForCard, isTrue);

      final result = cropToCardRegionWithQuad(
        _imagenConCarta(),
        quad: quadLejano,
      );

      // Recorte por quad (~460 + margen), NO el fijo de 800.
      final decoded = img.decodeImage(result.jpeg)!;
      expect(decoded.width, inInclusiveRange(468, 488));
      expect(result.quad, isNotNull);
    });

    test('test_quad_invalido_cae_al_recorte_fijo', () {
      // Quad con aspect de caja alargada: no es carta, el crop no debe
      // confiar en él.
      final invalido = CardQuad(
        corners: const [
          Offset(50, 100),
          Offset(950, 100),
          Offset(950, 300),
          Offset(50, 300),
        ],
        sourceWidth: 1000,
        sourceHeight: 1400,
      );

      final result = cropToCardRegionWithQuad(
        _imagenConCarta(),
        quad: invalido,
      );

      final decoded = img.decodeImage(result.jpeg)!;
      expect(decoded.width, 800); // recorte fijo
      expect(result.quad, isNull);
    });
  });

  group('cropToCardRegion (compatibilidad)', () {
    test('test_wrapper_devuelve_solo_el_jpeg', () {
      final jpeg = cropToCardRegion(_imagenConCarta());

      final decoded = img.decodeImage(jpeg)!;
      expect(decoded.width, 800);
      expect(decoded.height, 1120);
    });
  });
}

import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show Offset, Rect;

import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/card_aligner.dart';
import 'package:mtcg_mobile/features/scan/utils/card_quad.dart';

/// Dibuja una "carta" (rect claro) sobre fondo oscuro en luma compacta.
Uint8List _plano({
  required int width,
  required int height,
  Rect? carta,
  int fondo = 25,
  int cartaLuma = 230,
  bool ruido = false,
}) {
  final plano = Uint8List(width * height)..fillRange(0, width * height, fondo);
  if (ruido) {
    // Ruido débil determinista (gradientes L1 ≤ 12): mesa con textura.
    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width; x++) {
        plano[y * width + x] =
            fondo + ((x * 7 + y * 13) % 7);
      }
    }
  }
  if (carta == null) return plano;
  final x0 = carta.left.floor().clamp(0, width);
  final y0 = carta.top.floor().clamp(0, height);
  final x1 = carta.right.ceil().clamp(0, width);
  final y1 = carta.bottom.ceil().clamp(0, height);
  for (var y = y0; y < y1; y++) {
    plano.fillRange(y * width + x0, y * width + x1, cartaLuma);
  }
  return plano;
}

/// Rect de carta (aspecto [aspect] = ancho/alto) centrado en el plano,
/// ocupando [areaRatio] del área total.
Rect _cartaCentrada({
  required int width,
  required int height,
  required double areaRatio,
  required double aspect,
  Offset? centro,
}) {
  final area = areaRatio * width * height;
  final w = math.sqrt(area * aspect);
  final h = w / aspect;
  final c = centro ?? Offset(width / 2, height / 2);
  return Rect.fromCenter(center: c, width: w, height: h);
}

void main() {
  // Plano portrait tipo foto sub-muestreada: carta de pie (5:7).
  const aligner = CardAligner();

  group('CardAligner carta centrada (plano portrait)', () {
    test('test_encuentra_carta_a_varias_escalas', () {
      for (final areaRatio in [0.15, 0.35, 0.60]) {
        final carta = _cartaCentrada(
          width: 240,
          height: 320,
          areaRatio: areaRatio,
          aspect: CardQuad.cardAspectTarget,
        );
        final found = aligner.findCard(
          _plano(width: 240, height: 320, carta: carta),
          width: 240,
          height: 320,
        );

        expect(found, isNotNull, reason: 'área $areaRatio debe encontrarse');
        final rect = found!.quad.boundingRect;
        expect(rect.center.dx, closeTo(120, 8));
        expect(rect.center.dy, closeTo(160, 8));
        expect(rect.height, closeTo(carta.height, 12),
            reason: 'escala: alto dentro de un paso de barrido');
        expect(found.quad.aspect, closeTo(CardQuad.cardAspectTarget, 0.05));
      }
    });

    test('test_encuentra_carta_desplazada_dentro_de_la_ventana', () {
      // Centro corrido +6% en x y +4% en y: dentro de los offsets ±8%.
      final carta = _cartaCentrada(
        width: 240,
        height: 320,
        areaRatio: 0.35,
        aspect: CardQuad.cardAspectTarget,
        centro: const Offset(134.4, 172.8),
      );
      final found = aligner.findCard(
        _plano(width: 240, height: 320, carta: carta),
        width: 240,
        height: 320,
      );

      expect(found, isNotNull);
      final rect = found!.quad.boundingRect;
      expect(rect.center.dx, closeTo(134, 10));
      expect(rect.center.dy, closeTo(173, 10));
    });
  });

  group('CardAligner rechazos', () {
    test('test_plano_uniforme_retorna_null', () {
      expect(
        aligner.findCard(
          _plano(width: 240, height: 320),
          width: 240,
          height: 320,
        ),
        isNull,
      );
    });

    test('test_carta_cortada_por_el_borde_no_lockea', () {
      // La mitad derecha de la carta queda fuera del plano: solo 3 lados
      // con borde → falla la cobertura y no debe inventar un lock.
      const carta = Rect.fromLTWH(130, 90, 240, 190); // sale del plano
      expect(
        aligner.findCard(
          _plano(width: 240, height: 320, carta: carta),
          width: 240,
          height: 320,
        ),
        isNull,
      );
    });
  });

  group('CardAligner robustez', () {
    test('test_fondo_con_textura_debil_sigue_encontrando', () {
      final carta = _cartaCentrada(
        width: 240,
        height: 320,
        areaRatio: 0.35,
        aspect: CardQuad.cardAspectTarget,
      );
      final found = aligner.findCard(
        _plano(width: 240, height: 320, carta: carta, ruido: true),
        width: 240,
        height: 320,
      );

      expect(found, isNotNull);
      expect(found!.quad.boundingRect.center.dy, closeTo(160, 10));
    });

    test('test_plano_landscape_con_carta_acostada', () {
      // Preview de sensor: 320x240 landscape, carta de pie en display =
      // acostada en el plano (7:5).
      final carta = _cartaCentrada(
        width: 320,
        height: 240,
        areaRatio: 0.40,
        aspect: 7 / 5,
      );
      final found = aligner.findCard(
        _plano(width: 320, height: 240, carta: carta),
        width: 320,
        height: 240,
        aspectTarget: 7 / 5,
      );

      expect(found, isNotNull);
      expect(found!.quad.aspect, closeTo(7 / 5, 0.05));
      expect(found.quad.boundingRect.width,
          closeTo(carta.width, 12));
    });

    test('test_plano_chico_se_rechaza_sin_crash', () {
      expect(
        aligner.findCard(
          _plano(width: 48, height: 64),
          width: 48,
          height: 64,
        ),
        isNull,
      );
    });
  });
}

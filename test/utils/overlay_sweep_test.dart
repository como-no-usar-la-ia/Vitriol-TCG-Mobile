import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtcg_mobile/features/scan/utils/card_quad.dart';
import 'package:mtcg_mobile/features/scan/utils/overlay_sweep.dart';
import 'package:mtcg_mobile/features/scan/widgets/scan_overlay.dart';

const _guia = Rect.fromLTWH(40, 60, 320, 448);

void main() {
  group('sweepRect (barrido de búsqueda)', () {
    test('test_en_cero_es_el_nucleo_centrado', () {
      final rect = sweepRect(guide: _guia, t: 0);
      expect(rect.center.dx, closeTo(_guia.center.dx, 0.001));
      expect(rect.center.dy, closeTo(_guia.center.dy, 0.001));
      expect(rect.width, closeTo(_guia.width * 0.12, 0.001));
      expect(rect.height, closeTo(_guia.height * 0.12, 0.001));
    });

    test('test_en_uno_es_el_marco_guia_completo', () {
      final rect = sweepRect(guide: _guia, t: 1);
      expect(rect, _guia);
    });

    test('test_mantiene_el_aspecto_del_guia_en_todo_el_barrido', () {
      // "Siempre en la relación de carta": el rect nunca se deforma.
      for (var i = 0; i <= 10; i++) {
        final rect = sweepRect(guide: _guia, t: i / 10);
        expect(rect.width / rect.height,
            closeTo(_guia.width / _guia.height, 0.0001));
      }
    });

    test('test_monotonico_y_centrado_con_ease_out', () {
      var previousWidth = -1.0;
      for (var i = 0; i <= 10; i++) {
        final rect = sweepRect(guide: _guia, t: i / 10);
        expect(rect.width, greaterThan(previousWidth));
        // Roundtrip fromCenter: tolerancia por redondeo de doble.
        expect(rect.center.dx, closeTo(_guia.center.dx, 0.001));
        expect(rect.center.dy, closeTo(_guia.center.dy, 0.001));
        previousWidth = rect.width;
      }
      // easeOutCubic: la primera mitad del tiempo recorre más que la
      // segunda (frena al llegar a los límites).
      final mitad = sweepRect(guide: _guia, t: 0.5);
      expect(
        mitad.width - _guia.width * 0.12,
        greaterThan(_guia.width - mitad.width),
        reason: 'crece rápido al principio, desacelera al final',
      );
    });

    test('test_t_fuera_de_rango_se_clampea', () {
      expect(sweepRect(guide: _guia, t: -0.5), sweepRect(guide: _guia, t: 0));
      expect(sweepRect(guide: _guia, t: 1.7), sweepRect(guide: _guia, t: 1));
    });
  });

  group('ScanOverlay widget', () {
    Widget host(Widget child) {
      return MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      );
    }

    testWidgets('test_sin_quad_anima_el_barrido_sin_explotar', (tester) async {
      await tester.pumpWidget(host(const ScanOverlay()));
      // Dos ciclos de animación: el repeat() no debe lanzar y el widget
      // sigue vivo (el CustomPaint repinta por tick).
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(ScanOverlay), findsOneWidget);
    });

    testWidgets('test_con_quad_frena_y_vuelve_a_buscar', (tester) async {
      final quad = CardQuad(
        corners: const [
          Offset(60, 80),
          Offset(300, 80),
          Offset(300, 480),
          Offset(60, 480),
        ],
        sourceWidth: 400,
        sourceHeight: 700,
      );
      await tester.pumpWidget(host(ScanOverlay(quad: quad)));
      // Con quad la animación se detiene (didUpdateWidget) y el painter
      // recibe sweepProgress null: dibuja el quad, no el barrido.
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(ScanOverlay), findsOneWidget);

      // Al perder el quad reanuda el barrido sin errores.
      await tester.pumpWidget(host(const ScanOverlay()));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(ScanOverlay), findsOneWidget);
    });
  });
}

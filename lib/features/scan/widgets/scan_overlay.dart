import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../utils/card_quad.dart';

/// Overlay del escáner: marco guía 5:7 fijo + quad dinámico que sigue a
/// la carta cuando el detector la encuentra.
///
/// - Sin quad: marco fijo histórico como guía ("alineá la carta acá").
/// - Quad detectado (amarillo): esquinas sobre el contorno real.
/// - Quad estable/ válido (verde): encuadre listo para capturar.
class ScanOverlay extends StatelessWidget {
  const ScanOverlay({
    super.key,
    this.quad,
    this.quadStable = false,
  });

  /// Quad en píxeles de la imagen display (preview ya rotado) o null.
  final CardQuad? quad;

  final bool quadStable;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ScanOverlayPainter(
        hintText: context.l10n.hintAlignCard,
        quad: quad,
        quadStable: quadStable,
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _ScanOverlayPainter extends CustomPainter {
  _ScanOverlayPainter({
    required this.hintText,
    this.quad,
    required this.quadStable,
  });

  final String hintText;

  final CardQuad? quad;

  final bool quadStable;

  static const double _cornerLen = 28.0;
  static const double _cornerWidth = 4.0;
  static const double _borderWidth = 1.0;

  @override
  void paint(Canvas canvas, Size size) {
    // Marco proporcional 5:7 (proporción de una carta Magic)
    final cardW = size.width * 0.80;
    final cardH = cardW * 7 / 5;
    final cardX = (size.width - cardW) / 2;
    final cardY = (size.height - cardH) / 2;
    final cardRect = Rect.fromLTWH(cardX, cardY, cardW, cardH);

    // Fondo oscuro con hueco rectangular (sin radio — look industrial)
    final overlayPath = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRect(cardRect);

    canvas.drawPath(
      overlayPath,
      Paint()
        ..color = Colors.black.withOpacity(0.55)
        ..style = PaintingStyle.fill,
    );

    // Borde del marco: línea sutil con color apagado
    canvas.drawRect(
      cardRect,
      Paint()
        ..color = VitrioleColors.vitriolDim.withOpacity(0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = _borderWidth,
    );

    if (quad != null) {
      _paintDetectedQuad(canvas, size, quad!);
    } else {
      _paintCorners(canvas, cardRect, VitrioleColors.vitriolPrimary);
    }

    // Texto guía debajo del marco
    final textPainter = TextPainter(
      text: TextSpan(
        text: hintText,
        style: TextStyle(
          color: VitrioleColors.ash.withOpacity(0.8),
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.5,
          shadows: const [Shadow(color: Colors.black, blurRadius: 6)],
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        cardY + cardH + 16,
      ),
    );
  }

  /// Quad dinámico: esquinas siguiendo el contorno detectado.
  /// Amarillo mientras gana estabilidad, verde cuando el encuadre es
  /// válido para capturar.
  void _paintDetectedQuad(Canvas canvas, Size size, CardQuad quad) {
    final color = quadStable
        ? const Color(0xFF7BD88F)
        : const Color(0xFFE8C547);
    final mapeo = _FrameToWidgetMapper(
      frameWidth: quad.sourceWidth.toDouble(),
      frameHeight: quad.sourceHeight.toDouble(),
      widgetSize: size,
    );
    final puntos = [for (final p in quad.points) mapeo.toWidget(p)];

    // Contorno sutil del quad completo para percepción de perspectiva.
    final path = Path()
      ..addPolygon(puntos, true)
      ..close();
    canvas.drawPath(
      path,
      Paint()
        ..color = color.withOpacity(0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = _borderWidth,
    );

    final (tl, tr, br, bl) = cornersTlBr(puntos);
    for (final esquina in [tl, tr, br, bl]) {
      _paintCornerMark(canvas, esquina, color);
    }
  }

  void _paintCornerMark(Canvas canvas, Offset center, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _cornerWidth
      ..strokeCap = StrokeCap.square;
    // Cruz corta centrada en la esquina: minimal, no tapa la carta.
    canvas.drawLine(
      center - const Offset(_cornerLen / 2, 0),
      center + const Offset(_cornerLen / 2, 0),
      paint,
    );
    canvas.drawLine(
      center - const Offset(0, _cornerLen / 2),
      center + const Offset(0, _cornerLen / 2),
      paint,
    );
  }

  void _paintCorners(Canvas canvas, Rect rect, Color color) {
    final cornerPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _cornerWidth
      ..strokeCap = StrokeCap.square; // sin redondear → look técnico

    // Top-left
    canvas.drawLine(Offset(rect.left, rect.top + _cornerLen), Offset(rect.left, rect.top), cornerPaint);
    canvas.drawLine(Offset(rect.left, rect.top), Offset(rect.left + _cornerLen, rect.top), cornerPaint);

    // Top-right
    canvas.drawLine(Offset(rect.right - _cornerLen, rect.top), Offset(rect.right, rect.top), cornerPaint);
    canvas.drawLine(Offset(rect.right, rect.top), Offset(rect.right, rect.top + _cornerLen), cornerPaint);

    // Bottom-left
    canvas.drawLine(Offset(rect.left, rect.bottom - _cornerLen), Offset(rect.left, rect.bottom), cornerPaint);
    canvas.drawLine(Offset(rect.left, rect.bottom), Offset(rect.left + _cornerLen, rect.bottom), cornerPaint);

    // Bottom-right
    canvas.drawLine(Offset(rect.right - _cornerLen, rect.bottom), Offset(rect.right, rect.bottom), cornerPaint);
    canvas.drawLine(Offset(rect.right, rect.bottom - _cornerLen), Offset(rect.right, rect.bottom), cornerPaint);
  }

  @override
  bool shouldRepaint(_ScanOverlayPainter old) =>
      hintText != old.hintText ||
      quadStable != old.quadStable ||
      quad?.points.join() != old.quad?.points.join();
}

/// Mapea coordenadas del frame (display) a coordenadas del widget.
///
/// El preview se renderiza con BoxFit.cover: escala = max de los ratios y
/// centrado — sin este mapeo el quad pintado quedaría desplazado respecto
/// de la carta que ve el usuario.
class _FrameToWidgetMapper {
  _FrameToWidgetMapper({
    required this.frameWidth,
    required this.frameHeight,
    required this.widgetSize,
  }) {
    // BoxFit.cover: la escala la impone el lado más exigente.
    _scale = (widgetSize.width / frameWidth) >= (widgetSize.height / frameHeight)
        ? widgetSize.width / frameWidth
        : widgetSize.height / frameHeight;
    _offset = Offset(
      (widgetSize.width - frameWidth * _scale) / 2,
      (widgetSize.height - frameHeight * _scale) / 2,
    );
  }

  final double frameWidth;

  final double frameHeight;

  final Size widgetSize;

  late final double _scale;

  late final Offset _offset;

  Offset toWidget(Offset framePoint) =>
      Offset(
        framePoint.dx * _scale + _offset.dx,
        framePoint.dy * _scale + _offset.dy,
      );
}

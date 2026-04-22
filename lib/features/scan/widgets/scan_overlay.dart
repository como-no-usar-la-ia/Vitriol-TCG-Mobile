import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';

class ScanOverlay extends StatelessWidget {
  const ScanOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ScanOverlayPainter(hintText: context.l10n.hintAlignCard),
      child: const SizedBox.expand(),
    );
  }
}

class _ScanOverlayPainter extends CustomPainter {
  final String hintText;

  const _ScanOverlayPainter({required this.hintText});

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

    // Esquinas angulares — estética mira industrial / crosshair
    final cornerPaint = Paint()
      ..color = VitrioleColors.vitriolPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = _cornerWidth
      ..strokeCap = StrokeCap.square; // sin redondear → look técnico

    // Top-left
    canvas.drawLine(Offset(cardX, cardY + _cornerLen), Offset(cardX, cardY), cornerPaint);
    canvas.drawLine(Offset(cardX, cardY), Offset(cardX + _cornerLen, cardY), cornerPaint);

    // Top-right
    canvas.drawLine(Offset(cardX + cardW - _cornerLen, cardY), Offset(cardX + cardW, cardY), cornerPaint);
    canvas.drawLine(Offset(cardX + cardW, cardY), Offset(cardX + cardW, cardY + _cornerLen), cornerPaint);

    // Bottom-left
    canvas.drawLine(Offset(cardX, cardY + cardH - _cornerLen), Offset(cardX, cardY + cardH), cornerPaint);
    canvas.drawLine(Offset(cardX, cardY + cardH), Offset(cardX + _cornerLen, cardY + cardH), cornerPaint);

    // Bottom-right
    canvas.drawLine(Offset(cardX + cardW - _cornerLen, cardY + cardH), Offset(cardX + cardW, cardY + cardH), cornerPaint);
    canvas.drawLine(Offset(cardX + cardW, cardY + cardH - _cornerLen), Offset(cardX + cardW, cardY + cardH), cornerPaint);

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

  @override
  bool shouldRepaint(_ScanOverlayPainter old) => hintText != old.hintText;
}

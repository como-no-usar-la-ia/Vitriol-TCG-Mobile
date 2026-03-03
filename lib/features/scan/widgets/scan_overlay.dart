import 'package:flutter/material.dart';

class ScanOverlay extends StatelessWidget {
  const ScanOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ScanOverlayPainter(
        primaryColor: Theme.of(context).colorScheme.primary,
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _ScanOverlayPainter extends CustomPainter {
  final Color primaryColor;

  const _ScanOverlayPainter({required this.primaryColor});

  @override
  void paint(Canvas canvas, Size size) {
    // Dimensiones del marco 5:7
    final cardW = size.width * 0.80;
    final cardH = cardW * 7 / 5;
    final cardX = (size.width - cardW) / 2;
    final cardY = (size.height - cardH) / 2;
    final cardRect = Rect.fromLTWH(cardX, cardY, cardW, cardH);

    // Fondo oscuro semitransparente con hueco en el centro
    final overlayPath = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRRect(RRect.fromRectAndRadius(cardRect, const Radius.circular(8)));

    final overlayPaint = Paint()
      ..color = Colors.black.withOpacity(0.40)
      ..style = PaintingStyle.fill;

    canvas.drawPath(overlayPath, overlayPaint);

    // Borde del marco
    final borderPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(cardRect, const Radius.circular(8)),
      borderPaint,
    );

    // Esquinas decorativas
    final cornerPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    const cornerLen = 24.0;

    // Top-left
    canvas.drawLine(
        Offset(cardX, cardY + cornerLen), Offset(cardX, cardY), cornerPaint);
    canvas.drawLine(
        Offset(cardX, cardY), Offset(cardX + cornerLen, cardY), cornerPaint);

    // Top-right
    canvas.drawLine(Offset(cardX + cardW - cornerLen, cardY),
        Offset(cardX + cardW, cardY), cornerPaint);
    canvas.drawLine(Offset(cardX + cardW, cardY),
        Offset(cardX + cardW, cardY + cornerLen), cornerPaint);

    // Bottom-left
    canvas.drawLine(Offset(cardX, cardY + cardH - cornerLen),
        Offset(cardX, cardY + cardH), cornerPaint);
    canvas.drawLine(Offset(cardX, cardY + cardH),
        Offset(cardX + cornerLen, cardY + cardH), cornerPaint);

    // Bottom-right
    canvas.drawLine(Offset(cardX + cardW - cornerLen, cardY + cardH),
        Offset(cardX + cardW, cardY + cardH), cornerPaint);
    canvas.drawLine(Offset(cardX + cardW, cardY + cardH - cornerLen),
        Offset(cardX + cardW, cardY + cardH), cornerPaint);

    // Texto guía debajo del marco
    final textPainter = TextPainter(
      text: TextSpan(
        text: 'Alineá la carta con el marco',
        style: TextStyle(
          color: Colors.white.withOpacity(0.85),
          fontSize: 14,
          fontWeight: FontWeight.w500,
          shadows: const [
            Shadow(color: Colors.black54, blurRadius: 4),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        cardY + cardH + 12,
      ),
    );
  }

  @override
  bool shouldRepaint(_ScanOverlayPainter old) =>
      old.primaryColor != primaryColor;
}

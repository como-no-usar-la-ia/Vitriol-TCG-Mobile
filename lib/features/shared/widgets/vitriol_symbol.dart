import 'package:flutter/material.dart';
import '../../../core/theme/vitriol_theme.dart';

/// Símbolo alquímico de Vitriol: diamante exterior + círculo interior + crosshair.
/// Usado en Login, Register y cualquier pantalla de branding.
class VitrioleSymbol extends StatelessWidget {
  final double size;

  const VitrioleSymbol({super.key, this.size = 72});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _SymbolPainter()),
    );
  }
}

class _SymbolPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2;

    final stroke = Paint()
      ..color = VitrioleColors.vitriolPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.square;

    final dim = Paint()
      ..color = VitrioleColors.vitriolDim
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.square;

    // Diamante exterior (cuadrado 45°)
    final diamond = Path()
      ..moveTo(cx, cy - r)
      ..lineTo(cx + r, cy)
      ..lineTo(cx, cy + r)
      ..lineTo(cx - r, cy)
      ..close();
    canvas.drawPath(diamond, stroke);

    // Círculo interior
    canvas.drawCircle(Offset(cx, cy), r * 0.22, stroke);

    // Líneas de extensión (crosshair alquímico) — apagadas
    final gap = r * 0.30;
    final ext = r * 0.62;
    canvas.drawLine(Offset(cx - ext, cy), Offset(cx - gap, cy), dim);
    canvas.drawLine(Offset(cx + gap, cy), Offset(cx + ext, cy), dim);
    canvas.drawLine(Offset(cx, cy - ext), Offset(cx, cy - gap), dim);
    canvas.drawLine(Offset(cx, cy + gap), Offset(cx, cy + ext), dim);
  }

  @override
  bool shouldRepaint(_SymbolPainter old) => false;
}

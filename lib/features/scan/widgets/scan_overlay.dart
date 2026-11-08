import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../utils/card_quad.dart';
import '../utils/overlay_sweep.dart';

/// Overlay del escáner: barrido de búsqueda + quad con lock.
///
/// Estados visuales:
/// - Sin quad (buscando): marco guía 5:7 fijo + un rect que barre desde el
///   centro hasta los límites del guía, siempre en proporción de carta.
///   Constante: la pantalla nunca queda sin referencia de encuadre.
/// - Quad crudo inválido (naranja, solo debug): qué ve el detector y por
///   qué no sirve (área chica, aspect incorrecto).
/// - Quad recortable inestable (amarillo): esquinas sobre el contorno real.
/// - Quad estable/válido (verde): FRENÓ — encuadre listo para capturar.
///
/// [debugInfo] (opcional, modo debug) pinta un panel de telemetría.
class ScanOverlay extends StatefulWidget {
  const ScanOverlay({
    super.key,
    this.quad,
    this.quadStable = false,
    this.debugInfo,
  });

  /// Quad en píxeles de la imagen display (preview ya rotado) o null.
  final CardQuad? quad;

  final bool quadStable;

  /// Líneas de telemetría para el panel debug (null lo oculta).
  final String? debugInfo;

  @override
  State<ScanOverlay> createState() => _ScanOverlayState();
}

class _ScanOverlayState extends State<ScanOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sweep = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void initState() {
    super.initState();
    if (widget.quad == null) _sweep.repeat();
  }

  @override
  void didUpdateWidget(covariant ScanOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    // El barrido solo anima buscando: con quad la detección ya frenó.
    final searching = widget.quad == null;
    if (searching && !_sweep.isAnimating) {
      _sweep.repeat();
    } else if (!searching && _sweep.isAnimating) {
      _sweep
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _sweep,
      builder: (context, _) => CustomPaint(
        painter: _ScanOverlayPainter(
          hintText: context.l10n.hintAlignCard,
          quad: widget.quad,
          quadStable: widget.quadStable,
          debugInfo: widget.debugInfo,
          sweepProgress: widget.quad == null ? _sweep.value : null,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _ScanOverlayPainter extends CustomPainter {
  _ScanOverlayPainter({
    required this.hintText,
    this.quad,
    required this.quadStable,
    this.debugInfo,
    this.sweepProgress,
  });

  final String hintText;

  final CardQuad? quad;

  final bool quadStable;

  final String? debugInfo;

  /// Progreso del barrido de búsqueda (null = hay quad: no se pinta).
  final double? sweepProgress;

  static const double _cornerLen = 28.0;
  static const double _cornerWidth = 4.0;
  static const double _borderWidth = 1.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (debugInfo != null) {
      _paintDebugPanel(canvas, size, debugInfo!);
    }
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
      _paintSearchSweep(canvas, cardRect, sweepProgress);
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

  /// Barrido de búsqueda: rect en proporción de carta que crece desde el
  /// centro hasta los límites del marco guía (easeOutCubic: desacelera al
  /// llegar). El alpha crece con el progreso para guiar la mirada.
  void _paintSearchSweep(Canvas canvas, Rect guide, double? progress) {
    if (progress == null) return;
    final rect = sweepRect(guide: guide, t: progress);
    _paintCorners(
      canvas,
      rect,
      VitrioleColors.vitriolPrimary.withOpacity(0.35 + 0.65 * progress),
    );
  }

  /// Quad dinámico: esquinas siguiendo el contorno detectado.
  /// Naranja si el contorno no sirve para recortar (debug), amarillo
  /// mientras gana estabilidad, verde cuando el encuadre es válido.
  void _paintDetectedQuad(Canvas canvas, Size size, CardQuad quad) {
    final Color color;
    if (!quad.isCropableForCard) {
      color = const Color(0xFFE8894A); // candidato crudo: no recortable
    } else if (quadStable) {
      color = const Color(0xFF7BD88F); // estable: listo para capturar
    } else {
      color = const Color(0xFFE8C547); // recortable, ganando estabilidad
    }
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
    canvas.drawLine(Offset(rect.right, rect.bottom), Offset(rect.right, rect.bottom - _cornerLen), cornerPaint);
  }

  /// Panel de telemetría del modo debug: monoespaciado, esquina superior
  /// derecha (debajo de los chips), fondo semitransparente.
  void _paintDebugPanel(Canvas canvas, Size size, String info) {
    final painter = TextPainter(
      text: TextSpan(
        text: info,
        style: const TextStyle(
          color: Color(0xFF7BD88F),
          fontSize: 10,
          fontFamily: 'monospace',
          height: 1.35,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    painter.layout(maxWidth: 260);
    const padding = 8.0;
    const top = 96.0;
    final panelRect = Rect.fromLTWH(
      size.width - painter.width - padding - 12,
      top,
      painter.width + padding * 2,
      painter.height + padding * 2,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(panelRect, const Radius.circular(6)),
      Paint()..color = Colors.black.withOpacity(0.65),
    );
    painter.paint(
      canvas,
      Offset(panelRect.left + padding, panelRect.top + padding),
    );
  }

  @override
  bool shouldRepaint(_ScanOverlayPainter old) =>
      hintText != old.hintText ||
      quadStable != old.quadStable ||
      debugInfo != old.debugInfo ||
      sweepProgress != old.sweepProgress ||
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

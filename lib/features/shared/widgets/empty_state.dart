import 'package:flutter/material.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';

/// Estado vacío con personalidad alquímica.
/// Cada contexto tiene su mensaje y símbolo propios.
class EmptyState extends StatelessWidget {
  final EmptyStateVariant variant;
  final String? customMessage;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyState({
    super.key,
    required this.variant,
    this.customMessage,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final config = variant._config(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: VitrioleSpacing.xl,
          vertical: VitrioleSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Símbolo alquímico
            SizedBox(
              width: 64,
              height: 64,
              child: CustomPaint(
                painter: _AlchemicalEmptyPainter(config.symbolType),
              ),
            ),
            const SizedBox(height: VitrioleSpacing.lg),

            // Título
            Text(
              config.title,
              style: TextStyle(
                fontFamily: VitrioleFont.display,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: VitrioleColors.textPrimary,
                letterSpacing: 0.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: VitrioleSpacing.sm),

            // Subtítulo
            Text(
              customMessage ?? config.subtitle,
              style: const TextStyle(
                fontSize: 13,
                color: VitrioleColors.ash,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),

            // Acción opcional
            if (onAction != null && actionLabel != null) ...[
              const SizedBox(height: VitrioleSpacing.lg),
              OutlinedButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Variantes predefinidas
// ──────────────────────────────────────────────────────────────────────────────

enum EmptyStateVariant {
  collection,
  search,
  searchPrompt,
  decks,
  locations,
  scanResult,
  generic;

  _EmptyConfig _config(BuildContext context) => switch (this) {
        EmptyStateVariant.collection => _EmptyConfig(
            title: context.l10n.collectionEmptyTitle,
            subtitle: context.l10n.collectionEmptySubtitle,
            symbolType: _SymbolType.vessel,
          ),
        EmptyStateVariant.search => _EmptyConfig(
            title: context.l10n.searchEmptyTitle,
            subtitle: context.l10n.searchEmptySubtitle,
            symbolType: _SymbolType.eye,
          ),
        EmptyStateVariant.searchPrompt => _EmptyConfig(
            title: context.l10n.searchPromptTitle,
            subtitle: context.l10n.searchPromptSubtitle,
            symbolType: _SymbolType.eye,
          ),
        EmptyStateVariant.decks => _EmptyConfig(
            title: context.l10n.deckEmptyTitle,
            subtitle: context.l10n.deckEmptySubtitle,
            symbolType: _SymbolType.triangle,
          ),
        EmptyStateVariant.locations => _EmptyConfig(
            title: context.l10n.locationEmptyTitle,
            subtitle: context.l10n.locationEmptySubtitle,
            symbolType: _SymbolType.cube,
          ),
        EmptyStateVariant.scanResult => _EmptyConfig(
            title: context.l10n.scanEmptyTitle,
            subtitle: context.l10n.scanEmptySubtitle,
            symbolType: _SymbolType.eye,
          ),
        EmptyStateVariant.generic => _EmptyConfig(
            title: context.l10n.msgGenericEmptyTitle,
            subtitle: context.l10n.msgGenericEmptySubtitle,
            symbolType: _SymbolType.vessel,
          ),
      };
}

class _EmptyConfig {
  final String title;
  final String subtitle;
  final _SymbolType symbolType;

  _EmptyConfig({
    required this.title,
    required this.subtitle,
    required this.symbolType,
  });
}

enum _SymbolType { vessel, eye, triangle, cube }

// ──────────────────────────────────────────────────────────────────────────────
// Painter — símbolo alquímico minimalista
// ──────────────────────────────────────────────────────────────────────────────

class _AlchemicalEmptyPainter extends CustomPainter {
  final _SymbolType type;
  const _AlchemicalEmptyPainter(this.type);

  static final _stroke = Paint()
    ..color = VitrioleColors.borderBright
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5
    ..strokeCap = StrokeCap.square;

  static final _accent = Paint()
    ..color = VitrioleColors.vitriolDim
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5
    ..strokeCap = StrokeCap.square;

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case _SymbolType.vessel:
        _drawVessel(canvas, size);
      case _SymbolType.eye:
        _drawEye(canvas, size);
      case _SymbolType.triangle:
        _drawTriangle(canvas, size);
      case _SymbolType.cube:
        _drawCube(canvas, size);
    }
  }

  // Matraz / alambique vacío
  void _drawVessel(Canvas canvas, Size s) {
    final cx = s.width / 2;
    // Cuello
    canvas.drawLine(Offset(cx - 8, 8), Offset(cx - 8, 22), _stroke);
    canvas.drawLine(Offset(cx + 8, 8), Offset(cx + 8, 22), _stroke);
    // Tapa superior
    canvas.drawLine(Offset(cx - 8, 8), Offset(cx + 8, 8), _stroke);
    // Cuerpo esférico (aproximado con rect + arco)
    final bodyRect = Rect.fromCenter(
      center: Offset(cx, 42),
      width: 32,
      height: 36,
    );
    canvas.drawArc(bodyRect, 0, 3.14159 * 2, false, _stroke);
    // Cruz interior (vacío)
    canvas.drawLine(Offset(cx - 8, 42), Offset(cx + 8, 42), _accent);
    canvas.drawLine(Offset(cx, 34), Offset(cx, 50), _accent);
  }

  // Ojo alquímico
  void _drawEye(Canvas canvas, Size s) {
    final cx = s.width / 2;
    final cy = s.height / 2;
    // Párpados (paths curvados)
    final topLid = Path()
      ..moveTo(cx - 24, cy)
      ..quadraticBezierTo(cx, cy - 20, cx + 24, cy);
    final botLid = Path()
      ..moveTo(cx - 24, cy)
      ..quadraticBezierTo(cx, cy + 20, cx + 24, cy);
    canvas.drawPath(topLid, _stroke);
    canvas.drawPath(botLid, _stroke);
    // Pupila
    canvas.drawCircle(Offset(cx, cy), 7, _stroke);
    // Punto central (iris)
    canvas.drawCircle(Offset(cx, cy), 2, _accent);
  }

  // Triángulo (fuego / crisol)
  void _drawTriangle(Canvas canvas, Size s) {
    final cx = s.width / 2;
    final path = Path()
      ..moveTo(cx, 8)
      ..lineTo(s.width - 6, s.height - 8)
      ..lineTo(6, s.height - 8)
      ..close();
    canvas.drawPath(path, _stroke);
    // Línea interior horizontal (símbolo de fuego con barra)
    final barY = s.height - 8 - 16.0;
    final barX1 = cx - 12.0;
    final barX2 = cx + 12.0;
    canvas.drawLine(Offset(barX1, barY), Offset(barX2, barY), _accent);
  }

  // Cubo (contenedor)
  void _drawCube(Canvas canvas, Size s) {
    final cx = s.width / 2;
    final cy = s.height / 2;
    const half = 18.0;
    const depth = 10.0;

    // Cara frontal
    final front = Rect.fromCenter(
      center: Offset(cx - depth / 2, cy + depth / 2),
      width: half * 2,
      height: half * 2,
    );
    canvas.drawRect(front, _stroke);

    // Líneas de profundidad
    final corners = [
      Offset(cx - half - depth / 2, cy - half + depth / 2), // top-left front
      Offset(cx + half - depth / 2, cy - half + depth / 2), // top-right front
      Offset(cx + half - depth / 2, cy + half + depth / 2), // bot-right front
    ];
    final backOffsets = corners.map((c) => c + const Offset(depth, -depth));
    for (int i = 0; i < corners.length; i++) {
      canvas.drawLine(corners[i], backOffsets.elementAt(i), _accent);
    }
    // Cara superior (parcial)
    canvas.drawLine(
      Offset(cx - half + depth / 2, cy - half - depth / 2),
      Offset(cx + half + depth / 2, cy - half - depth / 2),
      _accent,
    );
  }

  @override
  bool shouldRepaint(_AlchemicalEmptyPainter old) => old.type != type;
}

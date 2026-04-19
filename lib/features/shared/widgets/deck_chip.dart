import 'package:flutter/material.dart';
import '../../../core/theme/vitriol_theme.dart';

/// Variante visual del chip de mazo/contenedor.
enum DeckChipVariant {
  /// Color vitriol — seleccionado / activo
  active,
  /// Gris ceniza — inactivo / disponible
  inactive,
  /// Verde batch — en modo escaneo por lote
  batch,
}

/// Chip pequeño que representa un mazo o contenedor.
/// Usado en listas, selección de destino y configuración de lote.
class DeckChip extends StatelessWidget {
  final String label;
  final DeckChipVariant variant;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;
  final IconData? icon;

  const DeckChip({
    super.key,
    required this.label,
    this.variant = DeckChipVariant.inactive,
    this.onTap,
    this.onRemove,
    this.icon,
  });

  Color get _bgColor => switch (variant) {
        DeckChipVariant.active =>
          VitrioleColors.vitriolPrimary.withOpacity(0.14),
        DeckChipVariant.batch =>
          VitrioleColors.vitriolDim.withOpacity(0.20),
        DeckChipVariant.inactive => VitrioleColors.surfaceOverlay,
      };

  Color get _borderColor => switch (variant) {
        DeckChipVariant.active => VitrioleColors.vitriolPrimary.withOpacity(0.60),
        DeckChipVariant.batch => VitrioleColors.vitriolDim.withOpacity(0.60),
        DeckChipVariant.inactive => VitrioleColors.borderDim,
      };

  Color get _textColor => switch (variant) {
        DeckChipVariant.active => VitrioleColors.vitriolPrimary,
        DeckChipVariant.batch => VitrioleColors.vitriolGlow,
        DeckChipVariant.inactive => VitrioleColors.ash,
      };

  @override
  Widget build(BuildContext context) {
    final textColor = _textColor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: BorderRadius.circular(VitrioleRadius.chip),
          border: Border.all(color: _borderColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 12, color: textColor),
              const SizedBox(width: 5),
            ],
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: VitrioleFont.body,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                  letterSpacing: 0.2,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (onRemove != null) ...[
              const SizedBox(width: 4),
              GestureDetector(
                onTap: onRemove,
                child: Icon(Icons.close, size: 12, color: textColor),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

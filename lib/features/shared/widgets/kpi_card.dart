import 'package:flutter/material.dart';
import '../../../core/theme/vitriol_theme.dart';

/// Tarjeta de KPI para el dashboard.
/// Muestra un número grande, una etiqueta y un ícono opcional.
class KpiCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData? icon;
  final Color? accentColor;
  final bool isLoading;

  const KpiCard({
    super.key,
    required this.value,
    required this.label,
    this.icon,
    this.accentColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final accent = accentColor ?? VitrioleColors.vitriolPrimary;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: VitrioleSpacing.md,
        vertical: VitrioleSpacing.md,
      ),
      decoration: BoxDecoration(
        color: VitrioleColors.surfaceBase,
        borderRadius: BorderRadius.circular(VitrioleRadius.card),
        border: Border.all(color: VitrioleColors.borderDim),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Ícono + acento superior
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (icon != null)
                Icon(icon, size: 16, color: accent),
              const Spacer(),
              // Línea de acento en esquina superior-derecha
              Container(
                width: 24,
                height: 2,
                color: accent.withOpacity(0.6),
              ),
            ],
          ),
          const SizedBox(height: VitrioleSpacing.sm),
          // Número grande
          if (isLoading)
            Container(
              height: 28,
              width: 60,
              decoration: BoxDecoration(
                color: VitrioleColors.surfaceOverlay,
                borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
              ),
            )
          else
            Text(
              value,
              style: TextStyle(
                fontFamily: VitrioleFont.display,
                fontSize: 26,
                fontWeight: FontWeight.w600,
                color: VitrioleColors.textPrimary,
                letterSpacing: -0.5,
              ),
            ),
          const SizedBox(height: 4),
          // Etiqueta
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: VitrioleColors.ash,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}

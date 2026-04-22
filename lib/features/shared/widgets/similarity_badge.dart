import 'package:flutter/material.dart';
import '../../../core/theme/vitriol_theme.dart';

/// Badge de similitud porcentual con color semáforo usando tokens Vitriol.
/// Compartido entre card_image_viewer, search_screen y deck_detail.
class SimilarityBadge extends StatelessWidget {
  final double similarity;

  const SimilarityBadge({super.key, required this.similarity});

  @override
  Widget build(BuildContext context) {
    final Color color;
    if (similarity >= 0.8) {
      color = VitrioleColors.vitriolPrimary;
    } else if (similarity >= 0.6) {
      color = VitrioleColors.rustSoft;
    } else {
      color = VitrioleColors.ash;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        border: Border.all(color: color, width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '${(similarity * 100).round()}%',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

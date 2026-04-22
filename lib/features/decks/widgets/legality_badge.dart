import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';

class LegalityBadge extends StatelessWidget {
  final String status;

  const LegalityBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final result = switch (status) {
      'banned' => (VitrioleColors.rustWarning, context.l10n.labelBanned),
      'restricted' => (VitrioleColors.rustSoft, context.l10n.labelRestricted),
      _ => null,
    };

    if (result == null) return const SizedBox.shrink();
    final (color, label) = result;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

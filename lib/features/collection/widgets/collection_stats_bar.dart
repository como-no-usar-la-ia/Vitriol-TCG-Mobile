import 'package:flutter/material.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../../../models/library.dart';

class CollectionStatsBar extends StatelessWidget {
  final LibraryStats? stats;

  const CollectionStatsBar({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: _StatCard(
              icon: Icons.library_books_outlined,
              value: stats?.totalItems.toString() ?? '—',
              label: context.l10n.collectionStatItems,
              color: VitrioleColors.vitriolPrimary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _StatCard(
              icon: Icons.style_outlined,
              value: stats?.totalCards.toString() ?? '—',
              label: context.l10n.collectionStatCards,
              color: VitrioleColors.vitriolPrimary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _StatCard(
              icon: Icons.auto_awesome,
              value: stats?.foilItems.toString() ?? '—',
              label: context.l10n.collectionStatFoil,
              color: VitrioleColors.brass,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: const BoxDecoration(
        color: VitrioleColors.surfaceElevated,
        borderRadius: BorderRadius.all(Radius.circular(VitrioleRadius.card)),
        border: Border.fromBorderSide(BorderSide(color: VitrioleColors.borderDim)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 24, color: color),
          const SizedBox(height: 6),
          Text(
            value,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: VitrioleColors.ash,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

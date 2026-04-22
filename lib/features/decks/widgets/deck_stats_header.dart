import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../../../models/deck.dart';
import '../../../models/deck_analysis.dart';
import '../../../providers/deck_provider.dart';

class DeckStatsHeader extends ConsumerStatefulWidget {
  final String deckId;
  final Deck deck;
  /// Análisis precargado desde DeckDetailScreen (opcional, muestra datos extra).
  final DeckAnalysis? analysis;

  const DeckStatsHeader({
    super.key,
    required this.deckId,
    required this.deck,
    this.analysis,
  });

  @override
  ConsumerState<DeckStatsHeader> createState() => _DeckStatsHeaderState();
}

class _DeckStatsHeaderState extends ConsumerState<DeckStatsHeader> {
  DeckStats? _stats;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    try {
      final stats =
          await ref.read(deckNotifierProvider.notifier).getDeckStats(widget.deckId);
      if (mounted) setState(() => _stats = stats);
    } catch (e) {
      debugPrint('[DeckStats] Error cargando stats: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final deck = widget.deck;
    final analysis = widget.analysis;

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Row(
        children: [
          // Stat: total cartas
          _StatPill(
            value: '${_stats?.cardCount ?? deck.cardCount}',
            label: context.l10n.labelCards,
          ),
          const SizedBox(width: 8),
          // Stat: ítems únicos (si disponible)
          if (_stats != null) ...[
            _StatPill(
              value: '${_stats!.itemCount}',
              label: context.l10n.labelUnique,
            ),
            const SizedBox(width: 8),
          ],
          // Stat: criaturas (si hay análisis)
          if (analysis != null) ...[
            _StatPill(
              value: '${analysis.creatureCount}',
              label: context.l10n.labelCreaturesAbbr,
              accent: VitrioleColors.vitriolDim,
            ),
            const SizedBox(width: 6),
            _StatPill(
              value: '${analysis.landCount}',
              label: context.l10n.labelLands,
              accent: VitrioleColors.brass,
            ),
            const SizedBox(width: 6),
          ],
          const Spacer(),
          // Badge archivado
          if (deck.isArchived)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: VitrioleColors.surfaceOverlay,
                borderRadius: BorderRadius.circular(VitrioleRadius.chip),
                border: Border.all(color: VitrioleColors.borderBright),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.archive_outlined,
                    size: 12,
                    color: VitrioleColors.ash,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    context.l10n.labelArchivedUppercase,
                    style: TextStyle(
                      fontSize: 10,
                      color: VitrioleColors.ash,
                      letterSpacing: 0.5,
                      fontFamily: VitrioleFont.mono,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String value;
  final String label;
  final Color? accent;

  const _StatPill({required this.value, required this.label, this.accent});

  @override
  Widget build(BuildContext context) {
    final color = accent ?? VitrioleColors.vitriolPrimary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          value,
          style: TextStyle(
            fontFamily: VitrioleFont.mono,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(width: 3),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: VitrioleColors.textSecondary,
          ),
        ),
      ],
    );
  }
}


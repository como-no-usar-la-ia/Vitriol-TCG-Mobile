import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/deck.dart';
import '../../../providers/deck_provider.dart';

class DeckStatsHeader extends ConsumerStatefulWidget {
  final String deckId;
  final Deck deck;

  const DeckStatsHeader({super.key, required this.deckId, required this.deck});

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

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (deck.isArchived)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.archive_outlined,
                          size: 14,
                          color:
                              Theme.of(context).colorScheme.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Text(
                        'Archivado',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
              Row(
                children: [
                  StatChip(
                    label: 'Cartas',
                    value: '${_stats?.cardCount ?? deck.cardCount}',
                  ),
                  const SizedBox(width: 8),
                  if (_stats != null)
                    StatChip(
                      label: 'Ítems',
                      value: '${_stats!.itemCount}',
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StatChip extends StatelessWidget {
  final String label;
  final String value;

  const StatChip({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
          ),
        ],
      ),
    );
  }
}

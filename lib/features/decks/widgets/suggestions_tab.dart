import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../../../models/deck_suggestions.dart';
import '../../shared/widgets/card_image_viewer.dart';

class SuggestionsTab extends StatelessWidget {
  final DeckSuggestions? suggestions;
  final bool isLoading;

  const SuggestionsTab({
    super.key,
    required this.suggestions,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (suggestions == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.lightbulb_outline,
              size: 64,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              context.l10n.msgSuggestionsLoading,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      );
    }

    if (suggestions!.suggestions.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle_outline,
              size: 64,
              color: VitrioleColors.vitriolPrimary,
            ),
            const SizedBox(height: 16),
            Text(
              context.l10n.msgNoSuggestions,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.msgDeckWellBalanced,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                context.l10n.labelSuggestedCards,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const Spacer(),
              Text(
                context.l10n.labelCardCount(suggestions!.currentCardCount),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
            itemCount: suggestions!.suggestions.length,
            itemBuilder: (context, index) {
              final suggestion = suggestions!.suggestions[index];
              return SuggestionCard(suggestion: suggestion);
            },
          ),
        ),
      ],
    );
  }
}

class SuggestionCard extends StatelessWidget {
  final SuggestedCard suggestion;

  const SuggestionCard({super.key, required this.suggestion});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => CardImageViewer.show(
          context,
          imageUri: suggestion.imageUri,
          cardName: suggestion.cardName,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              if (suggestion.imageUri != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: CachedNetworkImage(
                    imageUrl: suggestion.imageUri!,
                    width: 48,
                    height: 68,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      width: 48,
                      height: 68,
                      color:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                    ),
                    errorWidget: (_, __, ___) => Container(
                      width: 48,
                      height: 68,
                      color:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.style_outlined, size: 24),
                    ),
                  ),
                )
              else
                Container(
                  width: 48,
                  height: 68,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(Icons.style_outlined, size: 24),
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            suggestion.cardName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .primary
                                .withAlpha(30),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '${(suggestion.relevanceScore * 100).round()}%',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (suggestion.typeLine != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        suggestion.typeLine!,
                        style:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (suggestion.manaCost != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        suggestion.manaCost!,
                        style:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                      ),
                    ],
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (suggestion.availableCount > 0)
                          AvailabilityChip(
                            icon: Icons.check_circle,
                            label: context.l10n.labelAvailableCount(suggestion.availableCount),
                            color: VitrioleColors.vitriolPrimary,
                          )
                        else if (suggestion.otherDecks.isNotEmpty)
                          AvailabilityChip(
                            icon: Icons.content_copy,
                            label: context.l10n.labelInOtherDeck(suggestion.otherDecks.first.deckName, suggestion.otherDecks.first.quantity),
                            color: VitrioleColors.brass,
                          )
                        else if (!suggestion.inCollection)
                          AvailabilityChip(
                            icon: Icons.add_shopping_cart,
                            label: context.l10n.msgCardNotOwned,
                            color: VitrioleColors.ash,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      suggestion.reason,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontStyle: FontStyle.italic,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.zoom_in_rounded,
                color:
                    Theme.of(context).colorScheme.onSurfaceVariant.withAlpha(128),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AvailabilityChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const AvailabilityChip({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withAlpha(100)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../models/deck_card.dart';
import '../../shared/widgets/card_image_viewer.dart';

class CommanderSection extends StatelessWidget {
  final DeckCard? commanderCard;
  final String? commanderId;
  final VoidCallback onSelect;

  const CommanderSection({
    super.key,
    required this.commanderCard,
    required this.commanderId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final hasCommander = commanderId != null && commanderCard != null;

    return Card(
      margin: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: InkWell(
        onTap: onSelect,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: commanderCard?.imageUri != null
                    ? GestureDetector(
                        onLongPress: () => CardImageViewer.show(
                          context,
                          imageUri: commanderCard!.imageUri!,
                          cardName: commanderCard!.cardName,
                        ),
                        child: CachedNetworkImage(
                          imageUrl: commanderCard!.imageUri!,
                          width: 60,
                          height: 84,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(
                            width: 60,
                            height: 84,
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          ),
                          errorWidget: (_, __, ___) => Container(
                            width: 60,
                            height: 84,
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                            child: const Icon(Icons.person_outline),
                          ),
                        ),
                      )
                    : Container(
                        width: 60,
                        height: 84,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.person_add_outlined,
                          size: 32,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.deckCommander,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasCommander
                          ? commanderCard!.cardName
                          : context.l10n.hintTapToSelect,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    if (!hasCommander)
                      Text(
                        context.l10n.errorCommanderRequired,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.error,
                            ),
                      ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../models/deck.dart';
import '../../../providers/deck_provider.dart';
import '../../shared/widgets/error_snackbar.dart';
import 'deck_form_sheet.dart';

class DeckCard extends ConsumerWidget {
  final Deck deck;

  const DeckCard({super.key, required this.deck});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.tertiaryContainer,
          child: Icon(Icons.layers_outlined,
              color: Theme.of(context).colorScheme.onTertiaryContainer,
              size: 20),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                deck.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (deck.isArchived) ...[
              const SizedBox(width: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  context.l10n.labelArchived,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color:
                            Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ),
            ],
          ],
        ),
        subtitle: Text(context.l10n.labelCardCount(deck.cardCount)),
        trailing: PopupMenuButton<String>(
          onSelected: (value) => _handleAction(context, ref, value),
          itemBuilder: (_) => [
            PopupMenuItem(
              value: 'edit',
              child: Row(children: [
                const Icon(Icons.edit_outlined, size: 18),
                const SizedBox(width: 8),
                Text(context.l10n.actionEdit),
              ]),
            ),
            PopupMenuItem(
              value: 'archive',
              child: Row(children: [
                Icon(
                    deck.isArchived
                        ? Icons.unarchive_outlined
                        : Icons.archive_outlined,
                    size: 18),
                const SizedBox(width: 8),
                Text(deck.isArchived ? context.l10n.actionUnarchive : context.l10n.actionArchive),
              ]),
            ),
            PopupMenuItem(
              value: 'delete',
              child: Row(children: [
                Icon(Icons.delete_outline,
                    size: 18,
                    color: Theme.of(context).colorScheme.error),
                const SizedBox(width: 8),
                Text(context.l10n.actionDelete,
                    style:
                        TextStyle(color: Theme.of(context).colorScheme.error)),
              ]),
            ),
          ],
        ),
        onTap: () => context.push('/decks/${deck.id}'),
      ),
    );
  }

  Future<void> _handleAction(
      BuildContext context, WidgetRef ref, String action) async {
    final notifier = ref.read(deckNotifierProvider.notifier);
    if (action == 'edit') {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (_) => DeckFormSheet.edit(deck: deck),
      );
    } else if (action == 'archive') {
      try {
        await notifier.update(
            deck.id, UpdateDeckRequest(isArchived: !deck.isArchived));
      } catch (e) {
        if (context.mounted) showErrorSnackBar(context, e);
      }
    } else if (action == 'delete') {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(context.l10n.msgDeleteDeckTitle),
          content: Text(
              context.l10n.msgDeleteDeckConfirm(deck.name)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(context.l10n.actionCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(ctx).colorScheme.error),
              child: Text(context.l10n.actionDelete),
            ),
          ],
        ),
      );
      if (confirmed == true && context.mounted) {
        try {
          await notifier.delete(deck.id);
        } catch (e) {
          if (context.mounted) showErrorSnackBar(context, e);
        }
      }
    }
  }
}

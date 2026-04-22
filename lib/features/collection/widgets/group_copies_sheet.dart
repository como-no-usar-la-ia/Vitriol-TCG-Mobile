import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../models/library.dart';
import '../../../providers/library_provider.dart';
import '../../shared/widgets/error_snackbar.dart';
import 'condition_badge.dart';

/// Bottom sheet que muestra todas las copias de una misma carta (mismo catalogCardId)
/// agrupadas con sus diferencias de idioma, condición, foil, ubicación.
class GroupCopiesSheet extends ConsumerWidget {
  final List<LibraryItem> items;

  const GroupCopiesSheet({super.key, required this.items});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final first = items.first;
    final totalQty = items.fold(0, (s, i) => s + i.quantity);

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: scheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    first.cardName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    context.l10n.msgGroupCopiesCount(totalQty, items.length),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.separated(
                controller: scrollController,
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  final item = items[i];
                  return _CopyTile(
                    item: item,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push('/collection/${item.id}');
                    },
                    onDelete: () async {
                      try {
                        await ref
                            .read(libraryNotifierProvider.notifier)
                            .deleteItem(item.id);
                        if (context.mounted) {
                          Navigator.of(context).pop();
                          showSuccessSnackBar(context, context.l10n.msgCardDeleted);
                        }
                      } catch (e) {
                        if (context.mounted) showErrorSnackBar(context, e);
                      }
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CopyTile extends StatelessWidget {
  final LibraryItem item;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _CopyTile({
    required this.item,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final lang = item.language?.toUpperCase() ?? 'EN';

    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 36,
        alignment: Alignment.center,
        child: Text(
          lang,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
      title: Row(
        children: [
          Text('x${item.quantity}'),
          if (item.condition != null) ...[
            const SizedBox(width: 8),
            ConditionBadge(condition: item.condition!),
          ],
          if (item.isFoil) ...[
            const SizedBox(width: 6),
            const Icon(Icons.auto_awesome, size: 14, color: Colors.amber),
          ],
        ],
      ),
      subtitle: item.deckName != null || item.locationName != null
          ? Row(
              children: [
                Icon(
                  item.deckName != null
                      ? Icons.layers_outlined
                      : Icons.folder_outlined,
                  size: 12,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    item.deckName ?? item.locationName!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            )
          : null,
      trailing: IconButton(
        icon: Icon(Icons.delete_outline, color: scheme.error, size: 20),
        onPressed: onDelete,
      ),
    );
  }
}

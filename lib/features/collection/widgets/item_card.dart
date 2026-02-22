import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../models/library.dart';

class ItemCard extends StatelessWidget {
  final LibraryItem item;
  final VoidCallback? onDelete;

  const ItemCard({super.key, required this.item, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        color: Theme.of(context).colorScheme.error,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (_) => _confirmDelete(context),
      onDismissed: (_) => onDelete?.call(),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CardImage(imageUri: item.imageUri),
            Expanded(child: _CardInfo(item: item)),
          ],
        ),
      ),
    );
  }

  Future<bool?> _confirmDelete(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar carta'),
        content: Text('¿Eliminar "${item.cardName}" de tu colección?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}

class _CardImage extends StatelessWidget {
  final String? imageUri;

  const _CardImage({required this.imageUri});

  @override
  Widget build(BuildContext context) {
    if (imageUri == null || imageUri!.isEmpty) {
      return Container(
        width: 60,
        height: 84,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(
          Icons.style_outlined,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      );
    }

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(12),
        bottomLeft: Radius.circular(12),
      ),
      child: CachedNetworkImage(
        imageUrl: imageUri!,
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
          child: const Icon(Icons.broken_image_outlined),
        ),
      ),
    );
  }
}

class _CardInfo extends StatelessWidget {
  final LibraryItem item;

  const _CardInfo({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.cardName,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(fontWeight: FontWeight.w600),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              _Chip(label: 'x${item.quantity}'),
              if (item.condition != null) ...[
                const SizedBox(width: 4),
                _ConditionChip(condition: item.condition!),
              ],
              if (item.isFoil) ...[
                const SizedBox(width: 4),
                const _Chip(label: '✨ Foil'),
              ],
            ],
          ),
          if (item.locationName != null) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.folder_outlined,
                  size: 14,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Text(
                  item.locationName!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ],
          if (item.deckName != null) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.layers_outlined,
                  size: 14,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Text(
                  item.deckName!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;

  const _Chip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

class _ConditionChip extends StatelessWidget {
  final String condition;

  const _ConditionChip({required this.condition});

  static const _colors = {
    'mint': Colors.green,
    'near_mint': Colors.lightGreen,
    'lightly_played': Colors.lime,
    'moderately_played': Colors.orange,
    'heavily_played': Colors.deepOrange,
    'damaged': Colors.red,
  };

  static const _labels = {
    'mint': 'M',
    'near_mint': 'NM',
    'lightly_played': 'LP',
    'moderately_played': 'MP',
    'heavily_played': 'HP',
    'damaged': 'D',
  };

  @override
  Widget build(BuildContext context) {
    final color = _colors[condition] ?? Colors.grey;
    final label = _labels[condition] ?? condition.toUpperCase();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

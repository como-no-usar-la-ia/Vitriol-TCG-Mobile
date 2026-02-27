import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../models/library.dart';
import 'condition_badge.dart';

class ItemCard extends StatelessWidget {
  final LibraryItem item;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  const ItemCard({
    super.key,
    required this.item,
    this.onDelete,
    this.onTap,
  });

  /// Fixed height for the card (image + info section)
  static const double cardHeight = 230.0;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.error,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (_) => _confirmDelete(context),
      onDismissed: (_) => onDelete?.call(),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
            width: 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: cardHeight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Image section - fixed height (like h-44 in Svelte)
                SizedBox(
                  height: 150,
                  child: _CardImage(
                    imageUri: item.imageUri,
                    isFoil: item.isFoil,
                  ),
                ),
                // Info section - translucent with backdrop blur
                Expanded(
                  child: _CardInfo(item: item),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<bool?> _confirmDelete(BuildContext context) {
    HapticFeedback.heavyImpact();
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
  final bool isFoil;

  const _CardImage({
    required this.imageUri,
    required this.isFoil,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Image
        imageUri != null && imageUri!.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: imageUri!,
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.5), // Show top part (artwork)
                placeholder: (_, __) => Container(
                  color: scheme.surfaceContainerHighest,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (_, __, ___) => Container(
                  color: scheme.surfaceContainerHighest,
                  child: Icon(
                    Icons.broken_image_outlined,
                    size: 40,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              )
            : Container(
                color: scheme.surfaceContainerHighest,
                child: Icon(
                  Icons.style_outlined,
                  size: 48,
                  color: scheme.onSurfaceVariant,
                ),
              ),
        // Gradient fade at bottom (like bg-gradient-to-t from-surface-800)
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 32,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  scheme.surface.withOpacity(0.9),
                ],
              ),
            ),
          ),
        ),
        // Foil badge (like bg-yellow-500/20)
        if (isFoil)
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_awesome, size: 14, color: Colors.amber),
                  SizedBox(width: 4),
                  Text(
                    'Foil',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _CardInfo extends StatelessWidget {
  final LibraryItem item;

  const _CardInfo({required this.item});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // backdrop-blur effect
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Container(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
          decoration: BoxDecoration(
            color: scheme.surface.withOpacity(0.85),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Card name
              Text(
                item.cardName,
                style: textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              // Info row: quantity + condition
              Row(
                children: [
                  Text(
                    'x${item.quantity}',
                    style: textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 11,
                    ),
                  ),
                  if (item.condition != null) ...[
                    const SizedBox(width: 6),
                    ConditionBadge(condition: item.condition!),
                  ],
                  if (item.isFoil) ...[
                    const SizedBox(width: 4),
                    const Icon(Icons.auto_awesome, size: 10, color: Colors.amber),
                  ],
                ],
              ),

              // Location / deck row
              if (item.deckName != null || item.locationName != null)
                Row(
                  children: [
                    Icon(
                      item.deckName != null
                          ? Icons.layers_outlined
                          : Icons.folder_outlined,
                      size: 11,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        item.deckName ?? item.locationName!,
                        style: textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontSize: 10,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(String isoDate) {
    try {
      final date = DateTime.parse(isoDate);
      return '${date.day}/${date.month}/${date.year}';
    } catch (_) {
      return isoDate;
    }
  }
}

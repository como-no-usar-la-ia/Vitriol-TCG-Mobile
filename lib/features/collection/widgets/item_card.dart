import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../models/library.dart';
import 'condition_badge.dart';

class ItemCard extends StatelessWidget {
  final List<LibraryItem> items;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  const ItemCard({
    super.key,
    required this.items,
    this.onDelete,
    this.onTap,
  });

  static const double cardHeight = 230.0;

  LibraryItem get _first => items.first;
  bool get _hasFoil => items.any((i) => i.isFoil);

  @override
  Widget build(BuildContext context) {
    final card = Card(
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
              SizedBox(
                height: 150,
                child: _CardImage(
                  imageUri: _first.imageUri,
                  isFoil: _hasFoil,
                  copiesCount: items.length,
                ),
              ),
              Expanded(
                child: _CardInfo(items: items),
              ),
            ],
          ),
        ),
      ),
    );

    // Solo habilitar swipe-to-delete para ítems únicos (sin variantes)
    if (items.length == 1 && onDelete != null) {
      return Dismissible(
        key: ValueKey(_first.id),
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
        child: card,
      );
    }

    return card;
  }

  Future<bool?> _confirmDelete(BuildContext context) {
    HapticFeedback.heavyImpact();
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar carta'),
        content: Text('¿Eliminar "${_first.cardName}" de tu colección?'),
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
  final int copiesCount;

  const _CardImage({
    required this.imageUri,
    required this.isFoil,
    required this.copiesCount,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Stack(
      fit: StackFit.expand,
      children: [
        imageUri != null && imageUri!.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: imageUri!,
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.5),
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
        // Gradient fade al fondo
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
        // Badge de variantes (si hay más de 1)
        if (copiesCount > 1)
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: scheme.primary.withOpacity(0.85),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '$copiesCount',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: scheme.onPrimary,
                ),
              ),
            ),
          ),
        // Foil badge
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
  final List<LibraryItem> items;

  const _CardInfo({required this.items});

  LibraryItem get _first => items.first;
  int get _totalQuantity => items.fold(0, (sum, i) => sum + i.quantity);

  Set<String> get _languages => {
        for (final i in items) (i.language?.toUpperCase() ?? 'EN'),
      };

  String? get _locationLabel {
    final locations = items
        .map((i) => i.deckName ?? i.locationName)
        .where((l) => l != null)
        .toSet();
    if (locations.isEmpty) return null;
    if (locations.length == 1) return locations.first;
    return '${locations.length} ubicaciones';
  }

  IconData get _locationIcon {
    if (items.length == 1 && _first.deckName != null) {
      return Icons.layers_outlined;
    }
    return Icons.folder_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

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
              Text(
                _first.cardName,
                style: textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Row(
                children: [
                  Text(
                    'x$_totalQuantity',
                    style: textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 11,
                    ),
                  ),
                  if (items.length == 1) ...[
                    if (_first.condition != null) ...[
                      const SizedBox(width: 6),
                      ConditionBadge(condition: _first.condition!),
                    ],
                    if (_first.isFoil) ...[
                      const SizedBox(width: 4),
                      const Icon(Icons.auto_awesome,
                          size: 10, color: Colors.amber),
                    ],
                  ] else ...[
                    const SizedBox(width: 6),
                    Text(
                      _languages.join(' · '),
                      style: textTheme.labelSmall?.copyWith(
                        fontSize: 10,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
              if (_locationLabel != null)
                Row(
                  children: [
                    Icon(
                      _locationIcon,
                      size: 11,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        _locationLabel!,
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
}

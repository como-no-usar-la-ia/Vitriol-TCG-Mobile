import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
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
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.all(Radius.circular(VitrioleRadius.physCard)),
        side: BorderSide(color: VitrioleColors.borderDim),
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
          decoration: const BoxDecoration(
            color: VitrioleColors.rustWarning,
            borderRadius:
                BorderRadius.all(Radius.circular(VitrioleRadius.physCard)),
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
        title: Text(context.l10n.msgDeleteCardTitle),
        content: Text(context.l10n.msgDeleteCardConfirmation(_first.cardName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(context.l10n.actionDelete),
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
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  VitrioleColors.surfaceBase,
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
                color: VitrioleColors.vitriolPrimary.withOpacity(0.9),
                borderRadius: BorderRadius.circular(VitrioleRadius.chip),
              ),
              child: Text(
                '$copiesCount',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: VitrioleColors.surfaceDeepest,
                ),
              ),
            ),
          ),
        // Foil badge — latón oxidado
        if (isFoil)
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: VitrioleColors.brass.withOpacity(0.15),
                borderRadius: BorderRadius.circular(VitrioleRadius.chip),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_awesome,
                      size: 12, color: VitrioleColors.brass),
                  SizedBox(width: 4),
                  Text(
                    'Foil',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: VitrioleColors.brass,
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

  String? _locationLabel(BuildContext context) {
    final locations = items
        .map((i) => i.deckName ?? i.locationName)
        .where((l) => l != null)
        .toSet();
    if (locations.isEmpty) return null;
    if (locations.length == 1) return locations.first;
    return context.l10n.labelMultipleLocations(locations.length);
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
    final locationLabel = _locationLabel(context);

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Container(
          decoration: BoxDecoration(
            color: scheme.surface.withOpacity(0.85),
          ),
          // El contenido puede no entrar en los 80px de info (font scale alto
          // del dispositivo + fila de ubicación): scaleDown encoge el bloque
          // en vez de overflowear. A escala 1.0 renderiza 1:1.
          child: LayoutBuilder(
            builder: (context, constraints) => FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: constraints.maxWidth),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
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
                            Expanded(
                              child: Text(
                                _languages.join(' · '),
                                style: textTheme.labelSmall?.copyWith(
                                  fontSize: 10,
                                  color: scheme.onSurfaceVariant,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (locationLabel != null)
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
                                locationLabel,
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
            ),
          ),
        ),
      ),
    );
  }
}

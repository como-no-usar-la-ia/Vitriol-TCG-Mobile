import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/library.dart';
import '../../providers/library_provider.dart';
import '../shared/widgets/card_image_viewer.dart';
import '../shared/widgets/error_snackbar.dart';
import 'widgets/item_form_sheet.dart';

class CollectionItemScreen extends ConsumerWidget {
  final String id;

  const CollectionItemScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref
        .watch(libraryNotifierProvider)
        .items
        .where((i) => i.id == id)
        .firstOrNull;

    if (item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalle')),
        body: const Center(child: Text('Carta no encontrada')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Editar',
            onPressed: () => _openEditSheet(context, item),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Eliminar',
            onPressed: () => _confirmDelete(context, ref, item),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card image
            Center(
              child: GestureDetector(
                onTap: () => CardImageViewer.show(
                  context,
                  imageUri: item.imageUri,
                  cardName: item.cardName,
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: item.imageUri != null
                          ? CachedNetworkImage(
                              imageUrl: item.imageUri!,
                              width: 240,
                              fit: BoxFit.fitWidth,
                              placeholder: (_, __) => Container(
                                width: 240,
                                height: 336,
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest,
                              ),
                              errorWidget: (_, __, ___) => Container(
                                width: 240,
                                height: 336,
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest,
                                child: const Icon(Icons.broken_image_outlined,
                                    size: 48),
                              ),
                            )
                          : Container(
                              width: 240,
                              height: 336,
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.style_outlined, size: 64),
                            ),
                    ),
                    if (item.imageUri != null)
                      Positioned(
                        right: 8,
                        bottom: 8,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Icon(
                            Icons.zoom_in,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Name
            Text(
              item.cardName,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Details card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _DetailRow(
                      icon: Icons.format_list_numbered,
                      label: 'Cantidad',
                      value: '${item.quantity}',
                    ),
                    if (item.condition != null) ...[
                      const Divider(),
                      _DetailRow(
                        icon: Icons.verified_outlined,
                        label: 'Condición',
                        value: _conditionLabel(item.condition!),
                      ),
                    ],
                    if (item.language != null) ...[
                      const Divider(),
                      _DetailRow(
                        icon: Icons.language,
                        label: 'Idioma',
                        value: item.language!.toUpperCase(),
                      ),
                    ],
                    const Divider(),
                    _DetailRow(
                      icon: item.isFoil
                          ? Icons.auto_awesome
                          : Icons.auto_awesome_outlined,
                      label: 'Foil',
                      value: item.isFoil ? 'Sí ✨' : 'No',
                    ),
                    if (item.locationName != null) ...[
                      const Divider(),
                      _DetailRow(
                        icon: Icons.folder_outlined,
                        label: 'Ubicación',
                        value: item.locationName!,
                      ),
                    ],
                    if (item.deckName != null) ...[
                      const Divider(),
                      _DetailRow(
                        icon: Icons.layers_outlined,
                        label: 'Mazo',
                        value: item.deckName!,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Dates
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _DetailRow(
                      icon: Icons.calendar_today_outlined,
                      label: 'Agregado',
                      value: _formatDate(item.createdAt),
                    ),
                    const Divider(),
                    _DetailRow(
                      icon: Icons.update,
                      label: 'Actualizado',
                      value: _formatDate(item.updatedAt),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openEditSheet(BuildContext context, LibraryItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => ItemFormSheet.edit(item: item),
    );
  }

  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref, LibraryItem item) async {
    final confirmed = await showDialog<bool>(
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
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      try {
        HapticFeedback.mediumImpact();
        await ref.read(libraryNotifierProvider.notifier).deleteItem(item.id);
        if (context.mounted) context.pop();
      } catch (e) {
        if (context.mounted) showErrorSnackBar(context, e);
      }
    }
  }

  String _conditionLabel(String condition) {
    const labels = {
      'mint': 'Mint',
      'near_mint': 'Near Mint',
      'lightly_played': 'Lightly Played',
      'played': 'Moderately Played',
      'moderately_played': 'Moderately Played', // Alias for backwards compatibility
      'heavily_played': 'Heavily Played',
      'damaged': 'Damaged',
    };
    return labels[condition] ?? condition;
  }

  String _formatDate(String isoDate) {
    try {
      final dt = DateTime.parse(isoDate).toLocal();
      return '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}';
    } catch (e) {
      debugPrint('[CollectionItem] Error formateando fecha: $e');
      return isoDate;
    }
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Theme.of(context).colorScheme.onSurfaceVariant),
        const SizedBox(width: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const Spacer(),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

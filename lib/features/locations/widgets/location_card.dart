import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../models/library.dart';
import '../../../providers/location_provider.dart';
import '../../shared/widgets/error_snackbar.dart';
import 'location_form_sheet.dart';

class LocationCard extends ConsumerWidget {
  final Location location;

  const LocationCard({super.key, required this.location});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: ListTile(
        leading: _typeIcon(context, location.locationType),
        title: Text(
          location.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(location.locationType.displayName),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${location.itemCount}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.style_outlined,
              size: 14,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            PopupMenuButton<String>(
              onSelected: (value) =>
                  _handleAction(context, ref, value),
              itemBuilder: (_) => [
                const PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit_outlined, size: 18),
                      SizedBox(width: 8),
                      Text('Editar'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline,
                          size: 18,
                          color: Theme.of(context).colorScheme.error),
                      const SizedBox(width: 8),
                      Text(
                        'Eliminar',
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.error),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        onTap: () => context.push('/locations/${location.id}'),
      ),
    );
  }

  Widget _typeIcon(BuildContext context, LocationType type) {
    final IconData icon;
    switch (type) {
      case LocationType.binder:
        icon = Icons.menu_book_outlined;
      case LocationType.box:
        icon = Icons.inventory_2_outlined;
      case LocationType.sleeve:
        icon = Icons.straighten_outlined;
      case LocationType.deck:
        icon = Icons.layers_outlined;
      case LocationType.other:
        icon = Icons.folder_outlined;
    }
    return CircleAvatar(
      backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
      child: Icon(icon,
          color: Theme.of(context).colorScheme.onSecondaryContainer,
          size: 20),
    );
  }

  Future<void> _handleAction(
      BuildContext context, WidgetRef ref, String action) async {
    if (action == 'edit') {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (_) => LocationFormSheet.edit(location: location),
      );
    } else if (action == 'delete') {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Eliminar contenedor'),
          content:
              Text('¿Eliminar "${location.name}"? Las cartas no serán eliminadas.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(ctx).colorScheme.error),
              child: const Text('Eliminar'),
            ),
          ],
        ),
      );
      if (confirmed == true && context.mounted) {
        try {
          await ref.read(locationNotifierProvider.notifier).delete(location.id);
        } catch (e) {
          if (context.mounted) showErrorSnackBar(context, e);
        }
      }
    }
  }
}

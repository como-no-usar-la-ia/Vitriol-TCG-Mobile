import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../../../models/library.dart';
import '../../../providers/location_provider.dart';
import '../../shared/widgets/error_snackbar.dart';
import 'location_form_sheet.dart';

/// Card de contenedor para La Bodega.
/// [isGrid] = true → layout vertical compacto para grilla 2-col.
/// [isGrid] = false → layout horizontal para lista.
class LocationCard extends ConsumerWidget {
  final Location location;
  final bool isGrid;

  const LocationCard({
    super.key,
    required this.location,
    this.isGrid = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return isGrid ? _GridCard(location: location, ref: ref) : _ListCard(location: location, ref: ref);
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Modo lista — layout horizontal
// ──────────────────────────────────────────────────────────────────────────────

class _ListCard extends ConsumerWidget {
  final Location location;
  final WidgetRef ref;

  const _ListCard({required this.location, required this.ref});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accent = _typeAccent(location.locationType);

    return GestureDetector(
      onTap: () => context.push('/locations/${location.id}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: VitrioleSpacing.sm),
        padding: const EdgeInsets.symmetric(
          horizontal: VitrioleSpacing.md,
          vertical: VitrioleSpacing.sm + 2,
        ),
        decoration: BoxDecoration(
          color: VitrioleColors.surfaceBase,
          borderRadius: BorderRadius.circular(VitrioleRadius.card),
          border: Border.all(color: VitrioleColors.borderDim),
        ),
        child: Row(
          children: [
            // Icono de tipo — cuadrado angular
            _TypeBadge(type: location.locationType, size: 44),
            const SizedBox(width: VitrioleSpacing.sm + 4),

            // Nombre + tipo
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    location.name,
                    style: TextStyle(
                      fontFamily: VitrioleFont.display,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                      color: VitrioleColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    location.locationType.displayName,
                    style: const TextStyle(
                      fontSize: 12,
                      color: VitrioleColors.ash,
                    ),
                  ),
                ],
              ),
            ),

            // Cantidad de cartas
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${location.itemCount}',
                  style: TextStyle(
                    fontFamily: VitrioleFont.mono,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
                Text(
                  context.l10n.labelCards,
                  style: const TextStyle(
                    fontSize: 10,
                    color: VitrioleColors.ash,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
            const SizedBox(width: VitrioleSpacing.xs),

            // Menú de acciones
            _ActionMenu(location: location),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Modo grilla — layout vertical
// ──────────────────────────────────────────────────────────────────────────────

class _GridCard extends ConsumerWidget {
  final Location location;
  final WidgetRef ref;

  const _GridCard({required this.location, required this.ref});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accent = _typeAccent(location.locationType);

    return GestureDetector(
      onTap: () => context.push('/locations/${location.id}'),
      child: Container(
        padding: const EdgeInsets.all(VitrioleSpacing.sm + 2),
        decoration: BoxDecoration(
          color: VitrioleColors.surfaceBase,
          borderRadius: BorderRadius.circular(VitrioleRadius.card),
          border: Border.all(color: VitrioleColors.borderDim),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fila superior: icono + menú
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TypeBadge(type: location.locationType, size: 38),
                const Spacer(),
                _ActionMenu(location: location),
              ],
            ),
            const Spacer(),

            // Número grande de cartas
            Text(
              '${location.itemCount}',
              style: TextStyle(
                fontFamily: VitrioleFont.mono,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: accent,
                letterSpacing: -0.5,
              ),
            ),
            Text(
              context.l10n.labelCards,
              style: const TextStyle(
                fontSize: 10,
                color: VitrioleColors.ash,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: VitrioleSpacing.xs),

            // Nombre del contenedor
            Text(
              location.name,
              style: TextStyle(
                fontFamily: VitrioleFont.display,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
                color: VitrioleColors.textPrimary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              location.locationType.displayName,
              style: const TextStyle(
                fontSize: 11,
                color: VitrioleColors.ash,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Badge de tipo — cuadrado angular con icono
// ──────────────────────────────────────────────────────────────────────────────

class _TypeBadge extends StatelessWidget {
  final LocationType type;
  final double size;

  const _TypeBadge({required this.type, required this.size});

  @override
  Widget build(BuildContext context) {
    final accent = _typeAccent(type);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: accent.withOpacity(0.10),
        borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
        border: Border.all(color: accent.withOpacity(0.35)),
      ),
      child: Icon(
        _typeIcon(type),
        color: accent,
        size: size * 0.45,
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Menú de acciones compartido
// ──────────────────────────────────────────────────────────────────────────────

class _ActionMenu extends ConsumerWidget {
  final Location location;

  const _ActionMenu({required this.location});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<String>(
      icon: const Icon(
        Icons.more_vert,
        size: 18,
        color: VitrioleColors.ash,
      ),
      onSelected: (value) => _handleAction(context, ref, value),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              const Icon(Icons.edit_outlined, size: 16),
              const SizedBox(width: 8),
              Text(context.l10n.actionEdit),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              const Icon(
                Icons.delete_outline,
                size: 16,
                color: VitrioleColors.rustWarning,
              ),
              const SizedBox(width: 8),
              Text(
                context.l10n.actionDelete,
                style: const TextStyle(color: VitrioleColors.rustWarning),
              ),
            ],
          ),
        ),
      ],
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
          title: Text(context.l10n.locationDeleteTitle),
          content: Text(
              context.l10n.msgDeleteContainerConfirm(location.name)),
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
          await ref.read(locationNotifierProvider.notifier).delete(location.id);
        } catch (e) {
          if (context.mounted) showErrorSnackBar(context, e);
        }
      }
    }
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Helpers de tipo → icono / color de acento
// ──────────────────────────────────────────────────────────────────────────────

IconData _typeIcon(LocationType type) => switch (type) {
      LocationType.binder => Icons.menu_book_outlined,
      LocationType.box    => Icons.inventory_2_outlined,
      LocationType.sleeve => Icons.straighten_outlined,
      LocationType.deck   => Icons.layers_outlined,
      LocationType.other  => Icons.folder_outlined,
    };

Color _typeAccent(LocationType type) => switch (type) {
      // Binder: colección organizada → vitriol (acción principal)
      LocationType.binder => VitrioleColors.vitriolPrimary,
      // Caja: contenedor físico → latón (material, peso)
      LocationType.box    => VitrioleColors.brass,
      // Sleeve: protección individual → vitriol dim (sutil)
      LocationType.sleeve => VitrioleColors.vitriolDim,
      // Deck: mazo armado → rust soft (caliente, activo)
      LocationType.deck   => VitrioleColors.rustSoft,
      // Otro: genérico → ceniza
      LocationType.other  => VitrioleColors.ash,
    };

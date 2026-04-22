import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/vitriol_theme.dart';
import '../../models/library.dart';
import '../../providers/library_provider.dart';
import '../shared/widgets/card_image_viewer.dart';
import '../shared/widgets/error_snackbar.dart';
import 'widgets/condition_badge.dart';
import 'widgets/item_form_sheet.dart';

/// Hero layout para el detalle de una carta de la colección.
/// Imagen full-width en SliverAppBar, badges de condición/idioma/foil,
/// y secciones de datos con estética angular Vitriol.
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
        appBar: AppBar(title: Text(context.l10n.collectionItemDetailTitle)),
        body: Center(child: Text(context.l10n.errorCardNotFound)),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context, ref, item),
          SliverPadding(
            padding: const EdgeInsets.all(VitrioleSpacing.md),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildBadgeRow(item),
                const SizedBox(height: VitrioleSpacing.md),
                _buildCardName(context, item),
                const SizedBox(height: VitrioleSpacing.md),
                _buildDetailsSection(context, item),
                const SizedBox(height: VitrioleSpacing.sm),
                _buildDatesSection(context, item),
                const SizedBox(height: VitrioleSpacing.lg),
                _buildAddCopyButton(context),
                const SizedBox(height: VitrioleSpacing.xl),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // ── SliverAppBar con imagen hero ─────────────────────────────────────────

  Widget _buildSliverAppBar(
      BuildContext context, WidgetRef ref, LibraryItem item) {
    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      backgroundColor: VitrioleColors.surfaceDeepest,
      foregroundColor: VitrioleColors.textPrimary,
      actions: [
        IconButton(
          icon: const Icon(Icons.edit_outlined),
          tooltip: context.l10n.actionEdit,
          onPressed: () => _openEditSheet(context, item),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline),
          tooltip: context.l10n.actionDelete,
          onPressed: () => _confirmDelete(context, ref, item),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: _HeroImage(item: item),
      ),
    );
  }

  // ── Fila de badges ───────────────────────────────────────────────────────

  Widget _buildBadgeRow(LibraryItem item) {
    return Wrap(
      spacing: VitrioleSpacing.sm,
      runSpacing: VitrioleSpacing.xs,
      children: [
        if (item.condition != null)
          ConditionBadge(condition: item.condition!, compact: false),
        if (item.language != null)
          _LanguagePill(languageCode: item.language!),
        if (item.isFoil)
          const _FoilPill(),
        _QuantityPill(quantity: item.quantity),
      ],
    );
  }

  // ── Nombre de la carta ───────────────────────────────────────────────────

  Widget _buildCardName(BuildContext context, LibraryItem item) {
    return Text(
      item.cardName,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
    );
  }

  // ── Sección de datos principales ─────────────────────────────────────────

  Widget _buildDetailsSection(BuildContext context, LibraryItem item) {
    final rows = <_DataRow>[];

    if (item.locationName != null) {
      rows.add(_DataRow(
        icon: Icons.folder_outlined,
        label: context.l10n.labelLocation,
        value: item.locationName!,
      ));
    }
    if (item.deckName != null) {
      rows.add(_DataRow(
        icon: Icons.layers_outlined,
        label: context.l10n.labelDeck,
        value: item.deckName!,
      ));
    }
    if (item.isSideboard) {
      rows.add(_DataRow(
        icon: Icons.swap_horiz_outlined,
        label: context.l10n.labelPosition,
        value: context.l10n.labelSideboard,
      ));
    }
    if (rows.isEmpty) return const SizedBox.shrink();

    return _InfoSection(children: rows);
  }

  // ── Sección de fechas ────────────────────────────────────────────────────

  Widget _buildDatesSection(BuildContext context, LibraryItem item) {
    return _InfoSection(
      children: [
        _DataRow(
          icon: Icons.calendar_today_outlined,
          label: context.l10n.labelAdded,
          value: _fmtDate(item.createdAt),
        ),
        _DataRow(
          icon: Icons.update_outlined,
          label: context.l10n.labelUpdated,
          value: _fmtDate(item.updatedAt),
        ),
      ],
    );
  }

  // ── CTA Agregar otra copia ───────────────────────────────────────────────

  Widget _buildAddCopyButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        icon: const Icon(Icons.add),
        label: Text(context.l10n.actionAddAnotherCopy),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: const BorderSide(color: VitrioleColors.vitriolDim),
          foregroundColor: VitrioleColors.vitriolPrimary,
        ),
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => const ItemFormSheet.add(),
        ),
      ),
    );
  }

  // ── Acciones ─────────────────────────────────────────────────────────────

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
        title: Text(context.l10n.msgDeleteCardTitle),
        content: Text(context.l10n.msgDeleteCardConfirmation(item.cardName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: Text(context.l10n.actionDelete),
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

  String _fmtDate(String isoDate) {
    try {
      final dt = DateTime.parse(isoDate).toLocal();
      return '${dt.day.toString().padLeft(2, '0')}/'
          '${dt.month.toString().padLeft(2, '0')}/'
          '${dt.year}';
    } catch (_) {
      return isoDate;
    }
  }
}

// ── _HeroImage ────────────────────────────────────────────────────────────────

class _HeroImage extends StatelessWidget {
  final LibraryItem item;
  const _HeroImage({required this.item});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Fondo difuminado para rellenar espacio sin carta
        Container(color: VitrioleColors.surfaceBase),

        // Imagen centrada con ratio de carta física
        Center(
          child: GestureDetector(
            onTap: () => CardImageViewer.show(
              context,
              imageUri: item.imageUri,
              cardName: item.cardName,
            ),
            child: item.imageUri != null
                ? Hero(
                    tag: 'card_${item.id}',
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(VitrioleRadius.physCard),
                      child: CachedNetworkImage(
                        imageUrl: item.imageUri!,
                        width: 220,
                        fit: BoxFit.fitWidth,
                        placeholder: (_, __) => _CardPlaceholder(
                            cardName: item.cardName),
                        errorWidget: (_, __, ___) =>
                            _CardPlaceholder(cardName: item.cardName),
                      ),
                    ),
                  )
                : _CardPlaceholder(cardName: item.cardName),
          ),
        ),

        // Degradado inferior para transición suave al fondo de la pantalla
        Positioned(
          left: 0, right: 0, bottom: 0,
          child: Container(
            height: 80,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  VitrioleColors.surfaceDeepest.withOpacity(0.95),
                ],
              ),
            ),
          ),
        ),

        // Ícono de zoom en esquina inferior derecha
        if (item.imageUri != null)
          Positioned(
            right: 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: VitrioleColors.surfaceDeepest.withOpacity(0.65),
                border: Border.all(color: VitrioleColors.borderDim),
                borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
              ),
              child: const Icon(
                Icons.zoom_in,
                size: 16,
                color: VitrioleColors.ash,
              ),
            ),
          ),
      ],
    );
  }
}

class _CardPlaceholder extends StatelessWidget {
  final String cardName;
  const _CardPlaceholder({required this.cardName});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 307, // ratio 2.5:3.5 — carta MTG estándar
      decoration: BoxDecoration(
        color: VitrioleColors.surfaceOverlay,
        border: Border.all(color: VitrioleColors.borderBright),
        borderRadius: BorderRadius.circular(VitrioleRadius.physCard),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.style_outlined,
              size: 40, color: VitrioleColors.borderBright),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              cardName,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: VitrioleFont.display,
                fontSize: 13,
                color: VitrioleColors.ash,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Badges de estado ──────────────────────────────────────────────────────────

class _LanguagePill extends StatelessWidget {
  final String languageCode;
  const _LanguagePill({required this.languageCode});

  String get _display {
    const nonLatin = {'ja', 'jp', 'ko', 'ru', 'zh', 'zhs', 'zht'};
    final code = languageCode.toLowerCase();
    if (nonLatin.contains(code)) {
      return switch (code) {
        'ja' || 'jp' => 'JP',
        'ko' => 'KO',
        'ru' => 'RU',
        'zh' || 'zhs' => 'CS',
        'zht' => 'CT',
        _ => languageCode.toUpperCase().substring(0, 2),
      };
    }
    return languageCode.toUpperCase().substring(
        0, languageCode.length.clamp(0, 2));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: VitrioleColors.surfaceOverlay,
        border: Border.all(color: VitrioleColors.borderBright),
        borderRadius: BorderRadius.circular(VitrioleRadius.chip),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.language,
              size: 12, color: VitrioleColors.ash),
          const SizedBox(width: 4),
          Text(
            _display,
            style: TextStyle(
              fontFamily: VitrioleFont.mono,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: VitrioleColors.ash,
            ),
          ),
        ],
      ),
    );
  }
}

class _FoilPill extends StatelessWidget {
  const _FoilPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: VitrioleColors.brass.withOpacity(0.12),
        border: Border.all(color: VitrioleColors.brass.withOpacity(0.50)),
        borderRadius: BorderRadius.circular(VitrioleRadius.chip),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('✦', style: TextStyle(fontSize: 11)),
          const SizedBox(width: 4),
          Text(
            'FOIL',
            style: TextStyle(
              fontFamily: VitrioleFont.mono,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: VitrioleColors.brass,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityPill extends StatelessWidget {
  final int quantity;
  const _QuantityPill({required this.quantity});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: VitrioleColors.surfaceOverlay,
        border: Border.all(color: VitrioleColors.borderDim),
        borderRadius: BorderRadius.circular(VitrioleRadius.chip),
      ),
      child: Text(
        'x$quantity',
        style: TextStyle(
          fontFamily: VitrioleFont.mono,
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: VitrioleColors.textPrimary,
        ),
      ),
    );
  }
}

// ── Componentes de sección ────────────────────────────────────────────────────

/// Contenedor angular de información con separadores Vitriol.
class _InfoSection extends StatelessWidget {
  final List<_DataRow> children;
  const _InfoSection({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: VitrioleColors.surfaceBase,
        border: Border.all(color: VitrioleColors.borderDim),
        borderRadius: BorderRadius.circular(VitrioleRadius.card),
      ),
      child: Column(
        children: [
          for (int i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              const Divider(height: 1, indent: 16, endIndent: 16),
          ],
        ],
      ),
    );
  }
}

class _DataRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DataRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: VitrioleSpacing.md, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 16, color: VitrioleColors.ash),
          const SizedBox(width: VitrioleSpacing.sm),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: VitrioleColors.ash,
                ),
          ),
          const Spacer(),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

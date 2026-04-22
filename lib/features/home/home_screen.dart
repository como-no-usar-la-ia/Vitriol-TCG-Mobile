import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/vitriol_theme.dart';
import '../../models/deck.dart';
import '../../models/library.dart';
import '../../providers/deck_provider.dart';
import '../../providers/library_provider.dart';
import '../shared/widgets/app_drawer.dart';
import '../shared/widgets/empty_state.dart';
import '../shared/widgets/kpi_card.dart';
import '../shared/widgets/skeleton_box.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(libraryNotifierProvider.notifier).loadStats();
      ref.read(deckNotifierProvider.notifier).loadAll();
    });
  }

  void _goToScan() {
    HapticFeedback.mediumImpact();
    context.go('/scan');
  }

  @override
  Widget build(BuildContext context) {
    final libState = ref.watch(libraryNotifierProvider);
    final deckState = ref.watch(deckNotifierProvider);

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: _buildAppBar(context),
      floatingActionButton: _buildScanFab(),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.wait([
            ref.read(libraryNotifierProvider.notifier).loadStats(),
            ref.read(deckNotifierProvider.notifier).loadAll(),
          ]);
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // ── KPI Cards ────────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: _KpiRow(
                stats: libState.stats,
                deckCount: deckState.items
                    .where((d) => !d.isArchived)
                    .length,
                isLoading: libState.isLoading && libState.stats == null,
              ),
            ),

            // ── Separador ────────────────────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: VitrioleSpacing.md,
                  vertical: VitrioleSpacing.xs,
                ),
                child: Divider(),
              ),
            ),

            // ── Últimos mazos ─────────────────────────────────────────────
            SliverToBoxAdapter(
              child: _RecentDecksSection(
                decks: deckState.items,
                isLoading: deckState.isLoading,
              ),
            ),

            // ── Separador ────────────────────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: VitrioleSpacing.md,
                  vertical: VitrioleSpacing.xs,
                ),
                child: Divider(),
              ),
            ),

            // ── Actividad reciente ────────────────────────────────────────
            SliverToBoxAdapter(
              child: _RecentActivitySection(
                items: libState.items,
                isLoading: libState.isLoading,
              ),
            ),

            // Espacio para el FAB
            const SliverToBoxAdapter(
              child: SizedBox(height: 80),
            ),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: Builder(
        builder: (ctx) => IconButton(
          icon: const Icon(Icons.menu),
          tooltip: context.l10n.navMenuTooltip,
          onPressed: () => Scaffold.of(ctx).openDrawer(),
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.homeAppTitle,
            style: TextStyle(
              fontFamily: VitrioleFont.display,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: 5,
              color: VitrioleColors.textPrimary,
            ),
          ),
          Text(
            context.l10n.homeAppSubtitle,
            style: TextStyle(
              fontFamily: VitrioleFont.body,
              fontSize: 11,
              color: VitrioleColors.ash,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanFab() {
    return Builder(
      builder: (context) => FloatingActionButton.extended(
        onPressed: _goToScan,
        icon: const Icon(Icons.camera_alt_outlined),
        label: Text(context.l10n.actionScan),
        tooltip: context.l10n.actionScanCardTooltip,
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// KPI Row — fila horizontal de métricas
// ──────────────────────────────────────────────────────────────────────────────

class _KpiRow extends StatelessWidget {
  final LibraryStats? stats;
  final int deckCount;
  final bool isLoading;

  const _KpiRow({
    required this.stats,
    required this.deckCount,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        VitrioleSpacing.md,
        VitrioleSpacing.md,
        VitrioleSpacing.md,
        VitrioleSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: KpiCard(
              value: stats?.totalItems.toString() ?? '—',
              label: context.l10n.homeKpiItems,
              icon: Icons.library_books_outlined,
              isLoading: isLoading,
            ),
          ),
          const SizedBox(width: VitrioleSpacing.sm),
          Expanded(
            child: KpiCard(
              value: stats?.totalCards.toString() ?? '—',
              label: context.l10n.homeKpiCards,
              icon: Icons.style_outlined,
              isLoading: isLoading,
            ),
          ),
          const SizedBox(width: VitrioleSpacing.sm),
          Expanded(
            child: KpiCard(
              value: deckCount > 0 ? deckCount.toString() : '—',
              label: context.l10n.homeKpiDecks,
              icon: Icons.layers_outlined,
              accentColor: VitrioleColors.brass,
              isLoading: isLoading,
            ),
          ),
          const SizedBox(width: VitrioleSpacing.sm),
          Expanded(
            child: KpiCard(
              value: stats?.foilItems.toString() ?? '—',
              label: context.l10n.homeKpiFoil,
              icon: Icons.auto_awesome,
              accentColor: VitrioleColors.rustSoft,
              isLoading: isLoading,
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Últimos mazos modificados
// ──────────────────────────────────────────────────────────────────────────────

class _RecentDecksSection extends StatelessWidget {
  final List<Deck> decks;
  final bool isLoading;

  const _RecentDecksSection({required this.decks, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    // Ordenar por updatedAt, mostrar hasta 5 mazos activos
    final recent = [...decks.where((d) => !d.isArchived)]
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    final display = recent.take(5).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: VitrioleSpacing.md,
        vertical: VitrioleSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            title: context.l10n.homeSectionDecksTitle,
            subtitle: context.l10n.homeSectionDecksSubtitle,
            onMore: decks.isEmpty ? null : () => context.go('/decks'),
          ),
          const SizedBox(height: VitrioleSpacing.sm),

          if (isLoading)
            const _LoadingPlaceholder(height: 72)
          else if (display.isEmpty)
            EmptyState(
              variant: EmptyStateVariant.decks,
              actionLabel: context.l10n.actionCreateDeck,
            )
          else
            ...display.map((d) => _DeckRow(deck: d)),
        ],
      ),
    );
  }
}

class _DeckRow extends StatelessWidget {
  final Deck deck;

  const _DeckRow({required this.deck});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/decks/${deck.id}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: VitrioleSpacing.sm),
        padding: const EdgeInsets.symmetric(
          horizontal: VitrioleSpacing.md,
          vertical: VitrioleSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: VitrioleColors.surfaceBase,
          borderRadius: BorderRadius.circular(VitrioleRadius.card),
          border: Border.all(color: VitrioleColors.borderDim),
        ),
        child: Row(
          children: [
            Container(
              width: 3,
              height: 36,
              decoration: BoxDecoration(
                color: VitrioleColors.brass,
                borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
              ),
            ),
            const SizedBox(width: VitrioleSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    deck.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: VitrioleColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    context.l10n.labelCardCount(deck.cardCount),
                    style: const TextStyle(
                      fontSize: 12,
                      color: VitrioleColors.ash,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 16,
              color: VitrioleColors.borderBright,
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Actividad reciente — últimas cartas agregadas
// ──────────────────────────────────────────────────────────────────────────────

class _RecentActivitySection extends StatelessWidget {
  final List<LibraryItem> items;
  final bool isLoading;

  const _RecentActivitySection({required this.items, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    final display = items.take(5).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: VitrioleSpacing.md,
        vertical: VitrioleSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            title: context.l10n.homeSectionActivityTitle,
            subtitle: context.l10n.homeSectionActivitySubtitle,
            onMore: items.isEmpty ? null : () => context.go('/collection'),
          ),
          const SizedBox(height: VitrioleSpacing.sm),

          if (isLoading)
            const _LoadingPlaceholder(height: 160)
          else if (display.isEmpty)
            EmptyState(
              variant: EmptyStateVariant.collection,
              actionLabel: context.l10n.actionScanCard,
            )
          else
            ...display.map((item) => _ActivityRow(item: item)),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final LibraryItem item;

  const _ActivityRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: VitrioleSpacing.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: VitrioleSpacing.md,
        vertical: VitrioleSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: VitrioleColors.surfaceBase,
        borderRadius: BorderRadius.circular(VitrioleRadius.card),
        border: Border.all(color: VitrioleColors.borderDim),
      ),
      child: Row(
        children: [
          // Thumbnail de carta
          _CardThumbnail(imageUri: item.imageUri),
          const SizedBox(width: VitrioleSpacing.sm),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.cardName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: VitrioleColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (item.locationName != null)
                  Text(
                    item.locationName!,
                    style: const TextStyle(
                      fontSize: 11,
                      color: VitrioleColors.ash,
                    ),
                  ),
              ],
            ),
          ),
          // Cantidad
          if (item.quantity > 1)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: VitrioleColors.surfaceOverlay,
                borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
              ),
              child: Text(
                '×${item.quantity}',
                style: TextStyle(
                  fontFamily: VitrioleFont.mono,
                  fontSize: 11,
                  color: VitrioleColors.ash,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Miniatura de carta con placeholder
class _CardThumbnail extends StatelessWidget {
  final String? imageUri;

  const _CardThumbnail({this.imageUri});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
      child: SizedBox(
        width: 28,
        height: 40,
        child: imageUri != null
            ? Image.network(
                imageUri!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const _ThumbnailPlaceholder(),
              )
            : const _ThumbnailPlaceholder(),
      ),
    );
  }
}

class _ThumbnailPlaceholder extends StatelessWidget {
  const _ThumbnailPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: VitrioleColors.surfaceOverlay,
      child: const Icon(
        Icons.style_outlined,
        size: 14,
        color: VitrioleColors.borderBright,
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Widgets de soporte
// ──────────────────────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onMore;

  const _SectionHeader({
    required this.title,
    required this.subtitle,
    this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontFamily: VitrioleFont.display,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: VitrioleColors.vitriolDim,
                letterSpacing: 2.5,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: VitrioleColors.textPrimary,
              ),
            ),
          ],
        ),
        const Spacer(),
        if (onMore != null)
          TextButton(
            onPressed: onMore,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: VitrioleSpacing.sm,
                vertical: VitrioleSpacing.xs,
              ),
            ),
            child: Text(context.l10n.actionViewAll),
          ),
      ],
    );
  }
}

class _LoadingPlaceholder extends StatelessWidget {
  final double height;

  const _LoadingPlaceholder({required this.height});

  @override
  Widget build(BuildContext context) {
    return SkeletonBox(height: height);
  }
}

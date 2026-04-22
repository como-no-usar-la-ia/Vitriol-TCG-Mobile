import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/vitriol_theme.dart';
import '../../providers/location_provider.dart';
import '../shared/widgets/app_drawer.dart';
import '../shared/widgets/skeleton_box.dart';
import 'widgets/location_card.dart';
import 'widgets/location_form_sheet.dart';

class LocationsScreen extends ConsumerStatefulWidget {
  const LocationsScreen({super.key});

  @override
  ConsumerState<LocationsScreen> createState() => _LocationsScreenState();
}

class _LocationsScreenState extends ConsumerState<LocationsScreen> {
  bool _isGrid = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(locationNotifierProvider.notifier).loadAll();
    });
  }

  Future<void> _onRefresh() async {
    await ref.read(locationNotifierProvider.notifier).loadAll();
  }

  void _openAddSheet() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const LocationFormSheet.add(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(locationNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.locationBodegaTitle,
              style: TextStyle(
                fontFamily: VitrioleFont.display,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 4,
                color: VitrioleColors.textPrimary,
              ),
            ),
            Text(
              context.l10n.locationSubtitle,
              style: const TextStyle(
                fontSize: 11,
                color: VitrioleColors.ash,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        actions: [
          // Toggle lista / grilla
          IconButton(
            tooltip: _isGrid ? context.l10n.actionListView : context.l10n.actionGridView,
            icon: Icon(
              _isGrid ? Icons.view_list_outlined : Icons.grid_view_outlined,
              color: VitrioleColors.ash,
            ),
            onPressed: () => setState(() => _isGrid = !_isGrid),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddSheet,
        icon: const Icon(Icons.add),
        label: Text(context.l10n.actionContainer),
        tooltip: context.l10n.hintAddContainer,
      ),
      body: _buildBody(state),
    );
  }

  Widget _buildBody(LocationState state) {
    if (state.isLoading && state.items.isEmpty) {
      return _LoadingSkeleton(isGrid: _isGrid);
    }

    if (state.error != null && state.items.isEmpty) {
      return _ErrorState(onRetry: _onRefresh, message: state.error!);
    }

    if (state.items.isEmpty) {
      return const _EmptyBodega();
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: _isGrid ? _buildGrid(state) : _buildList(state),
    );
  }

  Widget _buildList(LocationState state) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        VitrioleSpacing.md,
        VitrioleSpacing.sm,
        VitrioleSpacing.md,
        80,
      ),
      itemCount: state.items.length,
      itemBuilder: (_, i) => LocationCard(location: state.items[i]),
    );
  }

  Widget _buildGrid(LocationState state) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(
        VitrioleSpacing.md,
        VitrioleSpacing.sm,
        VitrioleSpacing.md,
        80,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: VitrioleSpacing.sm,
        mainAxisSpacing: VitrioleSpacing.sm,
        childAspectRatio: 1.1,
      ),
      itemCount: state.items.length,
      itemBuilder: (_, i) => LocationCard(
        location: state.items[i],
        isGrid: true,
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Skeleton de carga
// ──────────────────────────────────────────────────────────────────────────────

class _LoadingSkeleton extends StatelessWidget {
  final bool isGrid;

  const _LoadingSkeleton({required this.isGrid});

  @override
  Widget build(BuildContext context) {
    if (isGrid) {
      return GridView.builder(
        padding: const EdgeInsets.all(VitrioleSpacing.md),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: VitrioleSpacing.sm,
          mainAxisSpacing: VitrioleSpacing.sm,
          childAspectRatio: 1.1,
        ),
        itemCount: 6,
        itemBuilder: (_, __) => const SkeletonBox(height: double.infinity),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(VitrioleSpacing.md),
      itemCount: 5,
      itemBuilder: (_, __) => const Padding(
        padding: EdgeInsets.only(bottom: VitrioleSpacing.sm),
        child: SkeletonBox(height: 68),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Estado vacío — sin contenedores
// ──────────────────────────────────────────────────────────────────────────────

class _EmptyBodega extends StatelessWidget {
  const _EmptyBodega();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: VitrioleSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icono angular de caja
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: VitrioleColors.surfaceElevated,
                borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
                border: Border.all(color: VitrioleColors.borderBright),
              ),
              child: const Icon(
                Icons.inventory_2_outlined,
                size: 32,
                color: VitrioleColors.borderBright,
              ),
            ),
            const SizedBox(height: VitrioleSpacing.lg),
            Text(
              context.l10n.locationEmptyTitle,
              style: TextStyle(
                fontFamily: VitrioleFont.display,
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: VitrioleColors.textPrimary,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: VitrioleSpacing.sm),
            Text(
              context.l10n.locationEmptyHint,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: VitrioleColors.ash,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Estado de error
// ──────────────────────────────────────────────────────────────────────────────

class _ErrorState extends StatelessWidget {
  final VoidCallback onRetry;
  final String message;

  const _ErrorState({required this.onRetry, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(VitrioleSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              size: 48,
              color: VitrioleColors.rustWarning,
            ),
            const SizedBox(height: VitrioleSpacing.md),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: VitrioleColors.ash),
            ),
            const SizedBox(height: VitrioleSpacing.lg),
            FilledButton(
              onPressed: onRetry,
              child: Text(context.l10n.actionRetry),
            ),
          ],
        ),
      ),
    );
  }
}

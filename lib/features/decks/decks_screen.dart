import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/deck_provider.dart';
import '../../providers/location_provider.dart';
import '../shared/widgets/app_drawer.dart';
import 'widgets/deck_card.dart';
import 'widgets/deck_form_sheet.dart';

class DecksScreen extends ConsumerStatefulWidget {
  const DecksScreen({super.key});

  @override
  ConsumerState<DecksScreen> createState() => _DecksScreenState();
}

class _DecksScreenState extends ConsumerState<DecksScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(deckNotifierProvider.notifier).loadAll();
      ref.read(locationNotifierProvider.notifier).loadAll();
    });
  }

  Future<void> _onRefresh() async {
    await ref.read(deckNotifierProvider.notifier).loadAll();
  }

  void _openAddSheet() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const DeckFormSheet.add(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(deckNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('El Crisol'),
        actions: [
          IconButton(
            icon: Icon(
              state.showArchived
                  ? Icons.archive
                  : Icons.archive_outlined,
            ),
            tooltip: state.showArchived
                ? 'Ocultar archivados'
                : 'Mostrar archivados',
            onPressed: () =>
                ref.read(deckNotifierProvider.notifier).toggleShowArchived(),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddSheet,
        icon: const Icon(Icons.add),
        label: const Text('Nuevo mazo'),
      ),
      body: _buildBody(state),
    );
  }

  Widget _buildBody(DeckState state) {
    if (state.isLoading && state.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null && state.items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline,
                size: 48,
                color: Theme.of(context).colorScheme.onSurfaceVariant),
            const SizedBox(height: 16),
            Text(state.error!),
            const SizedBox(height: 16),
            FilledButton(onPressed: _onRefresh, child: const Text('Reintentar')),
          ],
        ),
      );
    }

    if (state.items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.layers_outlined,
                size: 64,
                color: Theme.of(context).colorScheme.onSurfaceVariant),
            const SizedBox(height: 16),
            Text(
              state.showArchived
                  ? 'No hay mazos archivados'
                  : 'Todavía no tenés mazos',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            if (!state.showArchived)
              Text(
                'Creá un mazo para organizar tus cartas',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 80),
        itemCount: state.items.length,
        itemBuilder: (_, i) => DeckCard(deck: state.items[i]),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/deck.dart';
import '../../models/library.dart';
import '../../providers/deck_provider.dart';
import '../../services/deck_service.dart';
import '../shared/widgets/error_snackbar.dart';
import 'widgets/deck_form_sheet.dart';

class DeckDetailScreen extends ConsumerWidget {
  final String id;

  const DeckDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deck = ref
        .watch(deckNotifierProvider)
        .items
        .where((d) => d.id == id)
        .firstOrNull;

    if (deck == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Mazo')),
        body: const Center(child: Text('Mazo no encontrado')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(deck.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Editar',
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => DeckFormSheet.edit(deck: deck),
            ),
          ),
          IconButton(
            icon: Icon(
              deck.isArchived
                  ? Icons.unarchive_outlined
                  : Icons.archive_outlined,
            ),
            tooltip: deck.isArchived ? 'Desarchivar' : 'Archivar',
            onPressed: () => _toggleArchive(context, ref, deck),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Eliminar',
            onPressed: () => _confirmDelete(context, ref, deck),
          ),
        ],
      ),
      body: Column(
        children: [
          _DeckStatsHeader(deckId: id, deck: deck),
          Expanded(child: _DeckItemsList(deckId: id)),
        ],
      ),
    );
  }

  Future<void> _toggleArchive(
      BuildContext context, WidgetRef ref, Deck deck) async {
    try {
      await ref
          .read(deckNotifierProvider.notifier)
          .update(deck.id, UpdateDeckRequest(isArchived: !deck.isArchived));
      if (context.mounted) {
        showSuccessSnackBar(
          context,
          deck.isArchived ? '✓ Mazo desarchivado' : '✓ Mazo archivado',
        );
      }
    } catch (e) {
      if (context.mounted) showErrorSnackBar(context, e);
    }
  }

  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref, Deck deck) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar mazo'),
        content: Text(
            '¿Eliminar "${deck.name}"? Las cartas volverán a la colección.'),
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
        await ref.read(deckNotifierProvider.notifier).delete(deck.id);
        if (context.mounted) context.pop();
      } catch (e) {
        if (context.mounted) showErrorSnackBar(context, e);
      }
    }
  }
}

class _DeckStatsHeader extends ConsumerStatefulWidget {
  final String deckId;
  final Deck deck;

  const _DeckStatsHeader({required this.deckId, required this.deck});

  @override
  ConsumerState<_DeckStatsHeader> createState() => _DeckStatsHeaderState();
}

class _DeckStatsHeaderState extends ConsumerState<_DeckStatsHeader> {
  DeckStats? _stats;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    try {
      final stats =
          await ref.read(deckServiceProvider).getDeckStats(widget.deckId);
      if (mounted) setState(() => _stats = stats);
    } catch (_) {
      // ignore
    }
  }

  @override
  Widget build(BuildContext context) {
    final deck = widget.deck;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (deck.isArchived)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.archive_outlined,
                          size: 14,
                          color:
                              Theme.of(context).colorScheme.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Text(
                        'Archivado',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
              Row(
                children: [
                  _StatChip(
                    label: 'Cartas',
                    value: '${_stats?.cardCount ?? deck.cardCount}',
                  ),
                  const SizedBox(width: 8),
                  if (_stats != null)
                    _StatChip(
                      label: 'Ítems',
                      value: '${_stats!.itemCount}',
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

class _StatChip extends StatelessWidget {
  final String label;
  final String value;

  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
          ),
        ],
      ),
    );
  }
}

class _DeckItemsList extends ConsumerStatefulWidget {
  final String deckId;

  const _DeckItemsList({required this.deckId});

  @override
  ConsumerState<_DeckItemsList> createState() => _DeckItemsListState();
}

class _DeckItemsListState extends ConsumerState<_DeckItemsList> {
  LibraryItemListResponse? _data;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data =
          await ref.read(deckServiceProvider).getDeckItems(widget.deckId);
      if (mounted) setState(() => _data = data);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!),
            TextButton(onPressed: _loadItems, child: const Text('Reintentar')),
          ],
        ),
      );
    }
    final items = _data?.items ?? [];
    if (items.isEmpty) {
      return Center(
        child: Text(
          'No hay cartas en este mazo',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final item = items[i];
        return ListTile(
          title: Text(item.cardName),
          subtitle: Text([
            if (item.condition != null) item.condition,
            if (item.isFoil) 'Foil',
          ].join(' · ')),
          trailing: Text('×${item.quantity}'),
          onTap: () => context.push('/collection/${item.id}'),
        );
      },
    );
  }
}

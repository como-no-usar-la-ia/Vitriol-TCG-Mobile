import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/deck.dart';
import '../../models/library.dart';
import '../../providers/deck_provider.dart';
import '../../services/deck_service.dart';
import '../shared/widgets/error_snackbar.dart';
import '../shared/widgets/card_image_viewer.dart';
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
            icon: const Icon(Icons.analytics_outlined),
            tooltip: 'Analizar',
            onPressed: () => context.push('/decks/${deck.id}/analysis'),
          ),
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

  Deck? get _deck {
    return ref
        .watch(deckNotifierProvider)
        .items
        .where((d) => d.id == widget.deckId)
        .firstOrNull;
  }

  Future<void> _selectCommander() async {
    final items = _data?.items ?? [];
    final deck = _deck;
    if (items.isEmpty || deck == null) {
      showErrorSnackBar(context, Exception('No hay cartas en el mazo'));
      return;
    }

    final selected = await showDialog<LibraryItem>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Seleccionar Comandante'),
        content: SizedBox(
          width: double.maxFinite,
          height: 400,
          child: ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, i) {
              final item = items[i];
              final isCurrentCommander = deck.commanderId == item.catalogCardId;
              return ListTile(
                leading: item.imageUri != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: CachedNetworkImage(
                          imageUrl: item.imageUri!,
                          width: 40,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(
                            width: 40,
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          ),
                          errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported),
                        ),
                      )
                    : null,
                title: Text(item.cardName),
                subtitle: Text('×${item.quantity}'),
                trailing: isCurrentCommander
                    ? Icon(Icons.star, color: Theme.of(context).colorScheme.primary)
                    : null,
                selected: isCurrentCommander,
                onTap: () => Navigator.of(ctx).pop(item),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          if (deck.commanderId != null)
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(const LibraryItem(
                id: '',
                catalogCardId: '',
                cardName: '',
                quantity: 0,
                isFoil: false,
                createdAt: '',
                updatedAt: '',
              )), // Empty item signals "remove commander"
              child: const Text('Quitar comandante'),
            ),
        ],
      ),
    );

    if (selected != null && mounted) {
      try {
        // Empty cardName means remove commander
        final newCommanderId = selected.cardName.isEmpty ? null : selected.catalogCardId;
        await ref.read(deckNotifierProvider.notifier).update(
          widget.deckId,
          UpdateDeckRequest(commanderId: newCommanderId),
        );
        if (mounted) {
          showSuccessSnackBar(
            context,
            newCommanderId == null
                ? '✓ Comandante removido'
                : '✓ ${selected.cardName} es tu comandante',
          );
        }
      } catch (e) {
        if (mounted) showErrorSnackBar(context, e);
      }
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
    final deck = _deck;

    // Separar main deck de sideboard
    final mainDeckItems = items.where((i) => !i.isSideboard).toList();
    final sideboardItems = items.where((i) => i.isSideboard).toList();

    // Find commander item
    final commanderItem = deck != null
        ? items.where((i) => i.catalogCardId == deck.commanderId).firstOrNull
        : null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
      children: [
        // Commander section
        if (deck?.formatId != null) ...[
          _CommanderSection(
            commanderItem: commanderItem,
            commanderId: deck?.commanderId,
            onSelect: _selectCommander,
          ),
        ],

        // Empty state
        if (items.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                'No hay cartas en este mazo',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
          ),

        // Main deck section
        if (mainDeckItems.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
            child: Text(
              'Main Deck (${mainDeckItems.fold<int>(0, (sum, i) => sum + i.quantity)})',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
          ...mainDeckItems.map((item) => _buildItemTile(context, item, isCommander: deck != null && item.catalogCardId == deck.commanderId)),
        ],

        // Sideboard section
        if (sideboardItems.isNotEmpty) ...[
          const Divider(height: 32),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: Text(
              '📋 Sideboard (${sideboardItems.fold<int>(0, (sum, i) => sum + i.quantity)})',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            ),
          ),
          ...sideboardItems.map((item) => _buildItemTile(context, item)),
        ],
      ],
    );
  }

  Widget _buildItemTile(BuildContext context, LibraryItem item, {bool isCommander = false}) {
    return ListTile(
      leading: isCommander
          ? Icon(Icons.star, color: Theme.of(context).colorScheme.primary)
          : null,
      title: Text(item.cardName),
      subtitle: Text([
        if (item.condition != null) item.condition,
        if (item.isFoil) 'Foil',
        if (item.isSideboard) 'Sideboard',
        if (isCommander) 'Comandante',
      ].join(' · ')),
      trailing: Text('×${item.quantity}'),
      onTap: () => context.push('/collection/${item.id}'),
    );
  }
}

class _CommanderSection extends StatelessWidget {
  final LibraryItem? commanderItem;
  final String? commanderId;
  final VoidCallback onSelect;

  const _CommanderSection({
    required this.commanderItem,
    required this.commanderId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final hasCommander = commanderId != null && commanderItem != null;

    return Card(
      margin: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: InkWell(
        onTap: onSelect,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Commander image or placeholder
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: commanderItem?.imageUri != null
                    ? GestureDetector(
                        onLongPress: () => CardImageViewer.show(
                          context,
                          imageUri: commanderItem!.imageUri!,
                          cardName: commanderItem!.cardName,
                        ),
                        child: CachedNetworkImage(
                          imageUrl: commanderItem!.imageUri!,
                          width: 60,
                          height: 84,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(
                            width: 60,
                            height: 84,
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          ),
                          errorWidget: (_, __, ___) => Container(
                            width: 60,
                            height: 84,
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                            child: const Icon(Icons.person_outline),
                          ),
                        ),
                      )
                    : Container(
                        width: 60,
                        height: 84,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.person_add_outlined,
                          size: 32,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Comandante',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasCommander
                          ? commanderItem!.cardName
                          : 'Tocá para seleccionar',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    if (!hasCommander)
                      Text(
                        '__REDACTADO_AUTH__ para formato Commander',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.error,
                            ),
                      ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

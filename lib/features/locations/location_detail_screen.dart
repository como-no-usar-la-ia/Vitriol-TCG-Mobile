import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/extensions/context_extensions.dart';
import '../../models/deck.dart';
import '../../models/library.dart';
import '../../providers/deck_provider.dart';
import '../../providers/location_provider.dart';
import '../shared/widgets/error_snackbar.dart';
import 'widgets/location_form_sheet.dart';

class LocationDetailScreen extends ConsumerWidget {
  final String id;

  const LocationDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = ref
        .watch(locationNotifierProvider)
        .items
        .where((l) => l.id == id)
        .firstOrNull;

    if (location == null) {
      return Scaffold(
        appBar: AppBar(title: Text(context.l10n.labelContainer)),
        body: Center(child: Text(context.l10n.locationNotFound)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(location.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: context.l10n.actionEdit,
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => LocationFormSheet.edit(location: location),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: context.l10n.actionDelete,
            onPressed: () => _confirmDelete(context, ref, location),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header info
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          location.locationType.displayName,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
                        const Spacer(),
                        Text(
                          context.l10n.labelCardCount(location.itemCount),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    if (location.description != null &&
                        location.description!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        location.description!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              context.l10n.locationCardsInContainer,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _LocationItemsList(locationId: id),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref, Location location) async {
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
        if (context.mounted) context.pop();
      } catch (e) {
        if (context.mounted) showErrorSnackBar(context, e);
      }
    }
  }
}

class _LocationItemsList extends ConsumerStatefulWidget {
  final String locationId;

  const _LocationItemsList({required this.locationId});

  @override
  ConsumerState<_LocationItemsList> createState() => _LocationItemsListState();
}

class _LocationItemsListState extends ConsumerState<_LocationItemsList> {
  LibraryItemListResponse? _itemsData;
  List<Deck> _decks = [];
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
      final results = await Future.wait([
        ref.read(locationNotifierProvider.notifier).getLocationItems(widget.locationId),
        ref.read(deckNotifierProvider.notifier).getDecksForLocation(widget.locationId),
      ]);
      if (mounted) {
        setState(() {
          _itemsData = results[0] as LibraryItemListResponse;
          _decks = results[1] as List<Deck>;
        });
      }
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
            TextButton(onPressed: _loadItems, child: Text(context.l10n.actionRetry)),
          ],
        ),
      );
    }
    final items = _itemsData?.items ?? [];
    final hasDecks = _decks.isNotEmpty;
    final hasItems = items.isNotEmpty;

    if (!hasDecks && !hasItems) {
      return Center(
        child: Text(
          context.l10n.locationEmptyContainer,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
      children: [
        // Decks section
        if (hasDecks) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              context.l10n.locationDecksSection(_decks.length),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
          ..._decks.map((deck) => Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: Icon(
                    Icons.style_outlined,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  title: Text(deck.name),
                  subtitle: Text(context.l10n.labelCardCount(deck.cardCount)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/decks/${deck.id}'),
                ),
              )),
          if (hasItems) const SizedBox(height: 16),
        ],
        // Loose items section
        if (hasItems) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              context.l10n.locationLooseCardsSection(items.length),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
          ...items.map((item) => ListTile(
                title: Text(item.cardName),
                subtitle: Text([
                  if (item.condition != null) item.condition,
                  if (item.isFoil) context.l10n.labelFoil,
                ].join(' · ')),
                trailing: Text('×${item.quantity}'),
                onTap: () => context.push('/collection/${item.id}'),
              )),
        ],
      ],
    );
  }
}

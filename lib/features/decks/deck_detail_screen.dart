import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/deck.dart';
import '../../models/deck_card.dart';
import '../../providers/deck_provider.dart';
import '../../services/deck_service.dart';
import '../../services/game_service.dart';
import '../../services/search_service.dart';
import '../shared/widgets/error_snackbar.dart';
import '../shared/widgets/card_image_viewer.dart';
import 'widgets/deck_form_sheet.dart';
import 'widgets/proxy_pdf_sheet.dart';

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
            icon: const Icon(Icons.picture_as_pdf_outlined),
            tooltip: 'Generar proxies PDF',
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => ProxyPdfSheet(deck: deck),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            tooltip: 'Agregar carta',
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => _AddCardSheet(deck: deck),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            tooltip: 'Analizar',
            onPressed: () => context.push(
              '/decks/${deck.id}/analysis',
              extra: {
                'formatId': deck.formatId,
                'gameId': deck.gameId,
              },
            ),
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
          Expanded(child: _DeckCardsList(deckId: id)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.terrain),
        label: const Text('Tierras básicas'),
        onPressed: () => _showBasicLandsSheet(context, id),
      ),
    );
  }

  void _showBasicLandsSheet(BuildContext context, String deckId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => _BasicLandsSheet(deckId: deckId),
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

class _DeckCardsList extends ConsumerStatefulWidget {
  final String deckId;

  const _DeckCardsList({required this.deckId});

  @override
  ConsumerState<_DeckCardsList> createState() => _DeckCardsListState();
}

class _DeckCardsListState extends ConsumerState<_DeckCardsList> {
  List<DeckCard> _cards = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCards();
  }

  Future<void> _loadCards() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await ref
          .read(deckServiceProvider)
          .getDeckCards(widget.deckId, limit: 200);
      if (mounted) setState(() => _cards = data.items);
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
    final deck = _deck;
    if (_cards.isEmpty || deck == null) {
      showErrorSnackBar(context, Exception('No hay cartas en el mazo'));
      return;
    }

    // Sentinel con catalogItemId vacío para señalizar "quitar comandante"
    const removeSignal = '';

    final selectedId = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Seleccionar Comandante'),
        content: SizedBox(
          width: double.maxFinite,
          height: 400,
          child: ListView.builder(
            itemCount: _cards.length,
            itemBuilder: (context, i) {
              final card = _cards[i];
              final isCurrentCommander = deck.commanderId == card.catalogItemId;
              return ListTile(
                leading: card.imageUri != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: CachedNetworkImage(
                          imageUrl: card.imageUri!,
                          width: 40,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(
                            width: 40,
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest,
                          ),
                          errorWidget: (_, __, ___) =>
                              const Icon(Icons.image_not_supported),
                        ),
                      )
                    : null,
                title: Text(card.cardName),
                subtitle: Text('×${card.quantity}'),
                trailing: isCurrentCommander
                    ? Icon(Icons.star,
                        color: Theme.of(context).colorScheme.primary)
                    : null,
                selected: isCurrentCommander,
                onTap: () => Navigator.of(ctx).pop(card.catalogItemId),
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
              onPressed: () => Navigator.of(ctx).pop(removeSignal),
              child: const Text('Quitar comandante'),
            ),
        ],
      ),
    );

    if (selectedId != null && mounted) {
      try {
        final newCommanderId = selectedId.isEmpty ? null : selectedId;
        final commanderCard = newCommanderId != null
            ? _cards
                .where((c) => c.catalogItemId == newCommanderId)
                .firstOrNull
            : null;
        await ref.read(deckNotifierProvider.notifier).update(
              widget.deckId,
              UpdateDeckRequest(commanderId: newCommanderId),
            );
        if (mounted) {
          showSuccessSnackBar(
            context,
            newCommanderId == null
                ? '✓ Comandante removido'
                : '✓ ${commanderCard?.cardName ?? ''} es tu comandante',
          );
        }
      } catch (e) {
        if (mounted) showErrorSnackBar(context, e);
      }
    }
  }

  Future<void> _decrementOrDelete(DeckCard card) async {
    if (card.quantity > 1) {
      // Reducir cantidad en 1 via PATCH
      try {
        final updated = await ref.read(deckServiceProvider).updateDeckCard(
              widget.deckId,
              card.id,
              DeckCardUpdateRequest(quantity: card.quantity - 1),
            );
        if (mounted) {
          setState(() {
            final idx = _cards.indexWhere((c) => c.id == card.id);
            if (idx != -1) _cards[idx] = updated;
          });
        }
      } catch (e) {
        if (mounted) showErrorSnackBar(context, e);
      }
      return;
    }

    // quantity == 1 → confirmar borrado
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Quitar carta'),
        content: Text('¿Quitar "${card.cardName}" del mazo?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(ctx).colorScheme.error),
            child: const Text('Quitar'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      try {
        await ref
            .read(deckServiceProvider)
            .deleteDeckCard(widget.deckId, card.id);
        if (mounted) {
          setState(() => _cards.removeWhere((c) => c.id == card.id));
          showSuccessSnackBar(context, '✓ ${card.cardName} quitada del mazo');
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
            TextButton(
                onPressed: _loadCards, child: const Text('Reintentar')),
          ],
        ),
      );
    }

    final deck = _deck;
    final mainDeck = _cards.where((c) => !c.isSideboard).toList();
    final sideboard = _cards.where((c) => c.isSideboard).toList();
    final commanderCard = deck != null
        ? _cards
            .where((c) => c.catalogItemId == deck.commanderId)
            .firstOrNull
        : null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
      children: [
        // Sección Comandante
        if (deck?.formatId != null) ...[
          _CommanderSection(
            commanderCard: commanderCard,
            commanderId: deck?.commanderId,
            onSelect: _selectCommander,
          ),
        ],

        // Empty state
        if (_cards.isEmpty)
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

        // Main deck
        if (mainDeck.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
            child: Text(
              'Main Deck (${mainDeck.fold<int>(0, (s, c) => s + c.quantity)})',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
          ...mainDeck.map(
            (card) => _buildDeckCardTile(
              context,
              card,
              isCommander:
                  deck != null && card.catalogItemId == deck.commanderId,
            ),
          ),
        ],

        // Sideboard
        if (sideboard.isNotEmpty) ...[
          const Divider(height: 32),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: Text(
              '📋 Sideboard (${sideboard.fold<int>(0, (s, c) => s + c.quantity)})',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            ),
          ),
          ...sideboard.map((card) => _buildDeckCardTile(context, card)),
        ],
      ],
    );
  }

  Widget _buildDeckCardTile(BuildContext context, DeckCard card,
      {bool isCommander = false}) {
    final missingCount = card.quantity - card.ownedCount;
    final subtitleParts = <String>[];
    if (card.ownedCount < card.quantity) {
      subtitleParts.add('Tenés ${card.ownedCount}/${card.quantity}');
    }
    if (card.proxyCount > 0) {
      subtitleParts.add('${card.proxyCount} proxy');
    }
    if (isCommander) subtitleParts.add('Comandante');

    Widget thumbnail;
    final imageUrl = card.proxyImageUri ?? card.imageUri;
    if (imageUrl != null) {
      thumbnail = GestureDetector(
        onTap: () => CardImageViewer.show(
          context,
          imageUri: imageUrl,
          cardName: card.cardName,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            width: 40,
            height: 56,
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(
              width: 40,
              height: 56,
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            errorWidget: (_, __, ___) => Container(
              width: 40,
              height: 56,
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: const Icon(Icons.image_not_supported, size: 20),
            ),
          ),
        ),
      );
    } else {
      thumbnail = Container(
        width: 40,
        height: 56,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Icon(Icons.style_outlined, size: 20),
      );
    }

    return ListTile(
      leading: Stack(
        clipBehavior: Clip.none,
        children: [
          thumbnail,
          if (isCommander)
            Positioned(
              top: -4,
              right: -4,
              child: Icon(Icons.star,
                  size: 16,
                  color: Theme.of(context).colorScheme.primary),
            ),
          if (missingCount > 0)
            Positioned(
              bottom: -4,
              right: -4,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '-$missingCount',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                ),
              ),
            ),
        ],
      ),
      title: Text(card.cardName),
      subtitle: subtitleParts.isNotEmpty
          ? Text(subtitleParts.join(' · '))
          : null,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('×${card.quantity}',
              style: Theme.of(context).textTheme.bodyMedium),
          IconButton(
            icon: const Icon(Icons.remove_circle_outline, size: 20),
            onPressed: () => _decrementOrDelete(card),
            tooltip: 'Quitar carta',
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

// ===========================================================================
// Add Card Sheet — búsqueda y agregado de cartas al mazo
// ===========================================================================

class _AddCardSheet extends ConsumerStatefulWidget {
  final Deck deck;

  const _AddCardSheet({required this.deck});

  @override
  ConsumerState<_AddCardSheet> createState() => _AddCardSheetState();
}

class _AddCardSheetState extends ConsumerState<_AddCardSheet> {
  final _controller = TextEditingController();
  List<dynamic> _results = []; // CardSearchResult
  bool _searching = false;
  String? _selectedName;
  List<dynamic> _versions = []; // CardVersion
  bool _loadingVersions = false;
  bool _adding = false;
  // Legalidad de la carta seleccionada: format_code → status
  Map<String, String> _legalities = {};
  // Código del formato del mazo, resuelto desde formatId
  String? _deckFormatCode;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search(String query) async {
    if (query.trim().length < 2) {
      setState(() { _results = []; _selectedName = null; _versions = []; _legalities = {}; });
      return;
    }
    setState(() => _searching = true);
    try {
      final results = await ref.read(searchServiceProvider).getCardNames(query.trim(), limit: 8);
      if (mounted) setState(() => _results = results);
    } catch (_) {
      // ignore
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  Future<void> _selectName(String name) async {
    setState(() {
      _selectedName = name;
      _loadingVersions = true;
      _versions = [];
      _legalities = {};
    });

    // Resolver formato del mazo si aún no lo tenemos
    if (_deckFormatCode == null && widget.deck.formatId != null) {
      try {
        final formats = await ref
            .read(gameServiceProvider)
            .getFormats(widget.deck.gameId);
        final matched = formats.where((f) => f.id == widget.deck.formatId).firstOrNull;
        if (mounted && matched != null) {
          _deckFormatCode = matched.code;
        }
      } catch (_) {
        // Si falla, no mostramos badge de formato
      }
    }

    try {
      final futures = await Future.wait([
        ref.read(searchServiceProvider).getCardVersions(name),
        ref.read(deckServiceProvider).getCardLegality('mtg', name),
      ]);
      if (mounted) {
        setState(() {
          _versions = futures[0] as List<dynamic>;
          _legalities = futures[1] as Map<String, String>;
        });
      }
    } catch (_) {
      // ignore
    } finally {
      if (mounted) setState(() => _loadingVersions = false);
    }
  }

  Future<void> _addVersion(dynamic version, int qty) async {
    setState(() => _adding = true);
    try {
      await ref.read(deckServiceProvider).addDeckCard(
            widget.deck.id,
            DeckCardCreateRequest(
              catalogItemId: version.id as String,
              quantity: qty,
            ),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      showSuccessSnackBar(
          context, '✓ ${_selectedName ?? ''} ×$qty agregada al mazo');
    } catch (e) {
      if (mounted) {
        setState(() => _adding = false);
        showErrorSnackBar(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Agregar carta al mazo', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),

          // Campo de búsqueda
          TextField(
            controller: _controller,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Nombre de la carta...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searching
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox(width: 16, height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2)),
                    )
                  : _controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _controller.clear();
                            setState(() { _results = []; _selectedName = null; _versions = []; _legalities = {}; });
                          },
                        )
                      : null,
              border: const OutlineInputBorder(),
            ),
            onChanged: _search,
          ),
          const SizedBox(height: 8),

          // Resultados de nombres
          if (_selectedName == null && _results.isNotEmpty)
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 250),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _results.length,
                itemBuilder: (_, i) {
                  final r = _results[i];
                  return ListTile(
                    dense: true,
                    title: Text(r.name as String),
                    subtitle: Text('${r.printCount} versiones'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _selectName(r.name as String),
                  );
                },
              ),
            ),

          // Versiones del nombre seleccionado
          if (_selectedName != null) ...[
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => setState(() {
                    _selectedName = null;
                    _versions = [];
                    _legalities = {};
                  }),
                ),
                Expanded(
                  child: Text(
                    _selectedName!,
                    style: Theme.of(context).textTheme.titleSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            if (_loadingVersions)
              const Center(child: CircularProgressIndicator())
            else
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 280),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _versions.length,
                  itemBuilder: (_, i) {
                    final v = _versions[i];
                    return ListTile(
                      dense: true,
                      leading: v.imageUri != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(3),
                              child: CachedNetworkImage(
                                imageUrl: v.imageUri as String,
                                width: 30,
                                height: 42,
                                fit: BoxFit.cover,
                                placeholder: (_, __) => Container(
                                  width: 30, height: 42,
                                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                                ),
                                errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported, size: 16),
                              ),
                            )
                          : null,
                      title: Text('${v.setCode?.toUpperCase() ?? ''} #${v.collectorNumber ?? ''}'),
                      subtitle: v.rarity != null ? Text(v.rarity as String) : null,
                      trailing: _adding
                          ? const SizedBox(width: 20, height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (_deckFormatCode != null &&
                                    _legalities[_deckFormatCode] != null &&
                                    _legalities[_deckFormatCode] != 'legal')
                                  Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: _LegalityBadge(
                                      status: _legalities[_deckFormatCode]!,
                                    ),
                                  ),
                                const Icon(Icons.add_circle_outline),
                              ],
                            ),
                      onTap: _adding ? null : () => _showQtyDialog(v),
                    );
                  },
                ),
              ),
          ],
        ],
      ),
    );
  }

  Future<void> _showQtyDialog(dynamic version) async {
    var qty = 1;
    final confirmed = await showDialog<int>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          title: Text(_selectedName ?? 'Cantidad'),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                onPressed: qty > 1 ? () => setDlgState(() => qty--) : null,
              ),
              Text('$qty', style: Theme.of(ctx).textTheme.headlineMedium),
              IconButton(
                icon: const Icon(Icons.add_circle_outline),
                onPressed: () => setDlgState(() => qty++),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancelar')),
            FilledButton(onPressed: () => Navigator.of(ctx).pop(qty), child: const Text('Agregar')),
          ],
        ),
      ),
    );
    if (confirmed != null && confirmed > 0) {
      await _addVersion(version, confirmed);
    }
  }
}

// ===========================================================================
// Legality Badge — muestra estado de legalidad de una carta en un formato
// ===========================================================================

class _LegalityBadge extends StatelessWidget {
  final String status;

  const _LegalityBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final (color, label) = switch (status) {
      'banned' => (Colors.red, 'BANEADA'),
      'restricted' => (Colors.orange, 'RESTRINGIDA'),
      _ => (Colors.transparent, ''),
    };

    if (color == Colors.transparent) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// ===========================================================================
// Basic Lands Sheet
// ===========================================================================

const _basicLands = [
  ('Plains', 'Llanura', '🏔️'),
  ('Island', 'Isla', '🌊'),
  ('Swamp', 'Pantano', '🌿'),
  ('Mountain', 'Montaña', '🌋'),
  ('Forest', 'Bosque', '🌲'),
];

class _BasicLandsSheet extends ConsumerStatefulWidget {
  final String deckId;

  const _BasicLandsSheet({required this.deckId});

  @override
  ConsumerState<_BasicLandsSheet> createState() => _BasicLandsSheetState();
}

class _BasicLandsSheetState extends ConsumerState<_BasicLandsSheet> {
  // Tierras ya existentes en el mazo (cargadas al abrir)
  final _existing = List<int>.filled(_basicLands.length, 0);
  // Cantidad ADICIONAL a agregar
  final _counts = List<int>.filled(_basicLands.length, 0);
  bool _loadingExisting = true;
  bool _saving = false;

  int get _total => _counts.fold(0, (a, b) => a + b);

  @override
  void initState() {
    super.initState();
    _loadExisting();
  }

  Future<void> _loadExisting() async {
    try {
      final data = await ref
          .read(deckServiceProvider)
          .getDeckCards(widget.deckId, limit: 200);
      if (!mounted) return;
      for (var i = 0; i < _basicLands.length; i++) {
        final name = _basicLands[i].$1;
        _existing[i] = data.items
            .where((card) => card.cardName == name)
            .fold(0, (sum, card) => sum + card.quantity);
      }
    } catch (_) {
      // Si falla la carga, los contadores arrancan en 0
    } finally {
      if (mounted) setState(() => _loadingExisting = false);
    }
  }

  Future<void> _confirm() async {
    final toAdd = <(String name, int qty)>[];
    for (var i = 0; i < _basicLands.length; i++) {
      if (_counts[i] > 0) toAdd.add((_basicLands[i].$1, _counts[i]));
    }
    if (toAdd.isEmpty) return;

    setState(() => _saving = true);

    final searchService = ref.read(searchServiceProvider);
    final deckService = ref.read(deckServiceProvider);
    var added = 0;
    final errors = <String>[];

    for (final (name, qty) in toAdd) {
      try {
        final versions = await searchService.getCardVersions(name);
        if (versions.isEmpty) {
          errors.add(name);
          continue;
        }
        await deckService.addDeckCard(
          widget.deckId,
          DeckCardCreateRequest(
            catalogItemId: versions.first.id as String? ?? '',
            quantity: qty,
          ),
        );
        added += qty;
      } catch (_) {
        errors.add(name);
      }
    }

    if (!mounted) return;
    setState(() => _saving = false);
    Navigator.of(context).pop();

    if (errors.isEmpty) {
      showSuccessSnackBar(context, '✓ $added tierras agregadas al mazo');
    } else {
      showErrorSnackBar(
        context,
        Exception('Agregadas $added tierras. Errores: ${errors.join(', ')}'),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Agregar tierras básicas',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            'Usá +/- para agregar más. Para elegir el arte, escaneá la carta.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 16),
          if (_loadingExisting)
            const Center(child: CircularProgressIndicator())
          else ...[
            for (var i = 0; i < _basicLands.length; i++) ...[
              _LandCounter(
                emoji: _basicLands[i].$3,
                name: _basicLands[i].$2,
                existing: _existing[i],
                count: _counts[i],
                onChanged: (v) => setState(() => _counts[i] = v),
              ),
              if (i < _basicLands.length - 1) const Divider(height: 8),
            ],
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _saving || _total == 0 || _loadingExisting ? null : _confirm,
              child: _saving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_total == 0
                      ? 'Elegí cuántas agregar'
                      : 'Agregar $_total tierras'),
            ),
          ),
        ],
      ),
    );
  }
}

class _LandCounter extends StatelessWidget {
  final String emoji;
  final String name;
  final int existing;
  final int count;
  final ValueChanged<int> onChanged;

  const _LandCounter({
    required this.emoji,
    required this.name,
    required this.existing,
    required this.count,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: Theme.of(context).textTheme.bodyLarge),
                if (existing > 0)
                  Text(
                    'En el mazo: $existing',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: count > 0 ? () => onChanged(count - 1) : null,
          ),
          SizedBox(
            width: 32,
            child: Text(
              '$count',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => onChanged(count + 1),
          ),
        ],
      ),
    );
  }
}

class _CommanderSection extends StatelessWidget {
  final DeckCard? commanderCard;
  final String? commanderId;
  final VoidCallback onSelect;

  const _CommanderSection({
    required this.commanderCard,
    required this.commanderId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final hasCommander = commanderId != null && commanderCard != null;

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
                child: commanderCard?.imageUri != null
                    ? GestureDetector(
                        onLongPress: () => CardImageViewer.show(
                          context,
                          imageUri: commanderCard!.imageUri!,
                          cardName: commanderCard!.cardName,
                        ),
                        child: CachedNetworkImage(
                          imageUrl: commanderCard!.imageUri!,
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
                          ? commanderCard!.cardName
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

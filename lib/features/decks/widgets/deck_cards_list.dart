import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/deck.dart';
import '../../../models/deck_card.dart';
import '../../../providers/deck_provider.dart';
import '../../shared/widgets/error_snackbar.dart';
import '../../shared/widgets/card_image_viewer.dart';
import 'commander_section.dart';

class DeckCardsList extends ConsumerStatefulWidget {
  final String deckId;

  const DeckCardsList({super.key, required this.deckId});

  @override
  ConsumerState<DeckCardsList> createState() => _DeckCardsListState();
}

class _DeckCardsListState extends ConsumerState<DeckCardsList> {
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
          .read(deckNotifierProvider.notifier)
          .loadDeckCards(widget.deckId, limit: 200);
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
      try {
        final updated = await ref.read(deckNotifierProvider.notifier).updateDeckCard(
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
            .read(deckNotifierProvider.notifier)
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
        if (deck?.formatId != null) ...[
          CommanderSection(
            commanderCard: commanderCard,
            commanderId: deck?.commanderId,
            onSelect: _selectCommander,
          ),
        ],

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

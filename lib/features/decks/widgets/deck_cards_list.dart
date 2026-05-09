import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../../../models/deck.dart';
import '../../../models/deck_analysis.dart';
import '../../../models/deck_card.dart';
import '../../../providers/deck_provider.dart';
import '../../../providers/game_provider.dart';
import '../../shared/widgets/error_snackbar.dart';
import '../../shared/widgets/card_image_viewer.dart';
import 'analysis_tab.dart' show ManaCurveChart;
import 'commander_section.dart';

/// Sección de la lista a mostrar dentro del tab correspondiente.
enum DeckCardsSection { main, sideboard, commander }

/// Categoría de tipo para agrupar cartas en el main deck.
enum _CardTypeGroup { creature, land, spell, other }

_CardTypeGroup _groupFromTypeLine(String? typeLine, List<String> cardTypes) {
  if (typeLine == null) return _CardTypeGroup.other;
  final t = typeLine.toLowerCase();

  // Tierras: cubre MTG ("land") y posibles juegos en español ("tierra")
  if (t.contains('land') || t.contains('tierra')) return _CardTypeGroup.land;

  // Primer tipo del config = análogo de criatura (convención de orden del API)
  if (cardTypes.isNotEmpty && t.contains(cardTypes.first.toLowerCase())) {
    return _CardTypeGroup.creature;
  }

  // Tipos restantes del config = hechizos/no-criatura
  for (final type in cardTypes.skip(1)) {
    if (t.contains(type.toLowerCase())) return _CardTypeGroup.spell;
  }

  // Fallback MTG para cartas cuyo tipo no aparece en cardTypes
  if (t.contains('creature')) return _CardTypeGroup.creature;
  if (t.contains('instant') ||
      t.contains('sorcery') ||
      t.contains('enchantment') ||
      t.contains('artifact') ||
      t.contains('planeswalker') ||
      t.contains('battle')) {
    return _CardTypeGroup.spell;
  }

  return _CardTypeGroup.other;
}

const _groupOrder = [
  _CardTypeGroup.creature,
  _CardTypeGroup.spell,
  _CardTypeGroup.land,
  _CardTypeGroup.other,
];

String _groupLabel(BuildContext context, _CardTypeGroup g) => switch (g) {
  _CardTypeGroup.creature => context.l10n.labelTypeCreatures,
  _CardTypeGroup.spell => context.l10n.labelTypeSpells,
  _CardTypeGroup.land => context.l10n.labelTypeLands,
  _CardTypeGroup.other => context.l10n.labelTypeOther,
};

class DeckCardsList extends ConsumerStatefulWidget {
  final String deckId;
  final DeckCardsSection section;
  final DeckAnalysis? analysis;
  final VoidCallback? onCardAdded;

  const DeckCardsList({
    super.key,
    required this.deckId,
    this.section = DeckCardsSection.main,
    this.analysis,
    this.onCardAdded,
  });

  @override
  ConsumerState<DeckCardsList> createState() => _DeckCardsListState();
}

class _DeckCardsListState extends ConsumerState<DeckCardsList>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;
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
      showErrorSnackBar(context, Exception(context.l10n.msgNoCardsInDeck));
      return;
    }

    const removeSignal = '';

    final selectedId = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.actionSelectCommander),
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
            child: Text(context.l10n.actionCancel),
          ),
          if (deck.commanderId != null)
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(removeSignal),
              child: Text(context.l10n.actionRemoveCommander),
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
                ? context.l10n.msgCommanderRemoved
                : context.l10n.msgCommanderSet(commanderCard?.cardName ?? ''),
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
        title: Text(context.l10n.actionRemoveCard),
        content: Text(context.l10n.msgRemoveCardConfirm(card.cardName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(ctx).colorScheme.error),
            child: Text(context.l10n.actionRemove),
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
          showSuccessSnackBar(context, context.l10n.msgCardRemovedFromDeck(card.cardName));
        }
      } catch (e) {
        if (mounted) showErrorSnackBar(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // __REDACTADO_AUTH__ por AutomaticKeepAliveClientMixin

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
                onPressed: _loadCards, child: Text(context.l10n.actionRetry)),
          ],
        ),
      );
    }

    final deck = _deck;
    final cardTypes = deck != null
        ? (ref.watch(gameConfigProvider(deck.gameId)).valueOrNull?.cardTypes ??
            const <String>[])
        : const <String>[];

    return switch (widget.section) {
      DeckCardsSection.main      => _buildMainSection(context, cardTypes),
      DeckCardsSection.sideboard => _buildSideboardSection(context),
      DeckCardsSection.commander => _buildCommanderSection(context),
    };
  }

  Widget _buildMainSection(BuildContext context, List<String> cardTypes) {
    final deck = _deck;
    final mainDeck = _cards.where((c) => !c.isSideboard).toList();
    if (mainDeck.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            context.l10n.msgNoCardsInMain,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ),
      );
    }

    // Agrupar por tipo usando type_line
    final groups = <_CardTypeGroup, List<DeckCard>>{};
    for (final card in mainDeck) {
      final group = _groupFromTypeLine(card.typeLine, cardTypes);
      groups.putIfAbsent(group, () => []).add(card);
    }

    final items = <Widget>[];
    for (final groupKey in _groupOrder) {
      final groupCards = groups[groupKey];
      if (groupCards == null || groupCards.isEmpty) continue;

      final totalQty = groupCards.fold(0, (sum, c) => sum + c.quantity);
      items.add(_buildGroupHeader(context, _groupLabel(context, groupKey), totalQty));

      for (final card in groupCards) {
        items.add(_buildDeckCardTile(
          context,
          card,
          isCommander: deck != null && card.catalogItemId == deck.commanderId,
        ));
      }
    }

    // Mana curve compacta al final del scroll (si hay datos de análisis)
    if (widget.analysis != null && widget.analysis!.manaCurve.isNotEmpty) {
      items.add(_buildManaCurveSection(context, widget.analysis!));
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(0, 4, 0, 16),
      children: items,
    );
  }

  Widget _buildGroupHeader(BuildContext context, String label, int totalQty) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: Row(
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: VitrioleColors.textSecondary,
                  letterSpacing: 0.8,
                ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(
              color: VitrioleColors.surfaceOverlay,
              borderRadius: BorderRadius.circular(VitrioleRadius.chip),
              border: Border.all(color: VitrioleColors.borderDim),
            ),
            child: Text(
              '$totalQty',
              style: TextStyle(
                fontSize: 11,
                fontFamily: VitrioleFont.mono,
                color: VitrioleColors.vitriolPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildManaCurveSection(BuildContext context, DeckAnalysis analysis) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: VitrioleColors.surfaceBase,
        borderRadius: BorderRadius.circular(VitrioleRadius.card),
        border: Border.all(color: VitrioleColors.borderDim),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                context.l10n.deckManaCurveLabel,
                style: TextStyle(
                  fontSize: 10,
                  fontFamily: VitrioleFont.mono,
                  color: VitrioleColors.textSecondary,
                  letterSpacing: 1.2,
                ),
              ),
              const Spacer(),
              Text(
                context.l10n.deckCmcAvg(analysis.averageCmc.toStringAsFixed(1)),
                style: TextStyle(
                  fontSize: 10,
                  fontFamily: VitrioleFont.mono,
                  color: VitrioleColors.vitriolDim,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 100,
            child: ManaCurveChart(manaCurve: analysis.manaCurve),
          ),
        ],
      ),
    );
  }

  Widget _buildSideboardSection(BuildContext context) {
    final sideboard = _cards.where((c) => c.isSideboard).toList();
    if (sideboard.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            context.l10n.msgSideboardEmpty,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
      children: sideboard
          .map((card) => _buildDeckCardTile(context, card))
          .toList(),
    );
  }

  Widget _buildCommanderSection(BuildContext context) {
    final deck = _deck;
    final commanderCard = deck != null
        ? _cards.where((c) => c.catalogItemId == deck.commanderId).firstOrNull
        : null;
    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
      children: [
        CommanderSection(
          commanderCard: commanderCard,
          commanderId: deck?.commanderId,
          onSelect: _selectCommander,
        ),
      ],
    );
  }

  Widget _buildDeckCardTile(BuildContext context, DeckCard card,
      {bool isCommander = false}) {
    final missingCount = card.quantity - card.ownedCount;
    final subtitleParts = <String>[];
    if (card.ownedCount < card.quantity) {
      subtitleParts.add(context.l10n.labelOwnedCount(card.ownedCount, card.quantity));
    }
    if (card.proxyCount > 0) {
      subtitleParts.add(context.l10n.labelProxyCount(card.proxyCount));
    }
    if (isCommander) subtitleParts.add(context.l10n.deckCommander);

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
            tooltip: context.l10n.actionRemoveCard,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

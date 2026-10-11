import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/extensions/context_extensions.dart';
import '../../models/deck.dart';
import '../../models/deck_analysis.dart';
import '../../providers/deck_provider.dart';
import '../../providers/game_provider.dart';
import '../shared/widgets/error_snackbar.dart';
import 'widgets/basic_lands_sheet.dart';
import 'widgets/deck_cards_list.dart';
import 'widgets/deck_form_sheet.dart';
import 'widgets/deck_search_panel.dart';
import 'widgets/deck_stats_header.dart';
import 'widgets/proxy_pdf_sheet.dart';

class DeckDetailScreen extends ConsumerStatefulWidget {
  final String id;

  const DeckDetailScreen({super.key, required this.id});

  @override
  ConsumerState<DeckDetailScreen> createState() => _DeckDetailScreenState();
}

class _DeckDetailScreenState extends ConsumerState<DeckDetailScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  DeckAnalysis? _analysis;
  bool _searchExpanded = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 1, vsync: this);
    _loadAnalysis();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadAnalysis() async {
    try {
      final analysis = await ref
          .read(deckNotifierProvider.notifier)
          .analyzeDeck(widget.id);
      if (mounted) setState(() => _analysis = analysis);
    } catch (e) {
      // La mana curve es opcional — silenciar error sin bloquear la pantalla
      debugPrint('[DeckDetail] Error cargando análisis: $e');
    }
  }

  Deck? get _deck => ref
      .watch(deckNotifierProvider)
      .items
      .where((d) => d.id == widget.id)
      .firstOrNull;

  @override
  Widget build(BuildContext context) {
    final deck = _deck;

    if (deck == null) {
      return Scaffold(
        appBar: AppBar(title: Text(context.l10n.navDeck)),
        body: Center(child: Text(context.l10n.msgDeckNotFound)),
      );
    }

    final config = ref.watch(gameConfigProvider(deck.gameId)).valueOrNull;
    final hasSideboard = config?.hasSideboard ?? false;
    final hasCommander = config?.hasCommander ?? false;
    final newTabCount = 1 + (hasSideboard ? 1 : 0) + (hasCommander ? 1 : 0);
    if (newTabCount != _tabController.length) {
      // No disponer acá: TabBar/TabBarView siguen suscriptos al controller
      // viejo hasta su didUpdateWidget. Disponerlo en post-frame evita el
      // "used after being disposed" en el removeListener de ese detach.
      final oldController = _tabController;
      WidgetsBinding.instance.addPostFrameCallback((_) => oldController.dispose());
      _tabController = TabController(
        length: newTabCount,
        initialIndex: _tabController.index.clamp(0, newTabCount - 1),
        vsync: this,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: _EditableTitle(deck: deck),
        actions: [
          if (config?.basicLands.isNotEmpty ?? false)
            IconButton(
              icon: const Icon(Icons.terrain_outlined),
              tooltip: context.l10n.navBasicLands,
              onPressed: () => _showBasicLandsSheet(context, widget.id),
            ),
          IconButton(
            icon: const Icon(Icons.picture_as_pdf_outlined),
            tooltip: context.l10n.navGenerateProxyPdf,
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => ProxyPdfSheet(deck: deck),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: context.l10n.actionEdit,
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => DeckFormSheet.edit(deck: deck),
            ),
          ),
          PopupMenuButton<_DeckAction>(
            icon: const Icon(Icons.more_vert),
            onSelected: (action) => _handleAction(context, action, deck),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _DeckAction.archive,
                child: Row(
                  children: [
                    Icon(
                      deck.isArchived
                          ? Icons.unarchive_outlined
                          : Icons.archive_outlined,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(deck.isArchived ? context.l10n.actionUnarchive : context.l10n.actionArchive),
                  ],
                ),
              ),
              PopupMenuItem(
                value: _DeckAction.delete,
                child: Row(
                  children: [
                    const Icon(Icons.delete_outline, size: 20),
                    const SizedBox(width: 8),
                    Text(context.l10n.actionDelete),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Zona superior (60%): mazo actual ─────────────────────────────
          Expanded(
            flex: 6,
            child: Column(
              children: [
                DeckStatsHeader(
                  deckId: widget.id,
                  deck: deck,
                  analysis: _analysis,
                ),
                TabBar(
                  controller: _tabController,
                  tabs: [
                    Tab(text: context.l10n.deckTabMain),
                    if (hasSideboard) Tab(text: context.l10n.deckTabSide),
                    if (hasCommander) Tab(text: context.l10n.deckTabCommander),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      DeckCardsList(
                        deckId: widget.id,
                        section: DeckCardsSection.main,
                        analysis: _analysis,
                        onCardAdded: _refreshAnalysis,
                      ),
                      if (hasSideboard)
                        DeckCardsList(
                          deckId: widget.id,
                          section: DeckCardsSection.sideboard,
                          onCardAdded: _refreshAnalysis,
                        ),
                      if (hasCommander)
                        DeckCardsList(
                          deckId: widget.id,
                          section: DeckCardsSection.commander,
                          onCardAdded: _refreshAnalysis,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Zona inferior: buscador integrado ────────────────────────────
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            // Expandido: 40% de la altura de pantalla; colapsado: barra mínima
            height: _searchExpanded
                ? MediaQuery.sizeOf(context).height * 0.40
                : 56.0,
            child: DeckSearchPanel(
              deck: deck,
              isExpanded: _searchExpanded,
              onExpansionChanged: (expanded) =>
                  setState(() => _searchExpanded = expanded),
              onCardAdded: _refreshAnalysis,
            ),
          ),
        ],
      ),
    );
  }

  void _showBasicLandsSheet(BuildContext context, String deckId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => BasicLandsSheet(deckId: deckId),
    );
  }

  Future<void> _refreshAnalysis() async {
    try {
      final analysis = await ref
          .read(deckNotifierProvider.notifier)
          .analyzeDeck(widget.id);
      if (mounted) setState(() => _analysis = analysis);
    } catch (e) {
      debugPrint('[DeckDetail] Error refrescando análisis: $e');
    }
  }

  Future<void> _handleAction(
      BuildContext context, _DeckAction action, Deck deck) async {
    switch (action) {
      case _DeckAction.archive:
        await _toggleArchive(context, deck);
      case _DeckAction.delete:
        await _confirmDelete(context, deck);
    }
  }

  Future<void> _toggleArchive(BuildContext context, Deck deck) async {
    try {
      await ref
          .read(deckNotifierProvider.notifier)
          .update(deck.id, UpdateDeckRequest(isArchived: !deck.isArchived));
      if (context.mounted) {
        showSuccessSnackBar(
          context,
          deck.isArchived ? context.l10n.msgDeckUnarchived : context.l10n.msgDeckArchived,
        );
      }
    } catch (e) {
      if (context.mounted) showErrorSnackBar(context, e);
    }
  }

  Future<void> _confirmDelete(BuildContext context, Deck deck) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.msgDeleteDeckTitle),
        content: Text(
            ctx.l10n.msgDeleteDeckConfirm(deck.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(ctx.l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(ctx).colorScheme.error),
            child: Text(ctx.l10n.actionDelete),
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

enum _DeckAction { archive, delete }

// ── Título editable inline ──────────────────────────────────────────────────

class _EditableTitle extends ConsumerStatefulWidget {
  final Deck deck;

  const _EditableTitle({required this.deck});

  @override
  ConsumerState<_EditableTitle> createState() => _EditableTitleState();
}

class _EditableTitleState extends ConsumerState<_EditableTitle> {
  bool _editing = false;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.deck.name);
  }

  @override
  void didUpdateWidget(_EditableTitle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_editing && oldWidget.deck.name != widget.deck.name) {
      _controller.text = widget.deck.name;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final newName = _controller.text.trim();
    if (newName.isEmpty || newName == widget.deck.name) {
      setState(() => _editing = false);
      return;
    }
    try {
      await ref
          .read(deckNotifierProvider.notifier)
          .update(widget.deck.id, UpdateDeckRequest(name: newName));
    } catch (e) {
      _controller.text = widget.deck.name;
    } finally {
      if (mounted) setState(() => _editing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_editing) {
      return TextField(
        controller: _controller,
        autofocus: true,
        style: Theme.of(context).textTheme.titleLarge,
        decoration: const InputDecoration(
          isDense: true,
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        onSubmitted: (_) => _save(),
        onTapOutside: (_) => _save(),
      );
    }

    return GestureDetector(
      onTap: () => setState(() {
        _editing = true;
        _controller.text = widget.deck.name;
      }),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              widget.deck.name,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            Icons.edit_outlined,
            size: 14,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

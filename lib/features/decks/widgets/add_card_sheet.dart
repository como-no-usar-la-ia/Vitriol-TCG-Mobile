import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../models/deck.dart';
import '../../../models/deck_card.dart';
import '../../../providers/deck_provider.dart';
import '../../../providers/game_provider.dart';
import '../../../providers/search_provider.dart';
import '../../shared/widgets/error_snackbar.dart';
import 'legality_badge.dart';

class AddCardSheet extends ConsumerStatefulWidget {
  final Deck deck;

  const AddCardSheet({super.key, required this.deck});

  @override
  ConsumerState<AddCardSheet> createState() => _AddCardSheetState();
}

class _AddCardSheetState extends ConsumerState<AddCardSheet> {
  final _controller = TextEditingController();
  List<dynamic> _results = [];
  bool _searching = false;
  String? _selectedName;
  List<dynamic> _versions = [];
  bool _loadingVersions = false;
  bool _adding = false;
  Map<String, String> _legalities = {};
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
      final results = await ref.read(searchNotifierProvider.notifier).getCardNames(query.trim(), limit: 8);
      if (mounted) setState(() => _results = results);
    } catch (e) {
      debugPrint('[AddCard] Error buscando cartas: $e');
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

    if (_deckFormatCode == null && widget.deck.formatId != null) {
      try {
        final formats = await ref
            .read(gameNotifierProvider)
            .loadFormats(widget.deck.gameId);
        final matched = formats.where((f) => f.id == widget.deck.formatId).firstOrNull;
        if (mounted && matched != null) {
          _deckFormatCode = matched.code;
        }
      } catch (e) {
        debugPrint('[AddCard] Error resolviendo formato: $e');
      }
    }

    try {
      final futures = await Future.wait([
        ref.read(searchNotifierProvider.notifier).getCardVersions(name),
        ref.read(deckNotifierProvider.notifier).getCardLegality(widget.deck.gameCode ?? widget.deck.gameId, name),
      ]);
      if (mounted) {
        setState(() {
          _versions = futures[0] as List<dynamic>;
          _legalities = futures[1] as Map<String, String>;
        });
      }
    } catch (e) {
      debugPrint('[AddCard] Error obteniendo versiones: $e');
    } finally {
      if (mounted) setState(() => _loadingVersions = false);
    }
  }

  Future<void> _addVersion(dynamic version, int qty) async {
    setState(() => _adding = true);
    try {
      await ref.read(deckNotifierProvider.notifier).addDeckCard(
            widget.deck.id,
            DeckCardCreateRequest(
              catalogItemId: version.id as String,
              quantity: qty,
            ),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      showSuccessSnackBar(
          context, context.l10n.msgCardAddedToDeck(_selectedName ?? '', qty));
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
          Text(context.l10n.actionAddCardToDeck, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),

          TextField(
            controller: _controller,
            autofocus: true,
            decoration: InputDecoration(
              hintText: context.l10n.hintCardName,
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
                    subtitle: Text(context.l10n.labelVersionCount(r.printCount as int)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _selectName(r.name as String),
                  );
                },
              ),
            ),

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
                                    child: LegalityBadge(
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
          title: Text(_selectedName ?? context.l10n.labelQuantity),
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
            TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(ctx.l10n.actionCancel)),
            FilledButton(onPressed: () => Navigator.of(ctx).pop(qty), child: Text(ctx.l10n.actionAdd)),
          ],
        ),
      ),
    );
    if (confirmed != null && confirmed > 0) {
      await _addVersion(version, confirmed);
    }
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../../../models/deck.dart';
import '../../../models/deck_card.dart';
import '../../../models/search.dart';
import '../../../models/game.dart';
import '../../../providers/deck_provider.dart';
import '../../../providers/game_provider.dart';
import '../../../providers/search_provider.dart';
import '../../shared/widgets/error_snackbar.dart';

/// Panel inferior del Crisol.
///
/// Colapsado: barra de búsqueda de 56px.
/// Expandido: filtros de color/tipo + resultados con acción rápida "+".
class DeckSearchPanel extends ConsumerStatefulWidget {
  final Deck deck;
  final bool isExpanded;
  final ValueChanged<bool> onExpansionChanged;
  final VoidCallback onCardAdded;

  const DeckSearchPanel({
    super.key,
    required this.deck,
    required this.isExpanded,
    required this.onExpansionChanged,
    required this.onCardAdded,
  });

  @override
  ConsumerState<DeckSearchPanel> createState() => _DeckSearchPanelState();
}

class _DeckSearchPanelState extends ConsumerState<DeckSearchPanel> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  List<CardSearchResult> _results = [];
  bool _searching = false;

  // Nombre seleccionado → paso 2: ver versiones
  String? _selectedName;
  List<CardVersion> _versions = [];
  bool _loadingVersions = false;
  bool _adding = false;

  // Filtros rápidos (aplicados como términos extra al buscar)
  final Set<String> _selectedColors = {};
  final Set<String> _selectedTypes = {};

  // Lookups solo para colores estándar MTG; fallback para códigos desconocidos
  static const _colorSymbols = {
    'W': '☀',
    'U': '💧',
    'B': '💀',
    'R': '🔥',
    'G': '🌲',
    'C': '◇',
  };
  String _colorLabel(BuildContext context, String c) => switch (c) {
    'W' => context.l10n.labelColorWhite,
    'U' => context.l10n.labelColorBlue,
    'B' => context.l10n.labelColorBlack,
    'R' => context.l10n.labelColorRed,
    'G' => context.l10n.labelColorGreen,
    'C' => context.l10n.labelColorColorless,
    _ => c,
  };
  static const _colorAccents = {
    'W': Color(0xFFD4C27A),
    'U': Color(0xFF4A8FC4),
    'B': Color(0xFF9A7FCA),
    'R': Color(0xFFD35E4A),
    'G': Color(0xFF4AAA6A),
    'C': VitrioleColors.ash,
  };

  static String _capitalizeFirst(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.removeListener(_onFocusChanged);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (_focusNode.hasFocus && !widget.isExpanded) {
      widget.onExpansionChanged(true);
    }
  }

  String get _effectiveQuery {
    final parts = [_controller.text.trim()];
    if (_selectedColors.isNotEmpty) {
      parts.add(_selectedColors.join(' '));
    }
    if (_selectedTypes.isNotEmpty) {
      parts.add(_selectedTypes.join(' '));
    }
    return parts.where((s) => s.isNotEmpty).join(' ');
  }

  Future<void> _search() async {
    final query = _effectiveQuery;
    if (query.length < 2) {
      setState(() {
        _results = [];
        _selectedName = null;
        _versions = [];
      });
      return;
    }
    setState(() => _searching = true);
    try {
      final results = await ref
          .read(searchNotifierProvider.notifier)
          .getCardNames(query, limit: 8);
      if (mounted) setState(() => _results = results);
    } catch (e) {
      debugPrint('[DeckSearchPanel] Error buscando: $e');
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  Future<void> _selectName(String name) async {
    setState(() {
      _selectedName = name;
      _loadingVersions = true;
      _versions = [];
    });
    try {
      final versions = await ref
          .read(searchNotifierProvider.notifier)
          .getCardVersions(name);
      if (mounted) setState(() => _versions = versions);
    } catch (e) {
      debugPrint('[DeckSearchPanel] Error cargando versiones: $e');
    } finally {
      if (mounted) setState(() => _loadingVersions = false);
    }
  }

  Future<void> _addVersion(CardVersion version) async {
    setState(() => _adding = true);
    try {
      await ref.read(deckNotifierProvider.notifier).addDeckCard(
            widget.deck.id,
            DeckCardCreateRequest(catalogItemId: version.id, quantity: 1),
          );
      if (!mounted) return;
      showSuccessSnackBar(context, context.l10n.msgCardAddedToDeck(_selectedName ?? '', 1));
      widget.onCardAdded();
      // Limpiar selección para continuar buscando
      setState(() {
        _selectedName = null;
        _versions = [];
      });
    } catch (e) {
      if (mounted) {
        setState(() => _adding = false);
        showErrorSnackBar(context, e);
      }
    } finally {
      if (mounted) setState(() => _adding = false);
    }
  }

  void _toggleColor(String color) {
    setState(() {
      _selectedColors.contains(color)
          ? _selectedColors.remove(color)
          : _selectedColors.add(color);
    });
    _search();
  }

  void _toggleType(String type) {
    setState(() {
      _selectedTypes.contains(type)
          ? _selectedTypes.remove(type)
          : _selectedTypes.add(type);
    });
    _search();
  }

  void _collapse() {
    _focusNode.unfocus();
    setState(() {
      _controller.clear();
      _results = [];
      _selectedName = null;
      _versions = [];
      _selectedColors.clear();
      _selectedTypes.clear();
    });
    widget.onExpansionChanged(false);
  }

  @override
  Widget build(BuildContext context) {
    final config =
        ref.watch(gameConfigProvider(widget.deck.gameId)).valueOrNull;
    return Container(
      decoration: const BoxDecoration(
        color: VitrioleColors.surfaceElevated,
        border: Border(
          top: BorderSide(color: VitrioleColors.borderBright, width: 1),
        ),
      ),
      child: Column(
        children: [
          _buildSearchBar(context),
          if (widget.isExpanded)
            Expanded(child: _buildExpandedContent(context, config)),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return SizedBox(
      height: 56,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: TextField(
          controller: _controller,
          focusNode: _focusNode,
          style: Theme.of(context).textTheme.bodyMedium,
          decoration: InputDecoration(
            isDense: true,
            hintText: context.l10n.hintSearchCardToAdd,
            hintStyle: const TextStyle(color: VitrioleColors.textSecondary),
            prefixIcon: const Icon(Icons.add_circle_outline, size: 20),
            suffixIcon: widget.isExpanded
                ? IconButton(
                    icon: const Icon(Icons.keyboard_arrow_down, size: 20),
                    tooltip: context.l10n.actionCloseSearch,
                    onPressed: _collapse,
                  )
                : _searching
                    ? const Padding(
                        padding: EdgeInsets.all(14),
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : null,
            filled: true,
            fillColor: VitrioleColors.surfaceOverlay,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            border: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(VitrioleRadius.input)),
              borderSide: BorderSide(color: VitrioleColors.borderDim),
            ),
            enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(VitrioleRadius.input)),
              borderSide: BorderSide(color: VitrioleColors.borderDim),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(VitrioleRadius.input)),
              borderSide: BorderSide(color: VitrioleColors.vitriolPrimary, width: 1.5),
            ),
          ),
          onChanged: (_) => _search(),
        ),
      ),
    );
  }

  Widget _buildExpandedContent(BuildContext context, GameConfig? config) {
    final hasColors = config != null &&
        (config.colors.isNotEmpty || config.hasManaColor);
    final hasTypes = config != null && config.cardTypes.isNotEmpty;
    return Column(
      children: [
        if (hasColors) _buildColorFilters(context, config),
        if (hasTypes) _buildTypeFilters(context, config),
        const Divider(height: 1, color: VitrioleColors.borderDim),
        Expanded(
          child: _selectedName != null
              ? _buildVersionsList(context)
              : _buildNameResults(context),
        ),
      ],
    );
  }

  Widget _buildColorFilters(BuildContext context, GameConfig config) {
    final colors = [...config.colors, if (config.hasManaColor) 'C'];
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        itemCount: colors.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (_, i) {
          final c = colors[i];
          final selected = _selectedColors.contains(c);
          final accent = _colorAccents[c] ?? VitrioleColors.ash;
          return GestureDetector(
            onTap: () => _toggleColor(c),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                color: selected ? accent.withAlpha(40) : null,
                borderRadius: BorderRadius.circular(VitrioleRadius.chip),
                border: Border.all(
                  color: selected ? accent : VitrioleColors.borderDim,
                  width: selected ? 1.5 : 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _colorSymbols[c] ?? c,
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _colorLabel(context, c),
                    style: TextStyle(
                      fontSize: 11,
                      color: selected ? accent : VitrioleColors.textSecondary,
                      fontWeight:
                          selected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTypeFilters(BuildContext context, GameConfig config) {
    return SizedBox(
      height: 32,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        itemCount: config.cardTypes.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (_, i) {
          final t = config.cardTypes[i];
          final selected = _selectedTypes.contains(t);
          return GestureDetector(
            onTap: () => _toggleType(t),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: selected
                    ? VitrioleColors.vitriolPrimary.withAlpha(30)
                    : null,
                borderRadius: BorderRadius.circular(VitrioleRadius.chip),
                border: Border.all(
                  color: selected
                      ? VitrioleColors.vitriolPrimary
                      : VitrioleColors.borderDim,
                ),
              ),
              child: Text(
                _capitalizeFirst(t),
                style: TextStyle(
                  fontSize: 11,
                  color: selected
                      ? VitrioleColors.vitriolPrimary
                      : VitrioleColors.textSecondary,
                  fontWeight:
                      selected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNameResults(BuildContext context) {
    if (_searching) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    if (_results.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            _controller.text.isEmpty
                ? context.l10n.hintTypeCardName
                : context.l10n.msgNoResults,
            style: const TextStyle(
              color: VitrioleColors.textSecondary,
              fontSize: 13,
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: _results.length,
      itemBuilder: (_, i) {
        final r = _results[i];
        return ListTile(
          dense: true,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
          leading: r.imageUri != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(VitrioleRadius.card),
                  child: CachedNetworkImage(
                    imageUrl: r.imageUri!,
                    width: 28,
                    height: 40,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      width: 28,
                      height: 40,
                      color: VitrioleColors.surfaceOverlay,
                    ),
                    errorWidget: (_, __, ___) =>
                        const Icon(Icons.style_outlined, size: 16),
                  ),
                )
              : const Icon(Icons.style_outlined, size: 20),
          title: Text(r.name, style: const TextStyle(fontSize: 13)),
          subtitle: Text(
            context.l10n.labelVersionCount(r.printCount),
            style: const TextStyle(
              fontSize: 11,
              color: VitrioleColors.textSecondary,
            ),
          ),
          trailing: const Icon(Icons.chevron_right, size: 18),
          onTap: () => _selectName(r.name),
        );
      },
    );
  }

  Widget _buildVersionsList(BuildContext context) {
    if (_loadingVersions) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    return Column(
      children: [
        // Header con nombre seleccionado + botón volver
        InkWell(
          onTap: () => setState(() {
            _selectedName = null;
            _versions = [];
          }),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                const Icon(Icons.arrow_back, size: 16),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _selectedName!,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, color: VitrioleColors.borderDim),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: _versions.length,
            itemBuilder: (_, i) {
              final v = _versions[i];
              return ListTile(
                dense: true,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                leading: v.imageUri != null
                    ? ClipRRect(
                        borderRadius:
                            BorderRadius.circular(VitrioleRadius.card),
                        child: CachedNetworkImage(
                          imageUrl: v.imageUri!,
                          width: 28,
                          height: 40,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(
                            width: 28,
                            height: 40,
                            color: VitrioleColors.surfaceOverlay,
                          ),
                          errorWidget: (_, __, ___) =>
                              const Icon(Icons.style_outlined, size: 16),
                        ),
                      )
                    : const Icon(Icons.style_outlined, size: 20),
                title: Text(
                  '${v.setCode.toUpperCase()} #${v.collectorNumber}',
                  style: const TextStyle(fontSize: 12),
                ),
                subtitle: v.rarity != null
                    ? Text(
                        v.rarity!,
                        style: const TextStyle(
                          fontSize: 11,
                          color: VitrioleColors.textSecondary,
                        ),
                      )
                    : null,
                trailing: _adding
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : IconButton(
                        icon: const Icon(
                          Icons.add_circle_outline,
                          color: VitrioleColors.vitriolPrimary,
                          size: 22,
                        ),
                        tooltip: context.l10n.actionAddToDeck,
                        onPressed: _adding ? null : () => _addVersion(v),
                      ),
              );
            },
          ),
        ),
      ],
    );
  }
}

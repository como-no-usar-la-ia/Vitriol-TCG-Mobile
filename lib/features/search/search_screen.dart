import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/vitriol_theme.dart';
import '../../models/game.dart';
import '../../models/search.dart';
import '../../providers/game_provider.dart';
import '../../providers/search_provider.dart';
import '../shared/widgets/app_drawer.dart';
import '../shared/widgets/card_image_viewer.dart';
import '../shared/widgets/empty_state.dart';
import '../shared/widgets/similarity_badge.dart';

// ── Helpers de visualización para filtros ────────────────────────────────────

Color _colorForCode(String code) => switch (code) {
      'W' => MtgColorPalette.white,
      'U' => MtgColorPalette.blue,
      'B' => MtgColorPalette.black,
      'R' => MtgColorPalette.red,
      'G' => MtgColorPalette.green,
      _ => VitrioleColors.ash,
    };

Color _colorForRarity(String rarity) => switch (rarity) {
      'uncommon' => VitrioleColors.vitriolPrimary,
      'rare' => VitrioleColors.brass,
      'mythic' || 'legendary' => VitrioleColors.rustWarning,
      _ => VitrioleColors.ash,
    };

String _capitalizeFirst(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

// ── Cálculo de CMC desde manaCost ────────────────────────────────────────────

/// Suma el coste de maná convertido a partir del string "{2}{R}{G}" → 4.
/// Variables como {X} se tratan como 0. Símbolos híbridos como {W/U} → 1.
int _cmcFromManaCost(String? manaCost) {
  if (manaCost == null || manaCost.isEmpty) return 0;
  final regex = RegExp(r'\{([^}]+)\}');
  var total = 0;
  for (final match in regex.allMatches(manaCost)) {
    final symbol = match.group(1)!;
    final numeric = int.tryParse(symbol);
    if (numeric != null) {
      total += numeric;
    } else if (symbol == 'X' || symbol == 'Y' || symbol == 'Z') {
      // Variables cuentan como 0
    } else {
      // W, U, B, R, G, C, S, P y símbolos híbridos (W/U, 2/W) → 1
      total += 1;
    }
  }
  return total;
}

/// Pills de CMC disponibles. El valor 7 representa "7 o más".
const _kCmcValues = [0, 1, 2, 3, 4, 5, 6, 7];

// ── SearchScreen ─────────────────────────────────────────────────────────────

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  // Filtros locales — aplicados sobre los resultados ya cargados del provider
  final Set<String> _selectedColors = {};
  final Set<String> _selectedRarities = {};
  final Set<String> _selectedTypes = {};
  final Set<int> _selectedCmcs = {};
  bool _filtersExpanded = false;

  bool get _hasActiveFilters =>
      _selectedColors.isNotEmpty ||
      _selectedRarities.isNotEmpty ||
      _selectedTypes.isNotEmpty ||
      _selectedCmcs.isNotEmpty ||
      ref.read(searchNotifierProvider).formatName != null;

  int get _activeFilterCount {
    final formatCount = ref.read(searchNotifierProvider).formatName != null ? 1 : 0;
    return _selectedColors.length +
        _selectedRarities.length +
        _selectedTypes.length +
        _selectedCmcs.length +
        formatCount;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(searchNotifierProvider.notifier).loadGames();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      ref.read(searchNotifierProvider.notifier).search(query);
    });
  }

  void _toggleColor(String c) => setState(() {
        _selectedColors.contains(c)
            ? _selectedColors.remove(c)
            : _selectedColors.add(c);
      });

  void _toggleRarity(String r) => setState(() {
        _selectedRarities.contains(r)
            ? _selectedRarities.remove(r)
            : _selectedRarities.add(r);
      });

  void _toggleType(String t) => setState(() {
        _selectedTypes.contains(t)
            ? _selectedTypes.remove(t)
            : _selectedTypes.add(t);
      });

  void _toggleCmc(int cmc) => setState(() {
        _selectedCmcs.contains(cmc)
            ? _selectedCmcs.remove(cmc)
            : _selectedCmcs.add(cmc);
      });

  void _clearFilters() {
    setState(() {
      _selectedColors.clear();
      _selectedRarities.clear();
      _selectedTypes.clear();
      _selectedCmcs.clear();
    });
    ref.read(searchNotifierProvider.notifier).setFormatFilter(null);
  }

  void _changeGame(String? newGameId) {
    setState(() {
      _selectedColors.clear();
      _selectedRarities.clear();
      _selectedTypes.clear();
      _selectedCmcs.clear();
    });
    ref.read(searchNotifierProvider.notifier).setGameFilter(newGameId);
  }

  // ── Filtrado local sobre resultados ──────────────────────────────────────

  /// Retorna true si manaCost contiene alguno de los colores seleccionados.
  /// 'C' (incoloro) coincide cuando no hay ningún símbolo W/U/B/R/G.
  bool _matchesColors(String? manaCost) {
    if (_selectedColors.isEmpty) return true;
    final cardColors = {'W', 'U', 'B', 'R', 'G'}
        .where((c) => manaCost != null && manaCost.contains('{$c}'))
        .toSet();
    for (final sel in _selectedColors) {
      if (sel == 'C' && cardColors.isEmpty) return true;
      if (sel != 'C' && cardColors.contains(sel)) return true;
    }
    return false;
  }

  bool _matchesRarities(String? rarity) {
    if (_selectedRarities.isEmpty) return true;
    if (rarity == null) return false;
    final normalized = rarity.toLowerCase().startsWith('mythic')
        ? 'mythic'
        : rarity.toLowerCase();
    return _selectedRarities.contains(normalized);
  }

  bool _matchesTypes(String? typeLine) {
    if (_selectedTypes.isEmpty) return true;
    if (typeLine == null) return false;
    return _selectedTypes.any((t) => typeLine.contains(t));
  }

  /// Filtra por CMC calculado desde manaCost.
  /// El valor 7 en el set representa "7 o más".
  bool _matchesCmc(String? manaCost) {
    if (_selectedCmcs.isEmpty) return true;
    final cmc = _cmcFromManaCost(manaCost);
    return _selectedCmcs.any((val) => val == 7 ? cmc >= 7 : cmc == val);
  }

  List<HybridSearchResult> _applyFiltersToCatalog(
      List<HybridSearchResult> results) {
    if (!_hasActiveFilters) return results;
    return results.where((r) {
      return _matchesColors(r.manaCost) &&
          _matchesRarities(r.rarity) &&
          _matchesTypes(r.typeLine) &&
          _matchesCmc(r.manaCost);
    }).toList();
  }

  List<CollectionSearchResult> _applyFiltersToCollection(
      List<CollectionSearchResult> results) {
    if (!_hasActiveFilters) return results;
    return results.where((r) {
      final rarity =
          r.printings.isNotEmpty ? r.printings.first.rarity : null;
      return _matchesColors(r.manaCost) &&
          _matchesRarities(rarity) &&
          _matchesTypes(r.typeLine) &&
          _matchesCmc(r.manaCost);
    }).toList();
  }

  // ── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchNotifierProvider);
    final notifier = ref.read(searchNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.searchTitle)),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          _buildSearchBar(notifier),
          const SizedBox(height: 12),
          _buildScopeToggle(state, notifier),
          if (state.games.isNotEmpty) ...[
            const SizedBox(height: 8),
            _buildGameChips(state, notifier),
          ],
          const SizedBox(height: 8),
          _buildFiltersHeader(),
          _buildFiltersBody(),
          Expanded(child: _buildResults(state)),
        ],
      ),
    );
  }

  Widget _buildSearchBar(SearchNotifier notifier) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: context.l10n.hintSearchPlaceholder,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    notifier.clearResults();
                  },
                )
              : null,
          border: const OutlineInputBorder(),
        ),
        onChanged: _onSearchChanged,
      ),
    );
  }

  Widget _buildScopeToggle(SearchState state, SearchNotifier notifier) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SegmentedButton<SearchScope>(
        segments: [
          ButtonSegment(
            value: SearchScope.catalog,
            label: Text(context.l10n.labelCatalog),
            icon: const Icon(Icons.style_outlined),
          ),
          ButtonSegment(
            value: SearchScope.collection,
            label: Text(context.l10n.labelMyCollection),
            icon: const Icon(Icons.collections_bookmark_outlined),
          ),
        ],
        selected: {state.scope},
        onSelectionChanged: (s) => notifier.setScope(s.first),
      ),
    );
  }

  Widget _buildGameChips(SearchState state, SearchNotifier notifier) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: state.games.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          if (i == 0) {
            return FilterChip(
              label: Text(context.l10n.labelAll),
              selected: state.gameId == null,
              onSelected: (_) => _changeGame(null),
            );
          }
          final game = state.games[i - 1];
          return FilterChip(
            label: Text(game.name),
            selected: state.gameId == game.id,
            onSelected: (_) =>
                _changeGame(state.gameId == game.id ? null : game.id),
          );
        },
      ),
    );
  }

  Widget _buildFiltersHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: InkWell(
        onTap: () => setState(() => _filtersExpanded = !_filtersExpanded),
        borderRadius: BorderRadius.circular(VitrioleRadius.card),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: VitrioleColors.surfaceOverlay,
            border: Border.all(
              color: _hasActiveFilters
                  ? VitrioleColors.vitriolDim
                  : VitrioleColors.borderDim,
            ),
            borderRadius: BorderRadius.circular(VitrioleRadius.card),
          ),
          child: Row(
            children: [
              Icon(
                Icons.filter_list,
                size: 15,
                color: _hasActiveFilters
                    ? VitrioleColors.vitriolPrimary
                    : VitrioleColors.ash,
              ),
              const SizedBox(width: 8),
              Text(
                context.l10n.searchLabelAdvancedFilters,
                style: TextStyle(
                  fontFamily: VitrioleFont.display,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: _hasActiveFilters
                      ? VitrioleColors.vitriolPrimary
                      : VitrioleColors.ash,
                ),
              ),
              if (_hasActiveFilters) ...[
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                  decoration: BoxDecoration(
                    color: VitrioleColors.vitriolPrimary.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
                  ),
                  child: Text(
                    '$_activeFilterCount',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: VitrioleColors.vitriolPrimary,
                    ),
                  ),
                ),
              ],
              const Spacer(),
              AnimatedRotation(
                turns: _filtersExpanded ? 0.5 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: const Icon(
                  Icons.expand_more,
                  size: 18,
                  color: VitrioleColors.ash,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFiltersBody() {
    final state = ref.watch(searchNotifierProvider);
    return ClipRect(
      child: AnimatedSize(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: _filtersExpanded
            ? _AdvancedFiltersContent(
                gameId: state.gameId,
                selectedColors: _selectedColors,
                selectedRarities: _selectedRarities,
                selectedTypes: _selectedTypes,
                selectedCmcs: _selectedCmcs,
                formats: state.formats,
                selectedFormat: state.formatName,
                hasActiveFilters: _hasActiveFilters,
                onToggleColor: _toggleColor,
                onToggleRarity: _toggleRarity,
                onToggleType: _toggleType,
                onToggleCmc: _toggleCmc,
                onSelectFormat: (f) =>
                    ref.read(searchNotifierProvider.notifier).setFormatFilter(f),
                onClearFilters: _clearFilters,
              )
            : const SizedBox(width: double.infinity),
      ),
    );
  }

  Widget _buildResults(SearchState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (!state.hasSearched) {
      return const EmptyState(variant: EmptyStateVariant.searchPrompt);
    }
    if (state.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            state.error!,
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ),
      );
    }

    if (state.scope == SearchScope.catalog) {
      final filtered = _applyFiltersToCatalog(state.catalogResults);
      if (filtered.isEmpty) {
        return EmptyState(
          variant: EmptyStateVariant.search,
          customMessage: _hasActiveFilters
              ? context.l10n.searchMsgNoFilterMatch
              : null,
        );
      }
      return ListView.builder(
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 16),
        itemCount: filtered.length,
        itemBuilder: (_, i) => _CatalogResultCard(result: filtered[i]),
      );
    } else {
      final filtered = _applyFiltersToCollection(state.collectionResults);
      if (filtered.isEmpty) {
        return EmptyState(
          variant: EmptyStateVariant.search,
          customMessage: _hasActiveFilters
              ? context.l10n.searchMsgNoFilterMatch
              : context.l10n.searchMsgNotInCollection,
        );
      }
      return ListView.builder(
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 16),
        itemCount: filtered.length,
        itemBuilder: (_, i) => _CollectionResultCard(result: filtered[i]),
      );
    }
  }
}

// ── _AdvancedFiltersContent ───────────────────────────────────────────────────

class _AdvancedFiltersContent extends ConsumerWidget {
  final String? gameId;
  final Set<String> selectedColors;
  final Set<String> selectedRarities;
  final Set<String> selectedTypes;
  final Set<int> selectedCmcs;
  final List<GameFormat> formats;
  final String? selectedFormat;
  final bool hasActiveFilters;
  final void Function(String) onToggleColor;
  final void Function(String) onToggleRarity;
  final void Function(String) onToggleType;
  final void Function(int) onToggleCmc;
  final void Function(String?) onSelectFormat;
  final VoidCallback onClearFilters;

  const _AdvancedFiltersContent({
    required this.gameId,
    required this.selectedColors,
    required this.selectedRarities,
    required this.selectedTypes,
    required this.selectedCmcs,
    required this.formats,
    required this.selectedFormat,
    required this.hasActiveFilters,
    required this.onToggleColor,
    required this.onToggleRarity,
    required this.onToggleType,
    required this.onToggleCmc,
    required this.onSelectFormat,
    required this.onClearFilters,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Cargar config del juego seleccionado (null = todos los juegos)
    final asyncConfig =
        gameId != null ? ref.watch(gameConfigProvider(gameId!)) : null;
    final config = asyncConfig?.valueOrNull;
    final isLoadingConfig = asyncConfig?.isLoading ?? false;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
      decoration: BoxDecoration(
        color: VitrioleColors.surfaceElevated,
        border: Border.all(color: VitrioleColors.borderDim),
        borderRadius: BorderRadius.circular(VitrioleRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (formats.isNotEmpty) ...[
            _FilterSectionLabel(context.l10n.searchLabelFormat),
            const SizedBox(height: 8),
            _buildFormatWrap(),
            const SizedBox(height: 14),
          ],
          if (gameId != null && isLoadingConfig)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: LinearProgressIndicator(),
            ),
          if (config != null) ...[
            if (config.colors.isNotEmpty || config.hasManaColor) ...[
              _FilterSectionLabel(context.l10n.searchLabelColor),
              const SizedBox(height: 8),
              _buildColorRow(config),
              const SizedBox(height: 14),
            ],
            if (config.rarities.isNotEmpty) ...[
              _FilterSectionLabel(context.l10n.searchLabelRarity),
              const SizedBox(height: 8),
              _buildRarityRow(config.rarities),
              const SizedBox(height: 14),
            ],
            if (config.cardTypes.isNotEmpty) ...[
              _FilterSectionLabel(context.l10n.searchLabelType),
              const SizedBox(height: 8),
              _buildTypeWrap(config.cardTypes),
              const SizedBox(height: 14),
            ],
            if (config.hasManaColor) ...[
              _FilterSectionLabel(context.l10n.searchLabelCmc),
              const SizedBox(height: 8),
              _buildCmcRow(),
              const SizedBox(height: 14),
            ],
          ],
          if (hasActiveFilters) ...[
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: onClearFilters,
                style: TextButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(context.l10n.actionClearFilters,
                    style: const TextStyle(fontSize: 12)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFormatWrap() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: formats.map((fmt) {
        final isSelected = selectedFormat == fmt.code;
        return _FilterPill(
          label: fmt.name,
          color: VitrioleColors.vitriolPrimary,
          selected: isSelected,
          onTap: () => onSelectFormat(isSelected ? null : fmt.code),
        );
      }).toList(),
    );
  }

  Widget _buildColorRow(GameConfig config) {
    final codes = [...config.colors, if (config.hasManaColor) 'C'];
    return Row(
      children: codes.map((code) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: _ColorPill(
            code: code,
            color: _colorForCode(code),
            selected: selectedColors.contains(code),
            onTap: () => onToggleColor(code),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRarityRow(List<String> rarities) {
    return Row(
      children: rarities.map((r) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: _FilterPill(
            label: r[0].toUpperCase(),
            color: _colorForRarity(r),
            selected: selectedRarities.contains(r),
            monospace: true,
            onTap: () => onToggleRarity(r),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTypeWrap(List<String> types) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: types.map((t) {
        return _FilterPill(
          label: _capitalizeFirst(t),
          color: VitrioleColors.vitriolPrimary,
          selected: selectedTypes.contains(t),
          onTap: () => onToggleType(t),
        );
      }).toList(),
    );
  }

  Widget _buildCmcRow() {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: _kCmcValues.map((val) {
        final label = val == 7 ? '7+' : '$val';
        return _FilterPill(
          label: label,
          color: VitrioleColors.vitriolPrimary,
          selected: selectedCmcs.contains(val),
          monospace: true,
          onTap: () => onToggleCmc(val),
        );
      }).toList(),
    );
  }
}

// ── Componentes internos de filtro ────────────────────────────────────────────

class _FilterSectionLabel extends StatelessWidget {
  final String text;
  const _FilterSectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: VitrioleFont.display,
        fontSize: 10,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.6,
        color: VitrioleColors.ash,
      ),
    );
  }
}

/// Pill cuadrado para colores MTG — 36×36, con la letra del color.
class _ColorPill extends StatelessWidget {
  final String code;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _ColorPill({
    required this.code,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.22) : color.withOpacity(0.06),
          border: Border.all(
            color: selected ? color : color.withOpacity(0.30),
            width: selected ? 2.0 : 1.0,
          ),
          borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
        ),
        child: Text(
          code,
          style: TextStyle(
            fontFamily: VitrioleFont.display,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: selected ? color : color.withOpacity(0.55),
          ),
        ),
      ),
    );
  }
}

/// Chip de filtro genérico para rareza y tipo.
class _FilterPill extends StatelessWidget {
  final String label;
  final Color color;
  final bool selected;
  final bool monospace;
  final VoidCallback onTap;

  const _FilterPill({
    required this.label,
    required this.color,
    required this.selected,
    this.monospace = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? color.withOpacity(0.16)
              : VitrioleColors.surfaceOverlay,
          border: Border.all(
            color: selected ? color : VitrioleColors.borderDim,
            width: selected ? 1.5 : 1.0,
          ),
          borderRadius: BorderRadius.circular(VitrioleRadius.chip),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily:
                monospace ? VitrioleFont.mono : VitrioleFont.body,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: selected ? color : VitrioleColors.ash,
          ),
        ),
      ),
    );
  }
}

// ── Badge de fuente de búsqueda ───────────────────────────────────────────────

class _SourceBadge extends StatelessWidget {
  final String source;
  const _SourceBadge({required this.source});

  @override
  Widget build(BuildContext context) {
    final (Color color, IconData icon, String label) = switch (source) {
      'hybrid'   => (VitrioleColors.brass, Icons.merge_type, context.l10n.searchLabelSourceHybrid),
      'fulltext' => (VitrioleColors.ash, Icons.text_fields, context.l10n.searchLabelSourceText),
      'semantic' => (VitrioleColors.vitriolPrimary, Icons.psychology_outlined, context.l10n.searchLabelSourceSemantic),
      _          => (VitrioleColors.borderBright, Icons.search, source),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        border: Border.all(color: color.withAlpha(128)),
        borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: color),
          const SizedBox(width: 3),
          Text(label,
              style: TextStyle(
                  fontSize: 10, fontWeight: FontWeight.w500, color: color)),
        ],
      ),
    );
  }
}

// ── Tarjetas de resultado ─────────────────────────────────────────────────────

class _CatalogResultCard extends StatelessWidget {
  final HybridSearchResult result;
  const _CatalogResultCard({required this.result});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => CardImageViewer.show(
          context,
          imageUri: result.imageUri,
          cardName: result.canonicalName,
          setCode: result.setCode,
          rarity: result.rarity,
          similarity: result.hybridScore,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              _CardThumbnail(imageUri: result.imageUri),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            result.canonicalName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        _SourceBadge(source: result.source),
                        const SizedBox(width: 6),
                        SimilarityBadge(similarity: result.hybridScore),
                      ],
                    ),
                    if (result.typeLine != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        result.typeLine!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (result.setCode != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            result.setCode!.toUpperCase(),
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  fontFamily: VitrioleFont.mono,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                          ),
                          if (result.rarity != null) ...[
                            const Text(' · '),
                            Text(
                              result.rarity!,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.zoom_in_rounded,
                color: Theme.of(context)
                    .colorScheme
                    .onSurfaceVariant
                    .withAlpha(128),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CollectionResultCard extends StatelessWidget {
  final CollectionSearchResult result;
  const _CollectionResultCard({required this.result});

  @override
  Widget build(BuildContext context) {
    final firstPrinting =
        result.printings.isNotEmpty ? result.printings.first : null;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => CardImageViewer.show(
          context,
          imageUri: firstPrinting?.imageUri,
          cardName: result.canonicalName,
          setCode: firstPrinting?.setCode,
          rarity: firstPrinting?.rarity,
          similarity: result.similarity,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _CardThumbnail(imageUri: firstPrinting?.imageUri),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                result.canonicalName,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            SimilarityBadge(similarity: result.similarity),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          context.l10n.labelCopiesAndEditions(result.totalQuantity, result.totalPrintings),
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.zoom_in_rounded,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurfaceVariant
                        .withAlpha(128),
                    size: 20,
                  ),
                ],
              ),
              if (result.printings.isNotEmpty) ...[
                const SizedBox(height: 8),
                const Divider(height: 1),
                const SizedBox(height: 8),
                ...result.printings.take(3).map((p) => _PrintingRow(p: p)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PrintingRow extends StatelessWidget {
  final CollectionPrinting p;
  const _PrintingRow({required this.p});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            p.setCode.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontFamily: VitrioleFont.mono,
                ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
            ),
            child: Text(
              '×${p.quantity}',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontFamily: VitrioleFont.mono,
                  ),
            ),
          ),
          if (p.isFoil) ...[
            const SizedBox(width: 6),
            const Text('✦', style: TextStyle(fontSize: 11)),
          ],
          if (p.locationName != null) ...[
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                p.locationName!,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color:
                          Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ] else if (p.deckName != null) ...[
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                p.deckName!,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color:
                          Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Miniatura de carta (48×68) con placeholder estilo Vitriol.
class _CardThumbnail extends StatelessWidget {
  final String? imageUri;
  const _CardThumbnail({required this.imageUri});

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).colorScheme.surfaceContainerHighest;
    if (imageUri != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(VitrioleRadius.card),
        child: CachedNetworkImage(
          imageUrl: imageUri!,
          width: 48,
          height: 68,
          fit: BoxFit.cover,
          placeholder: (_, __) => Container(width: 48, height: 68, color: bg),
          errorWidget: (_, __, ___) => Container(
            width: 48,
            height: 68,
            color: bg,
            child: const Icon(Icons.style_outlined, size: 24),
          ),
        ),
      );
    }
    return Container(
      width: 48,
      height: 68,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(VitrioleRadius.card),
      ),
      child: const Icon(Icons.style_outlined, size: 24),
    );
  }
}

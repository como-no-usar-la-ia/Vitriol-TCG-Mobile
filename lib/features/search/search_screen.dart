import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/search.dart';
import '../../providers/search_provider.dart';
import '../shared/widgets/app_drawer.dart';
import '../shared/widgets/card_image_viewer.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchController = TextEditingController();
  Timer? _debounce;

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

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchNotifierProvider);
    final notifier = ref.read(searchNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('El Ojo de Vitriol')),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscá con lenguaje natural...',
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
          ),
          const SizedBox(height: 12),
          // Scope toggle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SegmentedButton<SearchScope>(
              segments: const [
                ButtonSegment(
                  value: SearchScope.catalog,
                  label: Text('Catálogo'),
                  icon: Icon(Icons.style_outlined),
                ),
                ButtonSegment(
                  value: SearchScope.collection,
                  label: Text('Mi Colección'),
                  icon: Icon(Icons.collections_bookmark_outlined),
                ),
              ],
              selected: {state.scope},
              onSelectionChanged: (s) => notifier.setScope(s.first),
            ),
          ),
          const SizedBox(height: 12),
          // Game filter chips
          if (state.games.isNotEmpty)
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: state.games.length + 1,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  if (i == 0) {
                    return FilterChip(
                      label: const Text('Todos'),
                      selected: state.gameId == null,
                      onSelected: (_) => notifier.setGameFilter(null),
                    );
                  }
                  final game = state.games[i - 1];
                  return FilterChip(
                    label: Text(game.name),
                    selected: state.gameId == game.id,
                    onSelected: (_) => notifier.setGameFilter(
                        state.gameId == game.id ? null : game.id),
                  );
                },
              ),
            ),
          const SizedBox(height: 8),
          // Results
          Expanded(child: _buildResults(state)),
        ],
      ),
    );
  }

  Widget _buildResults(SearchState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (!state.hasSearched) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.manage_search_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              'Buscá con lenguaje natural',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Ejemplo: "criaturas rojas con haste"\no "cartas de control azul"',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      );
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
      if (state.catalogResults.isEmpty) {
        return const Center(child: Text('Sin resultados'));
      }
      return ListView.builder(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
        itemCount: state.catalogResults.length,
        itemBuilder: (_, i) =>
            _CatalogResultCard(result: state.catalogResults[i]),
      );
    } else {
      if (state.collectionResults.isEmpty) {
        return const Center(child: Text('Sin resultados en tu colección'));
      }
      return ListView.builder(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
        itemCount: state.collectionResults.length,
        itemBuilder: (_, i) =>
            _CollectionResultCard(result: state.collectionResults[i]),
      );
    }
  }
}

class _SimilarityBadge extends StatelessWidget {
  final double similarity;

  const _SimilarityBadge({required this.similarity});

  @override
  Widget build(BuildContext context) {
    final Color color;
    if (similarity >= 0.8) {
      color = Colors.green.shade600;
    } else if (similarity >= 0.6) {
      color = Colors.orange.shade600;
    } else {
      color = Theme.of(context).colorScheme.onSurfaceVariant;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        border: Border.all(color: color, width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '${(similarity * 100).round()}%',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _SourceBadge extends StatelessWidget {
  final String source;

  const _SourceBadge({required this.source});

  @override
  Widget build(BuildContext context) {
    final Color color;
    final IconData icon;
    final String label;

    switch (source) {
      case 'hybrid':
        color = Colors.purple.shade600;
        icon = Icons.merge_type;
        label = 'Híbrido';
        break;
      case 'fulltext':
        color = Colors.blue.shade600;
        icon = Icons.text_fields;
        label = 'Texto';
        break;
      case 'semantic':
        color = Colors.teal.shade600;
        icon = Icons.psychology_outlined;
        label = 'Semántico';
        break;
      default:
        color = Theme.of(context).colorScheme.onSurfaceVariant;
        icon = Icons.search;
        label = source;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        border: Border.all(color: color.withAlpha(128), width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: color),
          const SizedBox(width: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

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
              if (result.imageUri != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: CachedNetworkImage(
                    imageUrl: result.imageUri!,
                    width: 48,
                    height: 68,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      width: 48,
                      height: 68,
                      color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    ),
                    errorWidget: (_, __, ___) => Container(
                      width: 48,
                      height: 68,
                      color: Theme.of(context).colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.style_outlined, size: 24),
                    ),
                  ),
                )
              else
                Container(
                  width: 48,
                  height: 68,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(Icons.style_outlined, size: 24),
                ),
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
                        _SimilarityBadge(similarity: result.hybridScore),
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
                            style:
                                Theme.of(context).textTheme.labelSmall?.copyWith(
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
                color: Theme.of(context).colorScheme.onSurfaceVariant.withAlpha(128),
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
                  if (firstPrinting?.imageUri != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: CachedNetworkImage(
                        imageUrl: firstPrinting!.imageUri!,
                        width: 48,
                        height: 68,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => Container(
                          width: 48,
                          height: 68,
                          color: Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest,
                        ),
                        errorWidget: (_, __, ___) => Container(
                          width: 48,
                          height: 68,
                          color: Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest,
                          child: const Icon(Icons.style_outlined, size: 24),
                        ),
                      ),
                    )
                  else
                    Container(
                      width: 48,
                      height: 68,
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Icon(Icons.style_outlined, size: 24),
                    ),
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
                            _SimilarityBadge(similarity: result.similarity),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${result.totalQuantity} copias · ${result.totalPrintings} ediciones',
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
                    color: Theme.of(context).colorScheme.onSurfaceVariant.withAlpha(128),
                    size: 20,
                  ),
                ],
              ),
              if (result.printings.isNotEmpty) ...[
                const SizedBox(height: 8),
                const Divider(height: 1),
                const SizedBox(height: 8),
                ...result.printings.take(3).map((p) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        children: [
                          Text(
                            p.setCode.toUpperCase(),
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 1),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: Text(
                              '×${p.quantity}',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ),
                          if (p.isFoil) ...[
                            const SizedBox(width: 6),
                            const Text('✨', style: TextStyle(fontSize: 12)),
                          ],
                          if (p.locationName != null) ...[
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                p.locationName!,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ] else if (p.deckName != null) ...[
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                p.deckName!,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ],
                      ),
                    )),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/library.dart';
import '../../providers/auth_provider.dart';
import '../../providers/library_provider.dart';
import '../shared/widgets/app_drawer.dart';
import '../shared/widgets/error_snackbar.dart';
import 'widgets/collection_filters_sheet.dart';
import 'widgets/collection_stats_bar.dart';
import 'widgets/item_card.dart';
import 'widgets/item_form_sheet.dart';

class CollectionScreen extends ConsumerStatefulWidget {
  const CollectionScreen({super.key});

  @override
  ConsumerState<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends ConsumerState<CollectionScreen> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  Timer? _searchDebounce;
  bool _isOfflineSearch = false;
  String _lastQuery = '';

  // Fuzzy match: primero substring, luego subsecuencia de caracteres
  static bool _fuzzyMatch(String target, String query) {
    if (query.isEmpty) return true;
    final t = _normalize(target);
    final q = _normalize(query);
    if (t.contains(q)) return true;
    int qi = 0;
    for (int i = 0; i < t.length && qi < q.length; i++) {
      if (t[i] == q[qi]) qi++;
    }
    return qi == q.length;
  }

  static String _normalize(String s) => s
      .toLowerCase()
      .replaceAll(RegExp(r'[áàä]'), 'a')
      .replaceAll(RegExp(r'[éèë]'), 'e')
      .replaceAll(RegExp(r'[íìï]'), 'i')
      .replaceAll(RegExp(r'[óòö]'), 'o')
      .replaceAll(RegExp(r'[úùü]'), 'u')
      .replaceAll('ñ', 'n');

  List<LibraryItem> get _displayItems {
    final items = ref.read(libraryNotifierProvider).items;
    if (!_isOfflineSearch || _lastQuery.isEmpty) return items;
    return items.where((item) => _fuzzyMatch(item.cardName, _lastQuery)).toList();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(libraryNotifierProvider.notifier);
      notifier.loadFirstPage();
      notifier.loadLocations();
      notifier.loadStats();
    });

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _searchDebounce?.cancel();
    // Limpiar searchQuery del provider para que no afecte otras pantallas
    ref.read(libraryNotifierProvider.notifier).clearSearch();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 400), () async {
      if (!mounted) return;
      _lastQuery = query.trim();
      setState(() => _isOfflineSearch = false);
      final notifier = ref.read(libraryNotifierProvider.notifier);
      await notifier.loadFirstPage(
          search: _lastQuery.isEmpty ? null : _lastQuery);
      if (!mounted) return;
      final error = ref.read(libraryNotifierProvider).error;
      if (error != null) setState(() => _isOfflineSearch = true);
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(libraryNotifierProvider.notifier).loadNextPage();
    }
  }

  Future<void> _onRefresh() async {
    await ref.read(libraryNotifierProvider.notifier).refresh();
  }

  Future<void> _deleteItem(String itemId) async {
    try {
      await ref.read(libraryNotifierProvider.notifier).deleteItem(itemId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Carta eliminada'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) showErrorSnackBar(context, e);
    }
  }

  void _openAddSheet() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const ItemFormSheet.add(),
    );
  }

  void _openFiltersSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const CollectionFiltersSheet(),
    );
  }

  /// Returns the number of columns based on screen width.
  int _getColumnCount(double width) {
    if (width < 400) return 1;
    if (width < 800) return 2;
    return 3;
  }

  @override
  Widget build(BuildContext context) {
    final libraryState = ref.watch(libraryNotifierProvider);
    final user = ref.watch(currentUserProvider);
    final notifier = ref.read(libraryNotifierProvider.notifier);
    final hasFilters = notifier.hasActiveFilters;

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Materia Prima'),
            if (libraryState.total > 0)
              Text(
                '${libraryState.total} cartas',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
          ],
        ),
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: const Icon(Icons.filter_list),
                tooltip: 'Filtros',
                onPressed: _openFiltersSheet,
              ),
              if (hasFilters)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'logout') {
                ref.read(authNotifierProvider.notifier).logout();
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    const Icon(Icons.logout, size: 18),
                    const SizedBox(width: 8),
                    Text(user?.email ?? 'Cerrar sesión'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('collection-fab'),
        onPressed: _openAddSheet,
        icon: const Icon(Icons.add),
        label: const Text('Agregar'),
      ),
      body: _buildBody(libraryState),
    );
  }

  Widget _buildBody(LibraryState state) {
    if (state.isLoading && state.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null && state.items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline,
                size: 48,
                color: Theme.of(context).colorScheme.onSurfaceVariant),
            const SizedBox(height: 16),
            Text(state.error!),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _onRefresh,
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (state.items.isEmpty) {
      final isSearching = _lastQuery.isNotEmpty;
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSearching ? Icons.search_off : Icons.style_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              isSearching
                  ? 'Sin resultados para "$_lastQuery"'
                  : 'Tu colección está vacía',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (!isSearching) ...[
              const SizedBox(height: 8),
              Text(
                'Tocá "Agregar" para empezar',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ],
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final columnCount = _getColumnCount(constraints.maxWidth);
        final horizontalPadding = columnCount > 1 ? 8.0 : 4.0;
        final crossAxisSpacing = columnCount > 1 ? 8.0 : 4.0;
        final displayItems = _displayItems;

        return RefreshIndicator(
          onRefresh: _onRefresh,
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              // Buscador
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                  child: TextField(
                    controller: _searchController,
                    onChanged: _onSearchChanged,
                    decoration: InputDecoration(
                      hintText: 'Buscar carta...',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear, size: 18),
                              onPressed: () {
                                _searchController.clear();
                                _onSearchChanged('');
                              },
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                    ),
                  ),
                ),
              ),

              // Banner offline
              if (_isOfflineSearch && _lastQuery.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 2),
                    child: Row(
                      children: [
                        Icon(Icons.wifi_off,
                            size: 14,
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant),
                        const SizedBox(width: 4),
                        Text(
                          'Sin conexión — resultados locales',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Stats bar
              SliverToBoxAdapter(
                child: CollectionStatsBar(stats: state.stats),
              ),

              // Grid de cartas (vacío local)
              if (_isOfflineSearch &&
                  _lastQuery.isNotEmpty &&
                  displayItems.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Text(
                      'Sin resultados para "$_lastQuery"',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: EdgeInsets.only(
                    left: horizontalPadding,
                    right: horizontalPadding,
                    bottom: 80,
                  ),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columnCount,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: crossAxisSpacing,
                      mainAxisExtent: ItemCard.cardHeight,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = displayItems[index];
                        return ItemCard(
                          item: item,
                          onDelete: () => _deleteItem(item.id),
                          onTap: () => context.push('/collection/${item.id}'),
                        );
                      },
                      childCount: displayItems.length,
                    ),
                  ),
                ),

              // Loading indicator al fondo
              if (state.hasMore && !_isOfflineSearch)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

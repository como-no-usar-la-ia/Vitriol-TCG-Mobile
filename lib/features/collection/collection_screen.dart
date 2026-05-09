import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../models/library.dart';
import '../../providers/auth_provider.dart';
import '../../providers/library_provider.dart';
import '../shared/widgets/app_drawer.dart';
import '../shared/widgets/error_snackbar.dart';
import 'widgets/collection_filters_sheet.dart';
import 'widgets/collection_stats_bar.dart';
import 'widgets/group_copies_sheet.dart';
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
  // Items guardados para filtrado offline cuando el API falla
  List<LibraryItem> _offlineItems = const [];
  // Referencia al notifier para usar en dispose (ref no es válido ahí)
  late final LibraryNotifier _notifier;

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
    if (_isOfflineSearch && _lastQuery.isNotEmpty) {
      return _offlineItems.where((item) => _fuzzyMatch(item.cardName, _lastQuery)).toList();
    }
    return ref.read(libraryNotifierProvider).items;
  }

  @override
  void initState() {
    super.initState();
    _notifier = ref.read(libraryNotifierProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Resetear búsqueda anterior antes de cargar
      // (no se puede en initState porque Riverpod no permite modificar providers durante build)
      _notifier.clearSearch();
      _notifier.loadFirstPage();
      _notifier.loadLocations();
      _notifier.loadStats();
    });

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _searchDebounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 400), () async {
      if (!mounted) return;
      _lastQuery = query.trim();
      // Guardar items actuales antes de la búsqueda para fallback offline
      final savedItems = ref.read(libraryNotifierProvider).items;
      setState(() => _isOfflineSearch = false);
      final notifier = ref.read(libraryNotifierProvider.notifier);
      await notifier.loadFirstPage(search: _lastQuery);
      if (!mounted) return;
      final error = ref.read(libraryNotifierProvider).error;
      if (error != null) {
        setState(() {
          _isOfflineSearch = true;
          _offlineItems = savedItems;
        });
      }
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
          SnackBar(
            content: Text(context.l10n.msgCardDeleted),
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

  /// Agrupa ítems por catalogCardId (misma impresión, distinto idioma/condición/foil)
  List<List<LibraryItem>> _groupItems(List<LibraryItem> items) {
    final Map<String, List<LibraryItem>> groups = {};
    for (final item in items) {
      (groups[item.catalogCardId] ??= []).add(item);
    }
    return groups.values.toList();
  }

  void _openGroupDetail(List<LibraryItem> group) {
    if (group.length == 1) {
      context.push('/collection/${group.first.id}');
    } else {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (_) => GroupCopiesSheet(items: group),
      );
    }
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
            Text(context.l10n.appTitle),
            if (libraryState.total > 0)
              Text(
                context.l10n.labelCardCount(libraryState.total),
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
                tooltip: context.l10n.labelFilters,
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
                    Text(user?.email ?? context.l10n.actionLogout),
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
        label: Text(context.l10n.actionAdd),
      ),
      body: _buildBody(libraryState),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: TextField(
        controller: _searchController,
        onChanged: _onSearchChanged,
        decoration: InputDecoration(
          hintText: context.l10n.hintSearchCard,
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
          contentPadding:
              const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
        ),
      ),
    );
  }

  Widget _buildBody(LibraryState state) {
    // Carga inicial: solo spinner
    if (state.isLoading && state.items.isEmpty && _lastQuery.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    // Error sin items ni búsqueda activa
    if (state.error != null && state.items.isEmpty && _lastQuery.isEmpty) {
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
              child: Text(context.l10n.actionRetry),
            ),
          ],
        ),
      );
    }

    // Colección vacía sin búsqueda activa
    if (state.items.isEmpty && _lastQuery.isEmpty && !_isOfflineSearch) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.style_outlined,
                size: 64,
                color: Theme.of(context).colorScheme.onSurfaceVariant),
            const SizedBox(height: 16),
            Text(context.l10n.msgEmptyCollection,
                style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 8),
            Text(
              context.l10n.msgEmptyCollectionHint,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      );
    }

    // A partir de aquí siempre mostramos search bar + contenido
    final displayItems = _displayItems;

    return Column(
      children: [
        _buildSearchBar(),
        // Banner offline
        if (_isOfflineSearch && _lastQuery.isNotEmpty)
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            child: Row(
              children: [
                Icon(Icons.wifi_off,
                    size: 14,
                    color:
                        Theme.of(context).colorScheme.onSurfaceVariant),
                const SizedBox(width: 4),
                Text(
                  context.l10n.msgOfflineResults,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        // Contenido principal
        Expanded(child: _buildContent(state, displayItems)),
      ],
    );
  }

  Widget _buildContent(LibraryState state, List<LibraryItem> displayItems) {
    // Búsqueda sin resultados
    if (displayItems.isEmpty && _lastQuery.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off,
                size: 64,
                color: Theme.of(context).colorScheme.onSurfaceVariant),
            const SizedBox(height: 16),
            Text(
              context.l10n.msgNoResultsFor(_lastQuery),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      );
    }

    // Cargando búsqueda
    if (state.isLoading && displayItems.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    final groupedItems = _groupItems(displayItems);

    return LayoutBuilder(
      builder: (context, constraints) {
        final columnCount = _getColumnCount(constraints.maxWidth);
        final horizontalPadding = columnCount > 1 ? 8.0 : 4.0;
        final crossAxisSpacing = columnCount > 1 ? 8.0 : 4.0;

        return RefreshIndicator(
          onRefresh: _onRefresh,
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              // Stats bar
              SliverToBoxAdapter(
                child: CollectionStatsBar(stats: state.stats),
              ),

              // Grid de cartas agrupadas por impresión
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
                      final group = groupedItems[index];
                      return ItemCard(
                        items: group,
                        onDelete: group.length == 1
                            ? () => _deleteItem(group.first.id)
                            : null,
                        onTap: () => _openGroupDetail(group),
                      );
                    },
                    childCount: groupedItems.length,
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

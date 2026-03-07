import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/library.dart';
import '../../../models/search.dart';
import '../../../providers/deck_provider.dart';
import '../../../providers/library_provider.dart';
import '../../../services/search_service.dart';
import '../../shared/widgets/card_image_viewer.dart';
import '../../shared/widgets/error_snackbar.dart';

enum ItemFormMode { add, edit }

class ItemFormSheet extends ConsumerStatefulWidget {
  final ItemFormMode mode;
  final LibraryItem? item;

  const ItemFormSheet.add({super.key})
      : mode = ItemFormMode.add,
        item = null;

  const ItemFormSheet.edit({super.key, required LibraryItem this.item})
      : mode = ItemFormMode.edit;

  @override
  ConsumerState<ItemFormSheet> createState() => _ItemFormSheetState();
}

class _ItemFormSheetState extends ConsumerState<ItemFormSheet> {
  // Search state (add mode)
  final _searchController = TextEditingController();
  Timer? _debounce;
  List<CardSearchResult> _searchResults = [];
  bool _isSearching = false;
  CardSearchResult? _selectedCard;
  List<CardVersion> _versions = [];
  bool _isLoadingVersions = false;
  CardVersion? _selectedVersion;

  // Edition picker state (edit mode)
  bool _showVersionPicker = false;

  // Form fields
  int _quantity = 1;
  String? _condition;
  String? _language;
  bool _isFoil = false;
  bool _isSideboard = false;
  String? _locationId;
  String? _deckId;
  bool _isSaving = false;

  static const _conditions = [
    (null, 'Sin especificar'),
    ('mint', 'Mint'),
    ('near_mint', 'Near Mint'),
    ('lightly_played', 'Lightly Played'),
    ('played', 'Mod. Played'),
    ('heavily_played', 'Heavily Played'),
    ('damaged', 'Damaged'),
  ];

  static const _languages = [
    (null, 'Sin especificar'),
    ('en', 'Inglés'),
    ('es', 'Español'),
    ('fr', 'Francés'),
    ('de', 'Alemán'),
    ('it', 'Italiano'),
    ('pt', 'Portugués'),
    ('ja', 'Japonés'),
    ('ko', 'Coreano'),
    ('ru', 'Ruso'),
    ('zhs', 'Chino Simplificado'),
    ('zht', 'Chino Tradicional'),
  ];

  @override
  void initState() {
    super.initState();
    if (widget.mode == ItemFormMode.edit && widget.item != null) {
      final item = widget.item!;
      _quantity = item.quantity;
      _condition = item.condition;
      _language = item.language;
      _isFoil = item.isFoil;
      _isSideboard = item.isSideboard;
      _locationId = item.locationId;
      _deckId = item.deckId;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(deckNotifierProvider.notifier).loadAll();
      if (widget.mode == ItemFormMode.edit && widget.item != null) {
        _loadEditVersions(widget.item!.cardName, widget.item!.catalogCardId);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _loadEditVersions(String cardName, String currentCatalogId) async {
    setState(() => _isLoadingVersions = true);
    try {
      final versions = await ref.read(searchServiceProvider).getCardVersions(cardName);
      if (mounted) {
        final current = versions.where((v) => v.id == currentCatalogId).firstOrNull
            ?? (versions.isNotEmpty ? versions.first : null);
        setState(() {
          _versions = versions;
          _selectedVersion = current;
          _isLoadingVersions = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingVersions = false);
    }
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    if (query.length < 2) {
      setState(() => _searchResults = []);
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 300), () async {
      setState(() => _isSearching = true);
      try {
        final results = await ref
            .read(searchServiceProvider)
            .getCardNames(query, limit: 10);
        if (mounted) setState(() => _searchResults = results);
      } catch (_) {
        if (mounted) setState(() => _searchResults = []);
      } finally {
        if (mounted) setState(() => _isSearching = false);
      }
    });
  }

  Future<void> _selectCard(CardSearchResult card) async {
    setState(() {
      _selectedCard = card;
      _searchResults = [];
      _searchController.text = card.name;
      _isLoadingVersions = true;
      _versions = [];
      _selectedVersion = null;
    });
    try {
      final versions =
          await ref.read(searchServiceProvider).getCardVersions(card.name);
      if (mounted) {
        setState(() {
          _versions = versions;
          _selectedVersion = versions.isNotEmpty ? versions.first : null;
          _isLoadingVersions = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingVersions = false);
    }
  }

  Future<void> _save() async {
    if (widget.mode == ItemFormMode.add) {
      if (_selectedVersion == null) {
        showErrorSnackBar(context,
            Exception('Seleccioná una carta y versión antes de guardar'));
        return;
      }
      setState(() => _isSaving = true);
      try {
        final req = AddLibraryItemRequest(
          catalogCardId: _selectedVersion!.id,
          quantity: _quantity,
          condition: _condition,
          language: _language,
          isFoil: _isFoil,
          isSideboard: _isSideboard,
          locationId: _locationId,
          deckId: _deckId,
        );
        await ref.read(libraryNotifierProvider.notifier).addItem(req);
        if (mounted) {
          HapticFeedback.mediumImpact();
          Navigator.of(context).pop();
          showSuccessSnackBar(context, '✓ Carta agregada a tu colección');
        }
      } catch (e) {
        if (mounted) {
          setState(() => _isSaving = false);
          showErrorSnackBar(context, e);
        }
      }
    } else {
      setState(() => _isSaving = true);
      try {
        final changedEditionId =
            _selectedVersion != null && _selectedVersion!.id != widget.item!.catalogCardId
                ? _selectedVersion!.id
                : null;
        final req = UpdateLibraryItemRequest(
          quantity: _quantity,
          condition: _condition,
          language: _language,
          isFoil: _isFoil,
          isSideboard: _isSideboard,
          locationId: _locationId,
          deckId: _deckId,
          catalogCardId: changedEditionId,
        );
        await ref
            .read(libraryNotifierProvider.notifier)
            .updateItem(widget.item!.id, req);
        if (mounted) {
          HapticFeedback.lightImpact();
          Navigator.of(context).pop();
          showSuccessSnackBar(context, '✓ Cambios guardados');
        }
      } catch (e) {
        if (mounted) {
          setState(() => _isSaving = false);
          showErrorSnackBar(context, e);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final locations = ref.watch(libraryNotifierProvider).locations;
    final decks = ref.watch(deckNotifierProvider).items;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    widget.mode == ItemFormMode.add
                        ? 'Agregar carta'
                        : 'Editar carta',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Card selection (add mode) or card name (edit mode)
              if (widget.mode == ItemFormMode.add) ...[
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    labelText: 'Buscar carta',
                    hintText: 'Escribí el nombre...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _isSearching
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: Padding(
                              padding: EdgeInsets.all(12),
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        : null,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: _onSearchChanged,
                ),
                if (_searchResults.isNotEmpty)
                  Container(
                    constraints: const BoxConstraints(maxHeight: 200),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _searchResults.length,
                      itemBuilder: (ctx, i) {
                        final result = _searchResults[i];
                        return ListTile(
                          dense: true,
                          title: Text(result.name),
                          subtitle: Text('${result.printCount} versiones'),
                          onTap: () => _selectCard(result),
                        );
                      },
                    ),
                  ),
                if (_selectedCard != null) ...[
                  const SizedBox(height: 8),
                  if (_isLoadingVersions)
                    const Center(child: CircularProgressIndicator())
                  else if (_versions.isNotEmpty)
                    _VersionSelector(
                      versions: _versions,
                      selected: _selectedVersion,
                      onSelected: (v) => setState(() => _selectedVersion = v),
                      cardName: _selectedCard!.name,
                    ),
                ],
              ] else ...[
                Text(
                  widget.item?.cardName ?? '',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 4),
                if (_isLoadingVersions)
                  const SizedBox(
                    height: 16,
                    width: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else ...[
                  if (_selectedVersion != null)
                    Text(
                      '${_selectedVersion!.setCode.toUpperCase()} · #${_selectedVersion!.collectorNumber}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  if (_versions.isNotEmpty)
                    TextButton.icon(
                      onPressed: () =>
                          setState(() => _showVersionPicker = !_showVersionPicker),
                      icon: Icon(
                        _showVersionPicker ? Icons.close : Icons.swap_horiz,
                        size: 16,
                      ),
                      label: Text(_showVersionPicker ? 'Cancelar' : 'Cambiar edición'),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  if (_showVersionPicker && _versions.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    _VersionSelector(
                      versions: _versions,
                      selected: _selectedVersion,
                      onSelected: (v) => setState(() {
                        _selectedVersion = v;
                        _showVersionPicker = false;
                      }),
                      cardName: widget.item!.cardName,
                    ),
                  ],
                ],
              ],

              const SizedBox(height: 16),

              // Quantity
              const _FormLabel(label: 'Cantidad'),
              const SizedBox(height: 8),
              Row(
                children: [
                  IconButton.outlined(
                    onPressed: _quantity > 1
                        ? () => setState(() => _quantity--)
                        : null,
                    icon: const Icon(Icons.remove),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '$_quantity',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(width: 16),
                  IconButton.outlined(
                    onPressed: () => setState(() => _quantity++),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Condition
              const _FormLabel(label: 'Condición'),
              const SizedBox(height: 8),
              DropdownButtonFormField<String?>(
                value: _condition,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: [
                  for (final (value, label) in _conditions)
                    DropdownMenuItem(value: value, child: Text(label)),
                ],
                onChanged: (v) => setState(() => _condition = v),
              ),

              const SizedBox(height: 16),

              // Language
              const _FormLabel(label: 'Idioma'),
              const SizedBox(height: 8),
              DropdownButtonFormField<String?>(
                value: _language,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: [
                  for (final (value, label) in _languages)
                    DropdownMenuItem(value: value, child: Text(label)),
                ],
                onChanged: (v) => setState(() => _language = v),
              ),

              const SizedBox(height: 8),

              // Foil
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('✨ Foil'),
                value: _isFoil,
                onChanged: (v) => setState(() => _isFoil = v),
              ),

              // Sideboard (only when a deck is selected)
              if (_deckId != null)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('📋 Sideboard'),
                  subtitle: const Text('Marcar como carta de sideboard'),
                  value: _isSideboard,
                  onChanged: (v) => setState(() => _isSideboard = v),
                ),

              // Location
              if (locations.isNotEmpty) ...[
                const _FormLabel(label: 'Ubicación'),
                const SizedBox(height: 8),
                DropdownButtonFormField<String?>(
                  value: _locationId,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: [
                    const DropdownMenuItem(
                        value: null, child: Text('Sin ubicación')),
                    for (final loc in locations)
                      DropdownMenuItem(value: loc.id, child: Text(loc.name)),
                  ],
                  onChanged: (v) => setState(() {
                    _locationId = v;
                    if (v != null) _deckId = null;
                  }),
                ),
              ],
              // Deck
              if (decks.isNotEmpty) ...[
                const SizedBox(height: 16),
                const _FormLabel(label: 'Mazo'),
                const SizedBox(height: 8),
                DropdownButtonFormField<String?>(
                  value: _deckId,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('Sin mazo')),
                    for (final deck in decks)
                      DropdownMenuItem(value: deck.id, child: Text(deck.name)),
                  ],
                  onChanged: (v) => setState(() {
                    _deckId = v;
                    if (v != null) _locationId = null;
                  }),
                ),
              ],

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isSaving ? null : _save,
                  child: _isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Guardar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FormLabel extends StatelessWidget {
  final String label;
  const _FormLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(label, style: Theme.of(context).textTheme.labelLarge);
  }
}

class _VersionSelector extends StatelessWidget {
  final List<CardVersion> versions;
  final CardVersion? selected;
  final ValueChanged<CardVersion> onSelected;
  final String cardName;

  const _VersionSelector({
    required this.versions,
    required this.selected,
    required this.onSelected,
    required this.cardName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Versión', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: versions.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (ctx, i) {
              final version = versions[i];
              final isSelected = selected?.id == version.id;
              return GestureDetector(
                onTap: () => onSelected(version),
                onLongPress: () => CardImageViewer.show(
                  context,
                  imageUri: version.imageUri,
                  cardName: cardName,
                  setCode: version.setCode,
                  rarity: version.rarity,
                ),
                child: Container(
                  width: 72,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outline,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(7)),
                              child: version.imageUri != null
                                  ? CachedNetworkImage(
                                      imageUrl: version.imageUri!,
                                      fit: BoxFit.cover,
                                      placeholder: (_, __) => Container(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .surfaceContainerHighest,
                                      ),
                                      errorWidget: (_, __, ___) => const Icon(
                                          Icons.broken_image_outlined),
                                    )
                                  : Container(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .surfaceContainerHighest,
                                      child: const Icon(Icons.style_outlined),
                                    ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(4),
                            child: Text(
                              version.setCode.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      if (version.imageUri != null)
                        Positioned(
                          right: 2,
                          bottom: 18,
                          child: Icon(
                            Icons.zoom_in,
                            size: 12,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            'Mantener presionado para ver imagen',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ),
      ],
    );
  }
}

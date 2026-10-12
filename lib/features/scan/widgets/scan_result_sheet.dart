import 'dart:async';
import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../models/ocr.dart';
import '../../../models/search.dart';
import '../../../providers/scan_provider.dart';
import '../../../providers/search_provider.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../../shared/widgets/card_image_viewer.dart';
import '../../shared/widgets/error_snackbar.dart';
import 'card_match_list.dart';
import 'quick_add_form.dart';

enum _SheetView { search, versions, quickAdd }

class ScanResultSheet extends ConsumerStatefulWidget {
  final OcrResponse ocrResult;
  final Uint8List? capturedImage;
  final VoidCallback onScanAnother;
  final BatchConfig? batchConfig;

  const ScanResultSheet({
    super.key,
    required this.ocrResult,
    this.capturedImage,
    required this.onScanAnother,
    this.batchConfig,
  });

  @override
  ConsumerState<ScanResultSheet> createState() => _ScanResultSheetState();
}

class _ScanResultSheetState extends ConsumerState<ScanResultSheet> {
  _SheetView _view = _SheetView.search;

  // Search view state
  final _searchController = TextEditingController();
  Timer? _debounce;
  List<CardSearchResult> _searchResults = [];
  bool _isSearching = false;
  // VIT-108: el match exacto post-OCR (~0.3-0.8s) antes era mudo: el usuario
  // veía el sheet estático sin saber que algo pasaba.
  bool _isConfirming = false;

  // Selected card/version
  CardSearchResult? _selectedCard;
  List<CardVersion> _versions = [];
  bool _isLoadingVersions = false;
  CardVersion? _selectedVersion;

  @override
  void initState() {
    super.initState();

    // Pre-fill: canonical_name tiene prioridad sobre text
    final prefill = widget.ocrResult.canonicalName ?? widget.ocrResult.text;
    if (prefill.isNotEmpty) {
      _searchController.text = prefill;
    }

    // Intentar exact match si hay set_code + collector_number
    final setCode = widget.ocrResult.setInfo?.setCode;
    final collectorNum = widget.ocrResult.setInfo?.collectorNumber;
    if (setCode != null && collectorNum != null) {
      WidgetsBinding.instance
          .addPostFrameCallback((_) => _tryExactMatch(setCode, collectorNum));
    } else if (prefill.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _search(prefill));
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _tryExactMatch(String setCode, String collectorNumber) async {
    setState(() => _isConfirming = true);
    try {
      final version = await ref
          .read(searchNotifierProvider.notifier)
          .getCardBySet(setCode, collectorNumber);
      if (version != null && mounted) {
        setState(() {
          _selectedVersion = version;
          _view = _SheetView.quickAdd;
        });
        return;
      }
    } catch (e) {
      debugPrint('[ScanResult] Error buscando match exacto: $e');
    } finally {
      if (mounted) setState(() => _isConfirming = false);
    }
    // Exact match fallido → buscar por nombre
    final query = widget.ocrResult.canonicalName ?? widget.ocrResult.text;
    if (query.isNotEmpty) _search(query);
  }

  Future<void> _search(String query) async {
    if (query.length < 2) return;
    setState(() => _isSearching = true);
    try {
      final results = await ref
          .read(searchNotifierProvider.notifier)
          .getCardNames(query, limit: 10);
      if (mounted) {
        setState(() => _searchResults = results);
        if (results.length == 1) _selectCard(results.first);
      }
    } catch (e) {
      if (mounted) showErrorSnackBar(context, e);
    } finally {
      if (mounted) setState(() => _isSearching = false);
    }
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    if (query.length < 2) {
      setState(() => _searchResults = []);
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 350), () => _search(query));
  }

  Future<void> _selectCard(CardSearchResult card) async {
    setState(() {
      _selectedCard = card;
      _isLoadingVersions = true;
      _versions = [];
      _selectedVersion = null;
      _view = _SheetView.versions;
    });
    try {
      final versions = await ref
          .read(searchNotifierProvider.notifier)
          .getCardVersions(card.name);
      if (mounted) {
        final collectorNum = widget.ocrResult.setInfo?.collectorNumber;
        final setCode = widget.ocrResult.setInfo?.setCode;
        CardVersion? autoVersion;

        // 1. Filtrar por número de colección (más específico)
        if (collectorNum != null && versions.isNotEmpty) {
          final matches =
              versions.where((v) => v.collectorNumber == collectorNum).toList();
          if (matches.length == 1) autoVersion = matches.first;
        }

        // 2. Si no matcheó por número, filtrar por set
        if (autoVersion == null && setCode != null && versions.isNotEmpty) {
          final matches = versions
              .where((v) => v.setCode.toLowerCase() == setCode.toLowerCase())
              .toList();
          if (matches.length == 1) autoVersion = matches.first;
        }

        // 3. Si solo hay una versión disponible, seleccionarla directamente
        if (autoVersion == null && versions.length == 1) {
          autoVersion = versions.first;
        }

        setState(() {
          _versions = versions;
          _selectedVersion =
              autoVersion ?? (versions.isNotEmpty ? versions.first : null);
          _isLoadingVersions = false;
          if (autoVersion != null) _view = _SheetView.quickAdd;
        });
      }
    } catch (e) {
      debugPrint('[ScanResult] Error obteniendo versiones: $e');
      if (mounted) setState(() => _isLoadingVersions = false);
    }
  }

  void _onAdded() {
    Navigator.of(context).pop();
    showSuccessSnackBar(context, context.l10n.scanMsgCardAdded);
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            // Handle
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Título + navegación
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  if (_view != _SheetView.search)
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => setState(() {
                        _view = _view == _SheetView.quickAdd
                            ? _SheetView.versions
                            : _SheetView.search;
                      }),
                    ),
                  Expanded(
                    child: Text(
                      _viewTitle,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      widget.onScanAnother();
                    },
                    icon: const Icon(Icons.camera_alt, size: 18),
                    label: Text(context.l10n.actionAnother),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            Expanded(
              child: _buildCurrentView(scrollController),
            ),
          ],
        );
      },
    );
  }

  String get _viewTitle => switch (_view) {
        _SheetView.search => context.l10n.scanTitleIdentifyCard,
        _SheetView.versions =>
          _selectedCard?.name ?? context.l10n.scanTitleVersions,
        _SheetView.quickAdd => context.l10n.actionAddToCollection,
      };

  Widget _buildCurrentView(ScrollController scrollController) {
    switch (_view) {
      case _SheetView.search:
        return _buildSearchView(scrollController);
      case _SheetView.versions:
        return _buildVersionsView(scrollController);
      case _SheetView.quickAdd:
        return _buildQuickAddView();
    }
  }

  Widget _buildSearchView(ScrollController scrollController) {
    return SingleChildScrollView(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail imagen capturada
          if (widget.capturedImage != null) ...[
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.memory(
                  widget.capturedImage!,
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],

          // Campo de búsqueda pre-rellenado
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              labelText: context.l10n.labelCardName,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _isSearching
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : null,
              border: const OutlineInputBorder(),
            ),
            onChanged: _onSearchChanged,
            onSubmitted: _search,
          ),

          if (widget.ocrResult.detectedLanguage != null &&
              widget.ocrResult.detectedLanguage != 'en') ...[
            const SizedBox(height: 6),
            Text(
              context.l10n
                  .scanMsgDetectedLanguage(widget.ocrResult.detectedLanguage!),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],

          if (_isConfirming) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 8),
                Text(
                  context.l10n.scanMsgConfirming,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ],

          const SizedBox(height: 12),

          CardMatchList(
            results: _searchResults,
            isLoading: _isSearching,
            query: _searchController.text,
            onTap: _selectCard,
          ),
        ],
      ),
    );
  }

  Widget _buildVersionsView(ScrollController scrollController) {
    if (_isLoadingVersions) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_versions.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.search_off, size: 48),
              const SizedBox(height: 8),
              Text(context.l10n.scanMsgNoVersions),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => setState(() => _view = _SheetView.search),
                child: Text(context.l10n.actionSearchAnotherCard),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      itemCount: _versions.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, i) {
        final version = _versions[i];
        final isSelected = _selectedVersion?.id == version.id;
        final cardName = _selectedCard?.name ??
            widget.ocrResult.canonicalName ??
            widget.ocrResult.text;
        return ListTile(
          selected: isSelected,
          leading: GestureDetector(
            onTap: () => CardImageViewer.show(
              context,
              imageUri: version.imageUri,
              cardName: cardName,
              setCode: version.setCode,
              rarity: version.rarity,
            ),
            child: version.imageUri != null
                ? Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: CachedNetworkImage(
                          imageUrl: version.imageUri!,
                          width: 36,
                          height: 50,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(
                            width: 36,
                            height: 50,
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest,
                          ),
                          errorWidget: (_, __, ___) =>
                              const Icon(Icons.style_outlined),
                        ),
                      ),
                      Positioned(
                        right: 2,
                        bottom: 2,
                        child: Icon(
                          Icons.zoom_in,
                          size: 14,
                          color: VitrioleColors.textPrimary.withOpacity(0.9),
                        ),
                      ),
                    ],
                  )
                : const Icon(Icons.style_outlined),
          ),
          title: Text(
              '${version.setCode.toUpperCase()} · #${version.collectorNumber}'),
          subtitle: Text(version.setName ?? ''),
          trailing: Text(
            version.rarity ?? '',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          onTap: () => setState(() {
            _selectedVersion = version;
            _view = _SheetView.quickAdd;
          }),
        );
      },
    );
  }

  Widget _buildQuickAddView() {
    if (_selectedVersion == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final cardName = _selectedCard?.name ??
        widget.ocrResult.canonicalName ??
        widget.ocrResult.text;
    return QuickAddForm(
      version: _selectedVersion!,
      cardName: cardName,
      capturedImage: widget.capturedImage,
      batchConfig: widget.batchConfig,
      detectedLanguage: widget.ocrResult.detectedLanguage,
      onChangeCard: () => setState(() => _view = _SheetView.search),
      onAdded: _onAdded,
    );
  }
}

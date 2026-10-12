import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../core/constants/card_constants.dart';
import '../../../core/theme/vitriol_theme.dart';
import '../../../models/library.dart';
import '../../../models/search.dart';
import '../../../providers/deck_provider.dart';
import '../../../providers/library_provider.dart';
import '../../../providers/scan_provider.dart';
import '../../shared/widgets/card_image_viewer.dart';
import '../../shared/widgets/error_snackbar.dart';

class QuickAddForm extends ConsumerStatefulWidget {
  final CardVersion version;
  final String cardName;
  final Uint8List? capturedImage;
  final BatchConfig? batchConfig;
  final String? detectedLanguage;
  final VoidCallback onChangeCard;
  final VoidCallback onAdded;

  const QuickAddForm({
    super.key,
    required this.version,
    required this.cardName,
    this.capturedImage,
    this.batchConfig,
    this.detectedLanguage,
    required this.onChangeCard,
    required this.onAdded,
  });

  @override
  ConsumerState<QuickAddForm> createState() => _QuickAddFormState();
}

class _QuickAddFormState extends ConsumerState<QuickAddForm> {
  int _quantity = 1;
  String? _condition;
  bool _isFoil = false;
  String? _locationId;
  String? _deckId;
  late String _language;
  bool _isSaving = false;

  static List<(String, String)> _languages(BuildContext context) => [
        ('en', context.l10n.labelLanguageEn),
        ('es', context.l10n.labelLanguageEs),
        ('fr', context.l10n.labelLanguageFr),
        ('de', context.l10n.labelLanguageDe),
        ('it', context.l10n.labelLanguageIt),
        ('pt', context.l10n.labelLanguagePt),
        ('ja', context.l10n.labelLanguageJa),
        ('ko', context.l10n.labelLanguageKo),
        ('ru', context.l10n.labelLanguageRu),
        ('zhs', context.l10n.labelLanguageZhs),
        ('zht', context.l10n.labelLanguageZht),
      ];

  @override
  void initState() {
    super.initState();
    _language = widget.detectedLanguage ?? 'en';
    // Aplicar defaults del batch config si está activo
    final batch = widget.batchConfig;
    if (batch != null) {
      _locationId = batch.locationId;
      _deckId = batch.deckId;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(deckNotifierProvider.notifier).loadAll();
      ref.read(libraryNotifierProvider.notifier).loadLocations();
    });
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);
    try {
      final req = AddLibraryItemRequest(
        catalogCardId: widget.version.id,
        quantity: _quantity,
        condition: _condition,
        isFoil: _isFoil,
        language: _language,
        locationId: _locationId,
        deckId: _deckId,
      );
      await ref.read(libraryNotifierProvider.notifier).addItem(req);
      ref.read(scanNotifierProvider.notifier).incrementAdded();
      if (mounted) {
        HapticFeedback.mediumImpact();
        widget.onAdded();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        showErrorSnackBar(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final locations = ref.watch(libraryNotifierProvider).locations;
    final decks = ref.watch(deckNotifierProvider).items;

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Card info header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => CardImageViewer.show(
                  context,
                  imageUri: widget.version.imageUri,
                  cardName: widget.cardName,
                  setCode: widget.version.setCode,
                  rarity: widget.version.rarity,
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: widget.version.imageUri != null
                          ? CachedNetworkImage(
                              imageUrl: widget.version.imageUri!,
                              width: 60,
                              height: 84,
                              fit: BoxFit.cover,
                              placeholder: (_, __) => Container(
                                width: 60,
                                height: 84,
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest,
                              ),
                              errorWidget: (_, __, ___) =>
                                  const Icon(Icons.style_outlined),
                            )
                          : Container(
                              width: 60,
                              height: 84,
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest,
                              child: const Icon(Icons.style_outlined),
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
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.cardName,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${widget.version.setCode.toUpperCase()} · #${widget.version.collectorNumber}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      widget.version.rarity ?? '',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: widget.onChangeCard,
                child: Text(context.l10n.actionChange),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),

          // Cantidad
          Text(context.l10n.labelQuantity,
              style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
          Row(
            children: [
              IconButton.outlined(
                onPressed:
                    _quantity > 1 ? () => setState(() => _quantity--) : null,
                icon: const Icon(Icons.remove),
              ),
              const SizedBox(width: 16),
              Text('$_quantity',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(width: 16),
              IconButton.outlined(
                onPressed:
                    _quantity < 100 ? () => setState(() => _quantity++) : null,
                icon: const Icon(Icons.add),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Condición
          Text(context.l10n.labelCondition,
              style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
          DropdownButtonFormField<String?>(
            value: _condition,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: [
              for (final (value, label) in buildCardConditions(context))
                DropdownMenuItem(value: value, child: Text(label)),
            ],
            onChanged: (v) => setState(() => _condition = v),
          ),

          // Foil
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('✨ Foil'),
            value: _isFoil,
            onChanged: (v) => setState(() => _isFoil = v),
          ),

          // Idioma
          Text(context.l10n.labelLanguage,
              style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _language,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: [
              for (final (value, label) in _languages(context))
                DropdownMenuItem(value: value, child: Text(label)),
            ],
            onChanged: (v) => setState(() => _language = v ?? 'en'),
          ),
          const SizedBox(height: 16),

          // Ubicación
          if (locations.isNotEmpty) ...[
            Text(context.l10n.labelLocation,
                style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            DropdownButtonFormField<String?>(
              value: _locationId,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              items: [
                DropdownMenuItem(
                    value: null, child: Text(context.l10n.labelNoLocation)),
                for (final loc in locations)
                  DropdownMenuItem(value: loc.id, child: Text(loc.name)),
              ],
              onChanged: (v) => setState(() {
                _locationId = v;
                if (v != null) _deckId = null;
              }),
            ),
            const SizedBox(height: 16),
          ],

          // Mazo
          if (decks.isNotEmpty) ...[
            Text(context.l10n.labelDeck,
                style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            DropdownButtonFormField<String?>(
              value: _deckId,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              items: [
                DropdownMenuItem(
                    value: null, child: Text(context.l10n.labelNoDeck)),
                for (final deck in decks)
                  DropdownMenuItem(value: deck.id, child: Text(deck.name)),
              ],
              onChanged: (v) => setState(() {
                _deckId = v;
                if (v != null) _locationId = null;
              }),
            ),
            const SizedBox(height: 16),
          ],

          const SizedBox(height: 8),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _isSaving ? null : _save,
              icon: _isSaving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: VitrioleColors.surfaceDeepest),
                    )
                  : const Icon(Icons.add),
              label: Text(
                _isSaving
                    ? context.l10n.actionAdding
                    : context.l10n.actionAddToCollection,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

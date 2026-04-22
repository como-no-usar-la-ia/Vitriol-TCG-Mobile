import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../providers/deck_provider.dart';
import '../../../providers/library_provider.dart';
import '../../../providers/scan_provider.dart';

class BatchConfigSheet extends ConsumerStatefulWidget {
  const BatchConfigSheet({super.key});

  @override
  ConsumerState<BatchConfigSheet> createState() => _BatchConfigSheetState();
}

class _BatchConfigSheetState extends ConsumerState<BatchConfigSheet> {
  String? _selectedLocationId;
  String? _selectedLocationName;
  String? _selectedDeckId;
  String? _selectedDeckName;

  @override
  void initState() {
    super.initState();
    final currentBatch = ref.read(scanNotifierProvider).batchConfig;
    _selectedLocationId = currentBatch?.locationId;
    _selectedLocationName = currentBatch?.locationName;
    _selectedDeckId = currentBatch?.deckId;
    _selectedDeckName = currentBatch?.deckName;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(libraryNotifierProvider.notifier).loadLocations();
      ref.read(deckNotifierProvider.notifier).loadAll();
    });
  }

  void _apply() {
    final config = BatchConfig(
      locationId: _selectedLocationId,
      locationName: _selectedLocationName,
      deckId: _selectedDeckId,
      deckName: _selectedDeckName,
    );
    ref.read(scanNotifierProvider.notifier).setBatchConfig(config);
    Navigator.of(context).pop();
  }

  void _clear() {
    ref.read(scanNotifierProvider.notifier).clearBatchConfig();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final locations = ref.watch(libraryNotifierProvider).locations;
    final decks = ref.watch(deckNotifierProvider).items;

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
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

            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(Icons.inventory_2_outlined),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      context.l10n.scanTitleConfigureBatch,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  TextButton(
                    onPressed: _clear,
                    child: Text(context.l10n.actionRemove),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // Content
            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.scanMsgBatchExplanation,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 24),

                    // Ubicación
                    Text(
                      context.l10n.labelContainer,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String?>(
                      value: _selectedLocationId,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        hintText: context.l10n.hintNoContainer,
                      ),
                      items: [
                        DropdownMenuItem(
                          value: null,
                          child: Text(context.l10n.labelNone),
                        ),
                        for (final loc in locations)
                          DropdownMenuItem(
                            value: loc.id,
                            child: Text(loc.name),
                          ),
                      ],
                      onChanged: (v) {
                        setState(() {
                          _selectedLocationId = v;
                          _selectedLocationName = v != null
                              ? locations.firstWhere((l) => l.id == v).name
                              : null;
                          // Si elijo ubicación, quito mazo (no pueden ser ambos)
                          if (v != null) {
                            _selectedDeckId = null;
                            _selectedDeckName = null;
                          }
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    // Mazo
                    Text(
                      context.l10n.labelDeck,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String?>(
                      value: _selectedDeckId,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        hintText: context.l10n.hintNoDeck,
                      ),
                      items: [
                        DropdownMenuItem(
                          value: null,
                          child: Text(context.l10n.labelNone),
                        ),
                        for (final deck in decks)
                          DropdownMenuItem(
                            value: deck.id,
                            child: Text(deck.name),
                          ),
                      ],
                      onChanged: (v) {
                        setState(() {
                          _selectedDeckId = v;
                          _selectedDeckName = v != null
                              ? decks.firstWhere((d) => d.id == v).name
                              : null;
                          // Si elijo mazo, quito ubicación
                          if (v != null) {
                            _selectedLocationId = null;
                            _selectedLocationName = null;
                          }
                        });
                      },
                    ),

                    const SizedBox(height: 32),

                    // Apply button
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: (_selectedLocationId != null ||
                                _selectedDeckId != null)
                            ? _apply
                            : null,
                        icon: const Icon(Icons.check),
                        label: Text(context.l10n.actionActivateBatch),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

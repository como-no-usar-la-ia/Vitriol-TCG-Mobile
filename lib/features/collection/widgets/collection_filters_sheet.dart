import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/library_provider.dart';

class CollectionFiltersSheet extends ConsumerStatefulWidget {
  const CollectionFiltersSheet({super.key});

  @override
  ConsumerState<CollectionFiltersSheet> createState() =>
      _CollectionFiltersSheetState();
}

class _CollectionFiltersSheetState
    extends ConsumerState<CollectionFiltersSheet> {
  String? _condition;
  bool? _foil;
  String? _locationId;

  static const _conditions = [
    ('mint', 'Mint'),
    ('near_mint', 'Near Mint'),
    ('lightly_played', 'Lightly Played'),
    ('moderately_played', 'Mod. Played'),
    ('heavily_played', 'Heavily Played'),
    ('damaged', 'Damaged'),
  ];

  @override
  void initState() {
    super.initState();
    final state = ref.read(libraryNotifierProvider);
    _condition = state.filterCondition;
    _foil = state.filterFoil;
    _locationId = state.filterLocationId;
  }

  void _apply() {
    ref.read(libraryNotifierProvider.notifier).applyFilters(
          condition: _condition,
          foil: _foil,
          locationId: _locationId,
        );
    Navigator.of(context).pop();
  }

  void _clear() {
    ref.read(libraryNotifierProvider.notifier).clearFilters();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final locations = ref.watch(libraryNotifierProvider).locations;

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
                    'Filtros',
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
              Text('Condición',
                  style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  FilterChip(
                    label: const Text('Todas'),
                    selected: _condition == null,
                    onSelected: (_) => setState(() => _condition = null),
                  ),
                  for (final (value, label) in _conditions)
                    FilterChip(
                      label: Text(label),
                      selected: _condition == value,
                      onSelected: (_) => setState(() => _condition = value),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Foil', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  FilterChip(
                    label: const Text('Todas'),
                    selected: _foil == null,
                    onSelected: (_) => setState(() => _foil = null),
                  ),
                  FilterChip(
                    label: const Text('Solo Foil'),
                    selected: _foil == true,
                    onSelected: (_) => setState(() => _foil = true),
                  ),
                  FilterChip(
                    label: const Text('No Foil'),
                    selected: _foil == false,
                    onSelected: (_) => setState(() => _foil = false),
                  ),
                ],
              ),
              if (locations.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text('Ubicación',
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
                    const DropdownMenuItem(
                      value: null,
                      child: Text('Todas las ubicaciones'),
                    ),
                    for (final loc in locations)
                      DropdownMenuItem(
                        value: loc.id,
                        child: Text(loc.name),
                      ),
                  ],
                  onChanged: (v) => setState(() => _locationId = v),
                ),
              ],
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _clear,
                      child: const Text('Limpiar filtros'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _apply,
                      child: const Text('Aplicar'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

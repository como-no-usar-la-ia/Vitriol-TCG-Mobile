import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/deck_card.dart';
import '../../../providers/deck_provider.dart';
import '../../../providers/search_provider.dart';
import '../../shared/widgets/error_snackbar.dart';

const _basicLands = [
  ('Plains', 'Llanura', '🏔️'),
  ('Island', 'Isla', '🌊'),
  ('Swamp', 'Pantano', '🌿'),
  ('Mountain', 'Montaña', '🌋'),
  ('Forest', 'Bosque', '🌲'),
];

class BasicLandsSheet extends ConsumerStatefulWidget {
  final String deckId;

  const BasicLandsSheet({super.key, required this.deckId});

  @override
  ConsumerState<BasicLandsSheet> createState() => _BasicLandsSheetState();
}

class _BasicLandsSheetState extends ConsumerState<BasicLandsSheet> {
  final _existing = List<int>.filled(_basicLands.length, 0);
  final _counts = List<int>.filled(_basicLands.length, 0);
  bool _loadingExisting = true;
  bool _saving = false;

  int get _total => _counts.fold(0, (a, b) => a + b);

  @override
  void initState() {
    super.initState();
    _loadExisting();
  }

  Future<void> _loadExisting() async {
    try {
      final data = await ref
          .read(deckNotifierProvider.notifier)
          .loadDeckCards(widget.deckId, limit: 200);
      if (!mounted) return;
      for (var i = 0; i < _basicLands.length; i++) {
        final name = _basicLands[i].$1;
        _existing[i] = data.items
            .where((card) => card.cardName == name)
            .fold(0, (sum, card) => sum + card.quantity);
      }
    } catch (e) {
      debugPrint('[BasicLands] Error cargando tierras existentes: $e');
    } finally {
      if (mounted) setState(() => _loadingExisting = false);
    }
  }

  Future<void> _confirm() async {
    final toAdd = <(String name, int qty)>[];
    for (var i = 0; i < _basicLands.length; i++) {
      if (_counts[i] > 0) toAdd.add((_basicLands[i].$1, _counts[i]));
    }
    if (toAdd.isEmpty) return;

    setState(() => _saving = true);

    final searchNotifier = ref.read(searchNotifierProvider.notifier);
    final deckNotifier = ref.read(deckNotifierProvider.notifier);
    var added = 0;
    final errors = <String>[];

    for (final (name, qty) in toAdd) {
      try {
        final versions = await searchNotifier.getCardVersions(name);
        if (versions.isEmpty) {
          errors.add(name);
          continue;
        }
        await deckNotifier.addDeckCard(
          widget.deckId,
          DeckCardCreateRequest(
            catalogItemId: versions.first.id as String? ?? '',
            quantity: qty,
          ),
        );
        added += qty;
      } catch (e) {
        debugPrint('[BasicLands] Error agregando tierra: $e');
        errors.add(name);
      }
    }

    if (!mounted) return;
    setState(() => _saving = false);
    Navigator.of(context).pop();

    if (errors.isEmpty) {
      showSuccessSnackBar(context, '✓ $added tierras agregadas al mazo');
    } else {
      showErrorSnackBar(
        context,
        Exception('Agregadas $added tierras. Errores: ${errors.join(', ')}'),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Agregar tierras básicas',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            'Usá +/- para agregar más. Para elegir el arte, escaneá la carta.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 16),
          if (_loadingExisting)
            const Center(child: CircularProgressIndicator())
          else ...[
            for (var i = 0; i < _basicLands.length; i++) ...[
              LandCounter(
                emoji: _basicLands[i].$3,
                name: _basicLands[i].$2,
                existing: _existing[i],
                count: _counts[i],
                onChanged: (v) => setState(() => _counts[i] = v),
              ),
              if (i < _basicLands.length - 1) const Divider(height: 8),
            ],
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _saving || _total == 0 || _loadingExisting ? null : _confirm,
              child: _saving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_total == 0
                      ? 'Elegí cuántas agregar'
                      : 'Agregar $_total tierras'),
            ),
          ),
        ],
      ),
    );
  }
}

class LandCounter extends StatelessWidget {
  final String emoji;
  final String name;
  final int existing;
  final int count;
  final ValueChanged<int> onChanged;

  const LandCounter({
    super.key,
    required this.emoji,
    required this.name,
    required this.existing,
    required this.count,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: Theme.of(context).textTheme.bodyLarge),
                if (existing > 0)
                  Text(
                    'En el mazo: $existing',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: count > 0 ? () => onChanged(count - 1) : null,
          ),
          SizedBox(
            width: 32,
            child: Text(
              '$count',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => onChanged(count + 1),
          ),
        ],
      ),
    );
  }
}

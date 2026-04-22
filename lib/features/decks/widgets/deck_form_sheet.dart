import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../models/deck.dart';
import '../../../models/game.dart';
import '../../../providers/deck_provider.dart';
import '../../../providers/game_provider.dart';
import '../../../providers/location_provider.dart';
import '../../shared/widgets/error_snackbar.dart';

class DeckFormSheet extends ConsumerStatefulWidget {
  final Deck? deck;

  const DeckFormSheet.add({super.key}) : deck = null;
  const DeckFormSheet.edit({super.key, required Deck this.deck});

  @override
  ConsumerState<DeckFormSheet> createState() => _DeckFormSheetState();
}

class _DeckFormSheetState extends ConsumerState<DeckFormSheet> {
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  bool _isEdit = false;
  bool _isSaving = false;

  List<Game> _games = [];
  List<GameFormat> _formats = [];
  bool _loadingGames = true;
  bool _loadingFormats = false;

  String? _selectedGameId;
  String? _selectedFormatId;
  String? _selectedLocationId;

  // Track initial values to detect changes
  String? _initialFormatId;
  String? _initialLocationId;

  @override
  void initState() {
    super.initState();
    _isEdit = widget.deck != null;
    if (_isEdit) {
      final d = widget.deck!;
      _nameController.text = d.name;
      _descriptionController.text = d.description ?? '';
      _selectedGameId = d.gameId;
      _selectedFormatId = d.formatId;
      _selectedLocationId = d.locationId;
      // Store initial values
      _initialFormatId = d.formatId;
      _initialLocationId = d.locationId;
    }
    _loadGames();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _loadGames() async {
    setState(() => _loadingGames = true);
    try {
      final games = await ref.read(gameNotifierProvider).loadGames();
      if (mounted) {
        setState(() => _games = games);
        if (_selectedGameId != null) {
          await _loadFormats(_selectedGameId!);
        }
      }
    } catch (e) {
      debugPrint('[DeckForm] Error cargando juegos: $e');
    } finally {
      if (mounted) setState(() => _loadingGames = false);
    }
  }

  Future<void> _loadFormats(String gameId) async {
    setState(() {
      _loadingFormats = true;
      _formats = [];
    });
    try {
      final formats =
          await ref.read(gameNotifierProvider).loadFormats(gameId);
      if (mounted) setState(() => _formats = formats);
    } catch (e) {
      debugPrint('[DeckForm] Error cargando formatos: $e');
    } finally {
      if (mounted) setState(() => _loadingFormats = false);
    }
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      showErrorSnackBar(context, Exception(context.l10n.errorNameRequired));
      return;
    }
    if (!_isEdit && _selectedGameId == null) {
      showErrorSnackBar(context, Exception(context.l10n.errorSelectGame));
      return;
    }
    setState(() => _isSaving = true);
    final desc = _descriptionController.text.trim();
    try {
      final notifier = ref.read(deckNotifierProvider.notifier);
      if (_isEdit) {
        // Only send fields that actually changed
        final request = UpdateDeckRequest(
          name: name,
          description: desc.isNotEmpty ? desc : null,
          // Only include locationId if it changed
          locationId: _selectedLocationId != _initialLocationId ? _selectedLocationId : null,
          // Only include formatId if it changed (and clear includeIfNull for this field)
          formatId: _selectedFormatId != _initialFormatId ? _selectedFormatId : null,
        );
        await notifier.update(widget.deck!.id, request);
      } else {
        await notifier.create(
          CreateDeckRequest(
            name: name,
            gameId: _selectedGameId!,
            formatId: _selectedFormatId,
            description: desc.isNotEmpty ? desc : null,
            locationId: _selectedLocationId,
          ),
        );
      }
      if (mounted) {
        Navigator.of(context).pop();
        showSuccessSnackBar(
          context,
          _isEdit ? context.l10n.msgDeckUpdated : context.l10n.msgDeckCreated,
        );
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
    final locations = ref.watch(locationNotifierProvider).items;

    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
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
                    _isEdit ? context.l10n.navEditDeck : context.l10n.navNewDeck,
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
              // Name
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: context.l10n.labelDeckName,
                  border: const OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 16),
              // Game
              Text(context.l10n.labelGame, style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              if (_isEdit)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: Theme.of(context).colorScheme.outline),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    _games
                            .where((g) => g.id == _selectedGameId)
                            .firstOrNull
                            ?.name ??
                        _selectedGameId ??
                        '',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                )
              else if (_loadingGames)
                const Center(child: CircularProgressIndicator())
              else
                DropdownButtonFormField<String>(
                  value: _selectedGameId,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  hint: Text(context.l10n.hintSelectGame),
                  items: _games
                      .map((g) => DropdownMenuItem(
                            value: g.id,
                            child: Text(g.name),
                          ))
                      .toList(),
                  onChanged: (v) {
                    setState(() {
                      _selectedGameId = v;
                      _selectedFormatId = null;
                      _formats = [];
                    });
                    if (v != null) _loadFormats(v);
                  },
                ),
              const SizedBox(height: 16),
              // Format
              if (_formats.isNotEmpty || _loadingFormats) ...[
                Text(context.l10n.labelFormat, style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 8),
                if (_loadingFormats)
                  const Center(child: CircularProgressIndicator())
                else
                  DropdownButtonFormField<String?>(
                    value: _selectedFormatId,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: [
                      DropdownMenuItem(
                          value: null, child: Text(context.l10n.labelNoFormat)),
                      ..._formats.map((f) => DropdownMenuItem(
                            value: f.id,
                            child: Text(f.name),
                          )),
                    ],
                    onChanged: (v) =>
                        setState(() => _selectedFormatId = v),
                  ),
                const SizedBox(height: 16),
              ],
              // Description
              TextField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: context.l10n.labelDescriptionOptional,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 16),
              // Location
              if (locations.isNotEmpty) ...[
                Text(context.l10n.labelLocation, style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 8),
                DropdownButtonFormField<String?>(
                  value: _selectedLocationId,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: [
                    DropdownMenuItem(
                        value: null, child: Text(context.l10n.labelNoLocation)),
                    ...locations.map((l) => DropdownMenuItem(
                          value: l.id,
                          child: Text(l.name),
                        )),
                  ],
                  onChanged: (v) =>
                      setState(() => _selectedLocationId = v),
                ),
                const SizedBox(height: 16),
              ],
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isSaving ? null : _save,
                  child: _isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : Text(context.l10n.actionSave),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

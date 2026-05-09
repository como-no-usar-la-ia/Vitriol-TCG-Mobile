import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/extensions/context_extensions.dart';
import '../../models/deck_analysis.dart';
import '../../models/deck_suggestions.dart';
import '../../models/deck_validation.dart';
import '../../providers/deck_provider.dart';
import '../../providers/game_provider.dart';
import '../shared/widgets/error_snackbar.dart';
import 'widgets/analysis_tab.dart';
import 'widgets/suggestions_tab.dart';
import 'widgets/validation_tab.dart';

class DeckAnalysisScreen extends ConsumerStatefulWidget {
  final String deckId;
  final String? deckFormatId;
  final String? deckGameId;

  const DeckAnalysisScreen({
    super.key,
    required this.deckId,
    this.deckFormatId,
    this.deckGameId,
  });

  @override
  ConsumerState<DeckAnalysisScreen> createState() => _DeckAnalysisScreenState();
}

class _DeckAnalysisScreenState extends ConsumerState<DeckAnalysisScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  DeckAnalysis? _analysis;
  DeckValidation? _validation;
  DeckSuggestions? _suggestions;
  String _selectedFormat = '';
  bool _isLoading = true;
  bool _isValidating = false;
  bool _isLoadingSuggestions = false;
  String? _error;

  List<String> _formats = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);
    _loadData();
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) return;
    if (_tabController.index == 1 && _validation == null && !_isValidating) {
      _validateDeck();
    }
    if (_tabController.index == 2) _loadSuggestions();
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      if (widget.deckGameId != null) {
        try {
          final gameFormats = await ref
              .read(gameNotifierProvider)
              .loadFormats(widget.deckGameId!);
          final formatCodes = gameFormats.map((f) => f.code).toList();
          String selected = formatCodes.isNotEmpty ? formatCodes.first : '';
          if (widget.deckFormatId != null) {
            final matched = gameFormats
                .where((f) => f.id == widget.deckFormatId)
                .firstOrNull;
            if (matched != null) selected = matched.code;
          }
          if (mounted) setState(() { _formats = formatCodes; _selectedFormat = selected; });
        } catch (e) {
          debugPrint('[DeckAnalysis] Error cargando formatos: $e');
        }
      }

      final deckNotifier = ref.read(deckNotifierProvider.notifier);
      final analysis = await deckNotifier.analyzeDeck(widget.deckId);
      if (mounted) {
        setState(() {
          _analysis = analysis;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _validateDeck() async {
    if (_selectedFormat.isEmpty) return;
    setState(() => _isValidating = true);
    try {
      final validation = await ref
          .read(deckNotifierProvider.notifier)
          .validateDeck(widget.deckId, _selectedFormat);
      if (mounted) {
        setState(() {
          _validation = validation;
          _isValidating = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isValidating = false);
        if (context.mounted) showErrorSnackBar(context, e);
      }
    }
  }

  Future<void> _loadSuggestions() async {
    if (_suggestions != null) return;
    setState(() => _isLoadingSuggestions = true);
    try {
      final suggestions =
          await ref.read(deckNotifierProvider.notifier).getDeckSuggestions(widget.deckId);
      if (mounted) {
        setState(() {
          _suggestions = suggestions;
          _isLoadingSuggestions = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoadingSuggestions = false);
        if (context.mounted) showErrorSnackBar(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_analysis?.deckName ?? context.l10n.navDeckAnalysis),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: const Icon(Icons.bar_chart), text: context.l10n.deckTabAnalysis),
            Tab(icon: const Icon(Icons.checklist), text: context.l10n.deckTabValidation),
            Tab(icon: const Icon(Icons.lightbulb_outline), text: context.l10n.deckTabSuggestions),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_error!),
                      TextButton(
                        onPressed: _loadData,
                        child: Text(context.l10n.actionRetry),
                      ),
                    ],
                  ),
                )
              : TabBarView(
                  controller: _tabController,
                  children: [
                    AnalysisTab(analysis: _analysis!, validation: _validation),
                    ValidationTab(
                      formats: _formats,
                      selectedFormat: _selectedFormat,
                      validation: _validation,
                      isValidating: _isValidating,
                      onFormatChanged: (format) {
                        setState(() => _selectedFormat = format);
                        _validateDeck();
                      },
                      onValidate: _validateDeck,
                    ),
                    SuggestionsTab(
                      suggestions: _suggestions,
                      isLoading: _isLoadingSuggestions,
                    ),
                  ],
                ),
    );
  }
}

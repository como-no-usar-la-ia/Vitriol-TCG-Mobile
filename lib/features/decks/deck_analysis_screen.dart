import 'package:cached_network_image/cached_network_image.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/deck_analysis.dart';
import '../../models/deck_suggestions.dart';
import '../../models/deck_validation.dart';
import '../../services/deck_service.dart';
import '../../services/game_service.dart';
import '../shared/widgets/card_image_viewer.dart';
import '../shared/widgets/error_snackbar.dart';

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
  String _selectedFormat = 'standard';
  bool _isLoading = true;
  bool _isValidating = false;
  bool _isLoadingSuggestions = false;
  String? _error;

  final List<String> _formats = [
    'standard',
    'modern',
    'legacy',
    'vintage',
    'commander',
    'pioneer',
    'pauper'
  ];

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
      // Resolver formato del mazo si tenemos formatId y gameId
      if (widget.deckFormatId != null && widget.deckGameId != null) {
        try {
          final formats = await ref
              .read(gameServiceProvider)
              .getFormats(widget.deckGameId!);
          final matched =
              formats.where((f) => f.id == widget.deckFormatId).firstOrNull;
          if (matched != null && _formats.contains(matched.code)) {
            _selectedFormat = matched.code;
          }
        } catch (_) {
          // Si falla, se queda en el default 'standard'
        }
      }

      final deckService = ref.read(deckServiceProvider);
      final analysis = await deckService.analyzeDeck(widget.deckId);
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
    setState(() => _isValidating = true);
    try {
      final validation = await ref
          .read(deckServiceProvider)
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
    if (_suggestions != null) return; // Already loaded
    setState(() => _isLoadingSuggestions = true);
    try {
      final suggestions =
          await ref.read(deckServiceProvider).getDeckSuggestions(widget.deckId);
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
        title: Text(_analysis?.deckName ?? 'Análisis de mazo'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.bar_chart), text: 'Análisis'),
            Tab(icon: Icon(Icons.checklist), text: 'Validación'),
            Tab(icon: Icon(Icons.lightbulb_outline), text: 'Sugerencias'),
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
                        child: const Text('Reintentar'),
                      ),
                    ],
                  ),
                )
              : TabBarView(
                  controller: _tabController,
                  children: [
                    _AnalysisTab(analysis: _analysis!, validation: _validation),
                    _ValidationTab(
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
                    _SuggestionsTab(
                      suggestions: _suggestions,
                      isLoading: _isLoadingSuggestions,
                    ),
                  ],
                ),
    );
  }
}

// ========== Analysis Tab ==========

class _AnalysisTab extends StatelessWidget {
  final DeckAnalysis analysis;
  final DeckValidation? validation;

  const _AnalysisTab({required this.analysis, this.validation});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner de errores de validación si hay problemas
          if (validation != null && !validation!.isValid) ...[
            Card(
              color: Colors.red.withAlpha(20),
              child: ListTile(
                leading: const Icon(Icons.error, color: Colors.red),
                title: Text(
                    '${validation!.issues.length} problema(s) en ${validation!.formatName}'),
                subtitle: const Text('Ver tab Validación'),
                dense: true,
              ),
            ),
            const SizedBox(height: 12),
          ],

          // Stats summary
          _StatsSummary(analysis: analysis),
          const SizedBox(height: 24),

          // Mana curve
          Text(
            'Curva de maná',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _ManaCurveChart(manaCurve: analysis.manaCurve),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'CMC promedio: ${analysis.averageCmc.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 24),

          // Color distribution
          Text(
            'Distribución de colores',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _ColorDistributionWidget(colorDistribution: analysis.colorDistribution),
          const SizedBox(height: 24),

          // Type distribution
          Text(
            'Distribución de tipos',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _TypeDistributionList(typeDistribution: analysis.typeDistribution),
          const SizedBox(height: 24),

          // Commander info (if applicable)
          if (analysis.commander != null) ...[
            Text(
              'Comandante',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.star, color: Colors.amber),
                title: Text(analysis.commander!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatsSummary extends StatelessWidget {
  final DeckAnalysis analysis;

  const _StatsSummary({required this.analysis});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _StatItem(
              label: 'Total',
              value: '${analysis.totalCards}',
              icon: Icons.layers,
            ),
            _StatItem(
              label: 'Únicas',
              value: '${analysis.uniqueCards}',
              icon: Icons.apps,
            ),
            _StatItem(
              label: 'Tierras',
              value: '${analysis.landCount}',
              icon: Icons.terrain,
            ),
            _StatItem(
              label: 'Criaturas',
              value: '${analysis.creatureCount}',
              icon: Icons.pets,
            ),
            _StatItem(
              label: 'Hechizos',
              value: '${analysis.spellCount}',
              icon: Icons.auto_fix_high,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatItem({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}

class _ManaCurveChart extends StatelessWidget {
  final List<ManaCurvePoint> manaCurve;

  const _ManaCurveChart({required this.manaCurve});

  @override
  Widget build(BuildContext context) {
    if (manaCurve.isEmpty) {
      return const Center(child: Text('Sin datos'));
    }

    final maxCount = manaCurve.map((p) => p.count).reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: 180,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: (maxCount + 1).toDouble(),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final point = manaCurve[groupIndex];
                return BarTooltipItem(
                  '${point.cmc == 7 ? "7+" : point.cmc}: ${point.count} cartas',
                  const TextStyle(color: Colors.white),
                );
              },
            ),
          ),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final cmc = value.toInt();
                  if (cmc >= manaCurve.length) return const Text('');
                  final point = manaCurve[cmc];
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      point.cmc == 7 ? '7+' : '${point.cmc}',
                      style: const TextStyle(fontSize: 11),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  if (value == 0 || value > maxCount) return const Text('');
                  return Text(
                    value.toInt().toString(),
                    style: const TextStyle(fontSize: 10),
                  );
                },
              ),
            ),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: const FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 1,
          ),
          borderData: FlBorderData(show: false),
          barGroups: manaCurve.asMap().entries.map((entry) {
            final index = entry.key;
            final point = entry.value;
            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: point.count.toDouble(),
                  color: _getManaColor(point.cmc),
                  width: 28,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Color _getManaColor(int cmc) {
    // Gradient from green (low) to red (high) CMC
    if (cmc <= 1) return Colors.green.shade400;
    if (cmc <= 2) return Colors.lightGreen.shade400;
    if (cmc <= 3) return Colors.yellow.shade600;
    if (cmc <= 4) return Colors.orange.shade400;
    if (cmc <= 5) return Colors.deepOrange.shade400;
    if (cmc <= 6) return Colors.red.shade400;
    return Colors.purple.shade400;
  }
}

class _ColorDistributionWidget extends StatelessWidget {
  final List<ColorDistribution> colorDistribution;

  const _ColorDistributionWidget({required this.colorDistribution});

  static const Map<String, (Color, String)> _colorMap = {
    'W': (Color(0xFFFFD700), 'Blanco'),
    'U': (Color(0xFF0E68AB), 'Azul'),
    'B': (Color(0xFF150B00), 'Negro'),
    'R': (Color(0xFFD3202A), 'Rojo'),
    'G': (Color(0xFF00733E), 'Verde'),
    'C': (Color(0xFFCCCCCC), 'Incoloro'),
  };

  @override
  Widget build(BuildContext context) {
    if (colorDistribution.isEmpty) {
      return const Center(child: Text('Sin datos de colores'));
    }

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: colorDistribution.map((cd) {
        final colorInfo = _colorMap[cd.color] ?? (Colors.grey, cd.color);
        final color = colorInfo.$1;

        return Container(
          width: 56,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: color.withAlpha(30),
            border: Border.all(color: color, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                cd.symbols,
                style: TextStyle(
                  fontSize: 20,
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${cd.count}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(
                '${cd.percentage.toStringAsFixed(0)}%',
                style: TextStyle(
                  fontSize: 10,
                  color: color.withAlpha(180),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _TypeDistributionList extends StatelessWidget {
  final List<TypeDistribution> typeDistribution;

  const _TypeDistributionList({required this.typeDistribution});

  @override
  Widget build(BuildContext context) {
    if (typeDistribution.isEmpty) {
      return const Center(child: Text('Sin datos de tipos'));
    }

    return Column(
      children: typeDistribution.map((td) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(td.typeName),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  '${td.count}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  '${td.percentage.toStringAsFixed(1)}%',
                  textAlign: TextAlign.right,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// ========== Validation Tab ==========

class _ValidationTab extends StatelessWidget {
  final List<String> formats;
  final String selectedFormat;
  final DeckValidation? validation;
  final bool isValidating;
  final ValueChanged<String> onFormatChanged;
  final VoidCallback onValidate;

  const _ValidationTab({
    required this.formats,
    required this.selectedFormat,
    required this.validation,
    required this.isValidating,
    required this.onFormatChanged,
    required this.onValidate,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Format selector
          Text(
            'Formato',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: selectedFormat,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: formats.map((format) {
              return DropdownMenuItem(
                value: format,
                child: Text(format.toUpperCase()),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) onFormatChanged(value);
            },
          ),
          const SizedBox(height: 16),

          // Validate button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isValidating ? null : onValidate,
              icon: isValidating
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.check_circle_outline),
              label: Text(isValidating
                  ? 'Validando...'
                  : (validation != null ? 'Re-validar' : 'Validar mazo')),
            ),
          ),
          const SizedBox(height: 24),

          // Validation result
          if (validation != null) ...[
            // Status chip
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: validation!.isValid
                      ? Colors.green.withAlpha(30)
                      : Colors.red.withAlpha(30),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: validation!.isValid ? Colors.green : Colors.red,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      validation!.isValid ? Icons.check_circle : Icons.error,
                      color: validation!.isValid ? Colors.green : Colors.red,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      validation!.isValid
                          ? 'Válido para ${validation!.formatName}'
                          : 'Inválido para ${validation!.formatName}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: validation!.isValid ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Stats
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Chip(
                  label: Text('Total: ${validation!.totalCards}'),
                ),
                const SizedBox(width: 8),
                Chip(
                  label: Text('Únicas: ${validation!.uniqueCards}'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Issues list
            if (validation!.issues.isNotEmpty) ...[
              Text(
                'Problemas encontrados',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...validation!.issues.map((issue) => _IssueCard(issue: issue)),
            ],
          ] else
            Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(
                      Icons.checklist_rtl,
                      size: 64,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Seleccioná un formato y validá tu mazo',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _IssueCard extends StatelessWidget {
  final ValidationIssue issue;

  const _IssueCard({required this.issue});

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (issue.severity) {
      'error' => (Icons.error, Colors.red),
      'warning' => (Icons.warning, Colors.orange),
      _ => (Icons.info, Colors.blue),
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(issue.message),
        subtitle: Text(
          issue.code,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ),
    );
  }
}

// ========== Suggestions Tab ==========

class _SuggestionsTab extends StatelessWidget {
  final DeckSuggestions? suggestions;
  final bool isLoading;

  const _SuggestionsTab({
    required this.suggestions,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (suggestions == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.lightbulb_outline,
              size: 64,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              'Las sugerencias se cargarán al entrar a esta pestaña',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      );
    }

    if (suggestions!.suggestions.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_outline,
              size: 64,
              color: Colors.green.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              '¡No hay sugerencias disponibles!',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Tu mazo parece estar bien equilibrado',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                'Cartas sugeridas',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const Spacer(),
              Text(
                '${suggestions!.currentCardCount} cartas',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
            itemCount: suggestions!.suggestions.length,
            itemBuilder: (context, index) {
              final suggestion = suggestions!.suggestions[index];
              return _SuggestionCard(suggestion: suggestion);
            },
          ),
        ),
      ],
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  final SuggestedCard suggestion;

  const _SuggestionCard({required this.suggestion});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => CardImageViewer.show(
          context,
          imageUri: suggestion.imageUri,
          cardName: suggestion.cardName,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              if (suggestion.imageUri != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: CachedNetworkImage(
                    imageUrl: suggestion.imageUri!,
                    width: 48,
                    height: 68,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      width: 48,
                      height: 68,
                      color:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                    ),
                    errorWidget: (_, __, ___) => Container(
                      width: 48,
                      height: 68,
                      color:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.style_outlined, size: 24),
                    ),
                  ),
                )
              else
                Container(
                  width: 48,
                  height: 68,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(Icons.style_outlined, size: 24),
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            suggestion.cardName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .primary
                                .withAlpha(30),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '${(suggestion.relevanceScore * 100).round()}%',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (suggestion.typeLine != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        suggestion.typeLine!,
                        style:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (suggestion.manaCost != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        suggestion.manaCost!,
                        style:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                      ),
                    ],
                    const SizedBox(height: 6),
                    // Availability chips
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (suggestion.availableCount > 0)
                          _AvailabilityChip(
                            icon: Icons.check_circle,
                            label: '${suggestion.availableCount} disp.',
                            color: Colors.green,
                          )
                        else if (suggestion.otherDecks.isNotEmpty)
                          _AvailabilityChip(
                            icon: Icons.content_copy,
                            label: 'En "${suggestion.otherDecks.first.deckName}" (${suggestion.otherDecks.first.quantity})',
                            color: Colors.orange,
                          )
                        else if (!suggestion.inCollection)
                          const _AvailabilityChip(
                            icon: Icons.add_shopping_cart,
                            label: 'No tenés esta carta',
                            color: Colors.grey,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      suggestion.reason,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontStyle: FontStyle.italic,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.zoom_in_rounded,
                color:
                    Theme.of(context).colorScheme.onSurfaceVariant.withAlpha(128),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AvailabilityChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _AvailabilityChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withAlpha(100)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

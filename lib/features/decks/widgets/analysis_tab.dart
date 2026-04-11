import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../models/deck_analysis.dart';
import '../../../models/deck_validation.dart';

class AnalysisTab extends StatelessWidget {
  final DeckAnalysis analysis;
  final DeckValidation? validation;

  const AnalysisTab({super.key, required this.analysis, this.validation});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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

          StatsSummary(analysis: analysis),
          const SizedBox(height: 24),

          Text(
            'Curva de maná',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          ManaCurveChart(manaCurve: analysis.manaCurve),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'CMC promedio: ${analysis.averageCmc.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 24),

          Text(
            'Distribución de colores',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          ColorDistributionWidget(colorDistribution: analysis.colorDistribution),
          const SizedBox(height: 24),

          Text(
            'Distribución de tipos',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          TypeDistributionList(typeDistribution: analysis.typeDistribution),
          const SizedBox(height: 24),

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

class StatsSummary extends StatelessWidget {
  final DeckAnalysis analysis;

  const StatsSummary({super.key, required this.analysis});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            AnalysisStatItem(
              label: 'Total',
              value: '${analysis.totalCards}',
              icon: Icons.layers,
            ),
            AnalysisStatItem(
              label: 'Únicas',
              value: '${analysis.uniqueCards}',
              icon: Icons.apps,
            ),
            AnalysisStatItem(
              label: 'Tierras',
              value: '${analysis.landCount}',
              icon: Icons.terrain,
            ),
            AnalysisStatItem(
              label: 'Criaturas',
              value: '${analysis.creatureCount}',
              icon: Icons.pets,
            ),
            AnalysisStatItem(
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

class AnalysisStatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const AnalysisStatItem({
    super.key,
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

class ManaCurveChart extends StatelessWidget {
  final List<ManaCurvePoint> manaCurve;

  const ManaCurveChart({super.key, required this.manaCurve});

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
    if (cmc <= 1) return Colors.green.shade400;
    if (cmc <= 2) return Colors.lightGreen.shade400;
    if (cmc <= 3) return Colors.yellow.shade600;
    if (cmc <= 4) return Colors.orange.shade400;
    if (cmc <= 5) return Colors.deepOrange.shade400;
    if (cmc <= 6) return Colors.red.shade400;
    return Colors.purple.shade400;
  }
}

class ColorDistributionWidget extends StatelessWidget {
  final List<ColorDistribution> colorDistribution;

  const ColorDistributionWidget({super.key, required this.colorDistribution});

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

class TypeDistributionList extends StatelessWidget {
  final List<TypeDistribution> typeDistribution;

  const TypeDistributionList({super.key, required this.typeDistribution});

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

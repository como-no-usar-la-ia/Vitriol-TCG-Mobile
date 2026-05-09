import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions/context_extensions.dart';
import '../../core/theme/vitriol_theme.dart';
import '../../models/auth.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_stats_provider.dart';
import '../shared/widgets/app_drawer.dart';
import '../shared/widgets/skeleton_box.dart';
import 'alchemical_avatar.dart';
import 'alchemical_title.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final statsAsync = ref.watch(profileStatsProvider);
    final totalItems = statsAsync.valueOrNull?.totalItems ?? 0;
    final titulo = getTituloAlquimico(totalItems);
    final progreso = getProgresoTitulo(totalItems);
    final minSiguiente = getMinSiguienteTitulo(totalItems);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.profileTitle)),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _AvatarHeader(
              user: user,
              titulo: titulo,
              onEditAvatar: () => _mostrarSelectorAvatar(context, ref, user),
            ),
            const SizedBox(height: 20),
            statsAsync.when(
              data: (_) => _TituloCard(
                titulo: titulo,
                totalItems: totalItems,
                totalCards: statsAsync.valueOrNull?.totalCards ?? 0,
                progreso: progreso,
                minSiguiente: minSiguiente,
              ),
              loading: () => const SkeletonBox(height: 100),
              error: (_, __) => _TituloCard(
                titulo: titulo,
                totalItems: 0,
                totalCards: 0,
                progreso: 0,
                minSiguiente: getMinSiguienteTitulo(0),
              ),
            ),
            const SizedBox(height: 20),
            statsAsync.when(
              data: (stats) => _StatsChartsCard(stats: stats),
              loading: () => const SkeletonBox(height: 180),
              error: (_, __) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 20),
            _InfoCard(
              user: user,
              onEditName: () => _mostrarEditorNombre(context, ref, user),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.lock_reset_outlined),
                label: Text(context.l10n.actionChangePassword),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () => context.go('/profile/change-password'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.devices_outlined),
                label: Text(context.l10n.actionActiveSessions),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () => context.go('/profile/devices'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: Text(context.l10n.actionLogout),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colorScheme.error,
                  side: BorderSide(color: colorScheme.error),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () => _confirmLogout(context, ref),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _mostrarSelectorAvatar(BuildContext context, WidgetRef ref, UserResponse? user) async {
    if (user == null) return;

    // Capturamos el messenger antes del gap asíncrono
    final messenger = ScaffoldMessenger.of(context);
    String seleccionado = user.avatarId;

    final confirmado = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.profileChooseEmblem,
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.profileEmblemDescription,
                style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                      color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 24),
              AlchemicalAvatarPicker(
                selectedAvatarId: seleccionado,
                onSelected: (id) => setModalState(() => seleccionado = id),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    child: Text(context.l10n.actionCancel),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    child: Text(context.l10n.actionConfirm),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (confirmado == true && seleccionado != user.avatarId) {
      if (!context.mounted) return;
      await _guardarAvatar(context, messenger, ref, seleccionado);
    }
  }

  Future<void> _mostrarEditorNombre(BuildContext context, WidgetRef ref, UserResponse? user) async {
    if (user == null) return;

    final messenger = ScaffoldMessenger.of(context);
    final controller = TextEditingController(text: user.fullName ?? '');

    final confirmado = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          24,
          24,
          24,
          MediaQuery.of(ctx).viewInsets.bottom + 40,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.profileEditName, style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: context.l10n.labelFullName,
                prefixIcon: const Icon(Icons.person_outline),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: Text(context.l10n.actionCancel),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: Text(context.l10n.actionSave),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    final nuevoNombre = controller.text.trim();
    controller.dispose();

    if (confirmado == true) {
      if (!context.mounted) return;
      await _guardarNombre(context, messenger, ref, nuevoNombre.isEmpty ? null : nuevoNombre);
    }
  }

  Future<void> _guardarNombre(BuildContext context, ScaffoldMessengerState messenger, WidgetRef ref, String? nombre) async {
    final l10n = context.l10n;
    try {
      await ref.read(authNotifierProvider.notifier).updateProfile(fullName: nombre);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.msgCouldNotUpdateName('$e'))),
      );
    }
  }

  Future<void> _guardarAvatar(BuildContext context, ScaffoldMessengerState messenger, WidgetRef ref, String avatarId) async {
    final l10n = context.l10n;
    try {
      await ref.read(authNotifierProvider.notifier).updateProfile(avatarId: avatarId);
      ref.invalidate(profileStatsProvider);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.msgCouldNotUpdateAvatar('$e'))),
      );
    }
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.actionLogout),
        content: Text(context.l10n.msgConfirmLogout),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: Text(context.l10n.actionLogout),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(authNotifierProvider.notifier).logout();
    }
  }
}

// ============================================================================
// Widgets internos
// ============================================================================

class _AvatarHeader extends StatelessWidget {
  final UserResponse? user;
  final AlchemicalTitle titulo;
  final VoidCallback onEditAvatar;

  const _AvatarHeader({
    required this.user,
    required this.titulo,
    required this.onEditAvatar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            AlchemicalAvatar(
              avatarId: user?.avatarId ?? 'mercury',
              radius: 52,
            ),
            GestureDetector(
              onTap: onEditAvatar,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, size: 14, color: VitrioleColors.surfaceDeepest),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          titulo.titulo(context),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          user?.email ?? '',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _TituloCard extends StatelessWidget {
  final AlchemicalTitle titulo;
  final int totalItems;
  final int totalCards;
  final double progreso;
  final int? minSiguiente;

  const _TituloCard({
    required this.titulo,
    required this.totalItems,
    required this.totalCards,
    required this.progreso,
    required this.minSiguiente,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome, size: 16, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  context.l10n.profileAlchemicalRank,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        letterSpacing: 1,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              titulo.descripcion(context),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(
                  label: context.l10n.profileUniqueCards,
                  value: totalItems.toString(),
                ),
                _StatItem(
                  label: context.l10n.profileTotalCopies,
                  value: totalCards.toString(),
                ),
              ],
            ),
            if (minSiguiente != null) ...[
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progreso,
                  minHeight: 6,
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                context.l10n.profileProgressToNextTitle(totalItems, minSiguiente!),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ] else ...[
              const SizedBox(height: 8),
              Text(
                context.l10n.profileMaxTitleReached,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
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

class _InfoCard extends StatelessWidget {
  final UserResponse? user;
  final VoidCallback onEditName;

  const _InfoCard({required this.user, required this.onEditName});

  @override
  Widget build(BuildContext context) {
    final nombreMostrado = (user?.fullName != null && user!.fullName!.isNotEmpty)
        ? user!.fullName!
        : context.l10n.profileNoName;

    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.mail_outline),
            title: Text(context.l10n.labelEmail),
            subtitle: Text(user?.email ?? ''),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(context.l10n.labelName),
            subtitle: Text(nombreMostrado),
            trailing: IconButton(
              icon: const Icon(Icons.edit_outlined, size: 18),
              tooltip: context.l10n.actionEditName,
              onPressed: onEditName,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.shield_outlined),
            title: Text(context.l10n.labelRole),
            subtitle: Text(user?.role ?? 'user'),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// _StatsChartsCard — Gráficos de breakdown por color y tipo
// ============================================================================

/// Colores semánticos por código de identidad de color MTG/Lairen.
const _kChartColors = <String, Color>{
  'W': MtgColorPalette.white,
  'U': MtgColorPalette.blue,
  'B': MtgColorPalette.black,
  'R': MtgColorPalette.red,
  'G': MtgColorPalette.green,
  'C': VitrioleColors.ash,
};

Color _colorForKey(String key, int index) {
  if (_kChartColors.containsKey(key)) return _kChartColors[key]!;
  const palette = [
    VitrioleColors.vitriolPrimary,
    VitrioleColors.brass,
    VitrioleColors.rustSoft,
    VitrioleColors.rustWarning,
    VitrioleColors.ash,
  ];
  return palette[index % palette.length];
}

class _StatsChartsCard extends StatelessWidget {
  final UserStatsResponse stats;

  const _StatsChartsCard({required this.stats});

  @override
  Widget build(BuildContext context) {
    final hasColors = stats.colorBreakdown.isNotEmpty;
    final hasTypes = stats.typeBreakdown.isNotEmpty;
    final hasSets = stats.setBreakdown.isNotEmpty;
    final hasTimeline = stats.collectionTimeline.isNotEmpty;
    if (!hasColors && !hasTypes && !hasSets && !hasTimeline) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bar_chart_outlined, size: 16,
                    color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  context.l10n.profileDistribution,
                  style: TextStyle(
                    fontFamily: VitrioleFont.display,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.6,
                    color: VitrioleColors.ash,
                  ),
                ),
              ],
            ),
            if (hasTimeline) ...[
              const SizedBox(height: 16),
              _TimelineSection(
                title: context.l10n.profileEvolution,
                points: stats.collectionTimeline,
              ),
            ],
            if (hasColors) ...[
              const SizedBox(height: 16),
              _ChartSection(
                title: context.l10n.profileByColor,
                data: stats.colorBreakdown,
                colorForKey: _colorForKey,
              ),
            ],
            if (hasTypes) ...[
              const SizedBox(height: 16),
              _ChartSection(
                title: context.l10n.profileByType,
                data: stats.typeBreakdown,
                colorForKey: _colorForKey,
              ),
            ],
            if (hasSets) ...[
              const SizedBox(height: 16),
              _SetSection(
                title: context.l10n.profileBySet,
                data: stats.setBreakdown,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ChartSection extends StatelessWidget {
  final String title;
  final Map<String, int> data;
  final Color Function(String key, int index) colorForKey;

  const _ChartSection({
    required this.title,
    required this.data,
    required this.colorForKey,
  });

  @override
  Widget build(BuildContext context) {
    final entries = data.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final total = entries.fold<int>(0, (s, e) => s + e.value);
    if (total == 0) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 120,
          child: Row(
            children: [
              // Gráfico de barras horizontales
              Expanded(
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: entries.first.value.toDouble() * 1.2,
                    barTouchData: BarTouchData(enabled: false),
                    titlesData: FlTitlesData(
                      show: true,
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final i = value.toInt();
                            if (i < 0 || i >= entries.length) {
                              return const SizedBox.shrink();
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                entries[i].key,
                                style: TextStyle(
                                  fontFamily: VitrioleFont.mono,
                                  fontSize: 9,
                                  color: VitrioleColors.ash,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      leftTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                    ),
                    gridData: FlGridData(
                      show: true,
                      drawHorizontalLine: true,
                      horizontalInterval:
                          entries.first.value.toDouble() * 0.5,
                      getDrawingHorizontalLine: (_) => const FlLine(
                        color: VitrioleColors.borderDim,
                        strokeWidth: 1,
                      ),
                      drawVerticalLine: false,
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups: List.generate(entries.length, (i) {
                      final color = colorForKey(entries[i].key, i);
                      return BarChartGroupData(
                        x: i,
                        barRods: [
                          BarChartRodData(
                            toY: entries[i].value.toDouble(),
                            color: color,
                            width: 16,
                            borderRadius:
                                const BorderRadius.vertical(top: Radius.circular(2)),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// _SetSection — Ranking de sets con barras horizontales proporcionales
// ============================================================================

class _SetSection extends StatelessWidget {
  final String title;
  final Map<String, int> data;

  const _SetSection({required this.title, required this.data});

  @override
  Widget build(BuildContext context) {
    final entries = data.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    if (entries.isEmpty) return const SizedBox.shrink();

    final maxCount = entries.first.value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 8),
        ...entries.map((e) => _SetRow(
              label: e.key,
              count: e.value,
              maxCount: maxCount,
            )),
      ],
    );
  }
}

class _SetRow extends StatelessWidget {
  final String label;
  final int count;
  final int maxCount;

  const _SetRow({
    required this.label,
    required this.count,
    required this.maxCount,
  });

  @override
  Widget build(BuildContext context) {
    final fraction = maxCount > 0 ? count / maxCount : 0.0;

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Text(
              label,
              style: TextStyle(
                fontFamily: VitrioleFont.mono,
                fontSize: 9,
                color: VitrioleColors.ash,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 4,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(1),
              child: LinearProgressIndicator(
                value: fraction,
                minHeight: 4,
                backgroundColor: VitrioleColors.borderDim,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  VitrioleColors.vitriolPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 32,
            child: Text(
              '$count',
              style: TextStyle(
                fontFamily: VitrioleFont.mono,
                fontSize: 9,
                color: VitrioleColors.ash,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// _TimelineSection — LineChart de evolución mensual de la colección
// ============================================================================

class _TimelineSection extends StatelessWidget {
  final String title;
  final List<CollectionTimelinePoint> points;

  const _TimelineSection({required this.title, required this.points});

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return Text(
        context.l10n.profileEvolutionEmpty,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: VitrioleColors.ash,
            ),
      );
    }

    final maxY = points
        .map((p) => p.cardsAdded)
        .reduce((a, b) => a > b ? a : b)
        .toDouble();
    final spots = List<FlSpot>.generate(
      points.length,
      (i) => FlSpot(i.toDouble(), points[i].cardsAdded.toDouble()),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 100,
          child: LineChart(
            LineChartData(
              minY: 0,
              maxY: maxY * 1.3,
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: maxY > 0 ? maxY / 2 : 1,
                getDrawingHorizontalLine: (_) => const FlLine(
                  color: VitrioleColors.borderDim,
                  strokeWidth: 1,
                ),
              ),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                show: true,
                leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: (points.length / 4)
                        .ceilToDouble()
                        .clamp(1, double.infinity),
                    getTitlesWidget: (value, _) {
                      final i = value.toInt();
                      if (i < 0 || i >= points.length) {
                        return const SizedBox.shrink();
                      }
                      final parts = points[i].month.split('-');
                      if (parts.length < 2) return const SizedBox.shrink();
                      final monthNum = int.tryParse(parts[1]) ?? 0;
                      const abbr = [
                        '', 'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
                        'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'
                      ];
                      return Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          monthNum > 0 && monthNum <= 12
                              ? abbr[monthNum]
                              : parts[1],
                          style: TextStyle(
                            fontFamily: VitrioleFont.mono,
                            fontSize: 8,
                            color: VitrioleColors.ash,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipItems: (spots) => spots.map((s) {
                    final i = s.spotIndex;
                    return LineTooltipItem(
                      '${points[i].month}\n${s.y.toInt()} cartas',
                      TextStyle(
                        fontFamily: VitrioleFont.mono,
                        fontSize: 10,
                        color: VitrioleColors.vitriolPrimary,
                      ),
                    );
                  }).toList(),
                ),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  curveSmoothness: 0.3,
                  color: VitrioleColors.vitriolPrimary,
                  barWidth: 2,
                  dotData: FlDotData(
                    show: points.length <= 12,
                    getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
                      radius: 3,
                      color: VitrioleColors.vitriolPrimary,
                      strokeWidth: 0,
                    ),
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color: VitrioleColors.vitriolPrimary.withOpacity(0.08),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

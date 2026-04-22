import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions/context_extensions.dart';
import '../../providers/deck_provider.dart';
import '../../providers/import_provider.dart';
import '../../providers/location_provider.dart';
import '../../core/theme/vitriol_theme.dart';
import '../shared/widgets/app_drawer.dart';

/// Wizard de importación de colección en 3 pasos + pantalla de progreso.
class ImportScreen extends ConsumerWidget {
  const ImportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(importNotifierProvider);

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(context.l10n.importTitle),
      ),
      body: switch (state.step) {
        ImportStep.file => _StepFile(state: state),
        ImportStep.mapping => _StepMapping(state: state),
        ImportStep.destination => _StepDestination(state: state),
        ImportStep.progress => _StepProgress(state: state),
        ImportStep.done => _StepDone(state: state),
        ImportStep.error => _StepError(state: state),
      },
    );
  }
}

// ── Paso 1: Elegir archivo ──────────────────────────────────────────────────

class _StepFile extends ConsumerWidget {
  final ImportState state;
  const _StepFile({required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(Icons.upload_file, size: 64, color: VitrioleColors.ash),
          const SizedBox(height: 16),
          Text(
            context.l10n.importUploadTitle,
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            context.l10n.importSupportedFormats,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          if (state.isLoading)
            const Center(child: CircularProgressIndicator())
          else
            FilledButton.icon(
              icon: const Icon(Icons.folder_open),
              label: Text(context.l10n.actionChooseFile),
              onPressed: () => _pickFile(context, ref),
            ),
          if (state.errorMessage != null) ...[
            const SizedBox(height: 16),
            Text(
              state.errorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickFile(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv', 'xlsx'],
      withData: false,
      withReadStream: false,
    );
    if (result == null || result.files.isEmpty) return;
    final path = result.files.first.path;
    if (path == null) return;
    await ref.read(importNotifierProvider.notifier).selectAndPreviewFile(File(path));
  }
}

// ── Paso 2: Mapear columnas ─────────────────────────────────────────────────

class _StepMapping extends ConsumerWidget {
  final ImportState state;
  const _StepMapping({required this.state});

  static const _fieldKeys = [
    'name',
    'quantity',
    'condition',
    'language',
    'foil',
    'set',
  ];

  String _fieldLabel(BuildContext context, String key) => switch (key) {
    'name' => '${context.l10n.labelCardName} *',
    'quantity' => context.l10n.labelQuantity,
    'condition' => context.l10n.labelCondition,
    'language' => context.l10n.labelLanguage,
    'foil' => context.l10n.labelFoil,
    'set' => context.l10n.labelEditionSetCode,
    _ => key,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preview = state.preview!;
    final notifier = ref.read(importNotifierProvider.notifier);
    final columns = [null, ...preview.columns];

    return Column(
      children: [
        // Tabla de muestra
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(
            children: [
              const Icon(Icons.table_chart, size: 18),
              const SizedBox(width: 6),
              Text(
                context.l10n.importRowsDetected(preview.totalRows),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        // Mapeos
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final key in _fieldKeys)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          _fieldLabel(context, key),
                          style: key == 'name'
                              ? const TextStyle(fontWeight: FontWeight.w600)
                              : null,
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: DropdownButtonFormField<String?>(
                          value: state.columnMapping[key],
                          decoration: const InputDecoration(
                            isDense: true,
                            border: OutlineInputBorder(),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          items: columns.map((col) {
                            return DropdownMenuItem<String?>(
                              value: col,
                              child: Text(col ?? context.l10n.importIgnoreColumn),
                            );
                          }).toList(),
                          onChanged: (val) =>
                              notifier.updateColumnMapping(key, val),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: state.columnMapping['name'] != null
                ? notifier.goToDestination
                : null,
            child: Text(context.l10n.actionNextDestination),
          ),
        ),
      ],
    );
  }
}

// ── Paso 3: Destino ─────────────────────────────────────────────────────────

class _StepDestination extends ConsumerWidget {
  final ImportState state;
  const _StepDestination({required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locations = ref.watch(locationNotifierProvider).items;
    final decks = ref.watch(deckNotifierProvider).items;
    final notifier = ref.read(importNotifierProvider.notifier);

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                context.l10n.importWhereToSave,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.importOptionalUnassigned,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
              // Contenedor
              DropdownButtonFormField<String?>(
                value: state.locationId,
                decoration: InputDecoration(
                  labelText: context.l10n.labelContainer,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem<String?>(
                    value: null,
                    child: Text(context.l10n.importNoContainer),
                  ),
                  ...locations.map((loc) => DropdownMenuItem<String?>(
                        value: loc.id,
                        child: Text(loc.name),
                      )),
                ],
                onChanged: state.deckId != null
                    ? null // mutuamente exclusivo con mazo
                    : (val) => notifier.setDestination(locationId: val),
              ),
              const SizedBox(height: 12),
              // Mazo
              DropdownButtonFormField<String?>(
                value: state.deckId,
                decoration: InputDecoration(
                  labelText: context.l10n.labelDeck,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem<String?>(
                    value: null,
                    child: Text(context.l10n.importNoDeck),
                  ),
                  ...decks.map((deck) => DropdownMenuItem<String?>(
                        value: deck.id,
                        child: Text(deck.name),
                      )),
                ],
                onChanged: state.locationId != null
                    ? null // mutuamente exclusivo con contenedor
                    : (val) => notifier.setDestination(deckId: val),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Row(
            children: [
              OutlinedButton(
                onPressed: notifier.goBackToMapping,
                child: Text(context.l10n.actionBack),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: state.isLoading ? null : notifier.startImport,
                  child: state.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          context.l10n.actionImportCards(state.preview?.totalRows ?? 0),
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

// ── Pantalla de progreso ─────────────────────────────────────────────────────

class _StepProgress extends ConsumerStatefulWidget {
  final ImportState state;
  const _StepProgress({required this.state});

  @override
  ConsumerState<_StepProgress> createState() => _StepProgressState();
}

class _StepProgressState extends ConsumerState<_StepProgress> {
  @override
  Widget build(BuildContext context) {
    final job = widget.state.jobStatus;
    final total = job?.total ?? widget.state.preview?.totalRows ?? 1;
    final processed = job?.processed ?? 0;
    final progress = total > 0 ? processed / total : 0.0;

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            context.l10n.importImportingCards,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 32),
          LinearProgressIndicator(value: progress),
          const SizedBox(height: 16),
          Text(context.l10n.importCardsProcessed(processed, total)),
          if (job != null) ...[
            const SizedBox(height: 8),
            Text(
              context.l10n.importProgressSummary(job.created, job.skipped, job.errors.length),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: 32),
          TextButton.icon(
            icon: const Icon(Icons.refresh),
            label: Text(context.l10n.actionRefreshStatus),
            onPressed: () =>
                ref.read(importNotifierProvider.notifier).refreshStatus(),
          ),
        ],
      ),
    );
  }
}

// ── Pantalla de resultado final ─────────────────────────────────────────────

class _StepDone extends ConsumerWidget {
  final ImportState state;
  const _StepDone({required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final job = state.jobStatus;
    final isFailed = job?.status == 'failed';

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isFailed ? Icons.error_outline : Icons.check_circle_outline,
            size: 64,
            color: isFailed
                ? Theme.of(context).colorScheme.error
                : Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text(
            isFailed ? context.l10n.importFailed : context.l10n.importComplete,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          if (job != null && !isFailed) ...[
            const SizedBox(height: 8),
            Text(
              context.l10n.importDoneSummary(job.created, job.skipped),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (job.errors.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                context.l10n.importErrorsNotFound(job.errors.length),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
          const SizedBox(height: 32),
          FilledButton.icon(
            icon: const Icon(Icons.style),
            label: Text(context.l10n.actionViewCollection),
            onPressed: () {
              ref.read(importNotifierProvider.notifier).reset();
              context.go('/');
            },
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            icon: const Icon(Icons.upload_file),
            label: Text(context.l10n.actionImportAnother),
            onPressed: () =>
                ref.read(importNotifierProvider.notifier).reset(),
          ),
        ],
      ),
    );
  }
}

// ── Error ────────────────────────────────────────────────────────────────────

class _StepError extends ConsumerWidget {
  final ImportState state;
  const _StepError({required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline,
              size: 64, color: Theme.of(context).colorScheme.error),
          const SizedBox(height: 16),
          Text(
            context.l10n.importErrorTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            state.errorMessage ?? context.l10n.importUnknownError,
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: () => ref.read(importNotifierProvider.notifier).reset(),
            child: Text(context.l10n.actionRetry),
          ),
        ],
      ),
    );
  }
}

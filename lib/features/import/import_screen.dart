import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/deck_provider.dart';
import '../../providers/import_provider.dart';
import '../../providers/location_provider.dart';

/// Wizard de importación de colección en 3 pasos + pantalla de progreso.
class ImportScreen extends ConsumerWidget {
  const ImportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(importNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Importar colección'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            ref.read(importNotifierProvider.notifier).reset();
            context.pop();
          },
        ),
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
          const Icon(Icons.upload_file, size: 64, color: Colors.blueGrey),
          const SizedBox(height: 16),
          Text(
            'Sube tu planilla de cartas',
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Formatos soportados: CSV y XLSX\nMáximo 1000 filas',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          if (state.isLoading)
            const Center(child: CircularProgressIndicator())
          else
            FilledButton.icon(
              icon: const Icon(Icons.folder_open),
              label: const Text('Elegir archivo'),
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

  static const _fieldLabels = {
    'name': 'Nombre de la carta *',
    'quantity': 'Cantidad',
    'condition': 'Condición',
    'language': 'Idioma',
    'foil': 'Foil',
    'set': 'Edición (set code)',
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
                '${preview.totalRows} filas detectadas',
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
              for (final entry in _fieldLabels.entries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          entry.value,
                          style: entry.key == 'name'
                              ? const TextStyle(fontWeight: FontWeight.w600)
                              : null,
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: DropdownButtonFormField<String?>(
                          value: state.columnMapping[entry.key],
                          decoration: const InputDecoration(
                            isDense: true,
                            border: OutlineInputBorder(),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          items: columns.map((col) {
                            return DropdownMenuItem<String?>(
                              value: col,
                              child: Text(col ?? '— Ignorar —'),
                            );
                          }).toList(),
                          onChanged: (val) =>
                              notifier.updateColumnMapping(entry.key, val),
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
            child: const Text('Siguiente: Destino'),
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
                '¿Dónde guardar las cartas?',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Opcional — podés dejar sin asignar.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
              // Contenedor
              DropdownButtonFormField<String?>(
                value: state.locationId,
                decoration: const InputDecoration(
                  labelText: 'Contenedor',
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text('— Sin contenedor —'),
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
                decoration: const InputDecoration(
                  labelText: 'Mazo',
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text('— Sin mazo —'),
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
                child: const Text('Atrás'),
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
                          'Importar ${state.preview?.totalRows ?? 0} cartas',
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
            'Importando cartas…',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 32),
          LinearProgressIndicator(value: progress),
          const SizedBox(height: 16),
          Text('$processed / $total cartas procesadas'),
          if (job != null) ...[
            const SizedBox(height: 8),
            Text(
              '${job.created} agregadas · ${job.skipped} ya existían · ${job.errors.length} errores',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: 32),
          TextButton.icon(
            icon: const Icon(Icons.refresh),
            label: const Text('Actualizar estado'),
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
            isFailed ? 'Importación fallida' : '¡Importación completa!',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          if (job != null && !isFailed) ...[
            const SizedBox(height: 8),
            Text(
              '${job.created} cartas agregadas · ${job.skipped} ya existían',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (job.errors.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                '${job.errors.length} errores (cartas no encontradas)',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
          const SizedBox(height: 32),
          FilledButton.icon(
            icon: const Icon(Icons.style),
            label: const Text('Ver colección'),
            onPressed: () {
              ref.read(importNotifierProvider.notifier).reset();
              context.go('/');
            },
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            icon: const Icon(Icons.upload_file),
            label: const Text('Importar otro archivo'),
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
            'Error al importar',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            state.errorMessage ?? 'Error desconocido',
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: () => ref.read(importNotifierProvider.notifier).reset(),
            child: const Text('Intentar de nuevo'),
          ),
        ],
      ),
    );
  }
}

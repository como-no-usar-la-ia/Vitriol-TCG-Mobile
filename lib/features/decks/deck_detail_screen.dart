import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/deck.dart';
import '../../providers/deck_provider.dart';
import '../shared/widgets/error_snackbar.dart';
import 'widgets/add_card_sheet.dart';
import 'widgets/basic_lands_sheet.dart';
import 'widgets/deck_cards_list.dart';
import 'widgets/deck_form_sheet.dart';
import 'widgets/deck_stats_header.dart';
import 'widgets/proxy_pdf_sheet.dart';

class DeckDetailScreen extends ConsumerWidget {
  final String id;

  const DeckDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deck = ref
        .watch(deckNotifierProvider)
        .items
        .where((d) => d.id == id)
        .firstOrNull;

    if (deck == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Mazo')),
        body: const Center(child: Text('Mazo no encontrado')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(deck.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf_outlined),
            tooltip: 'Generar proxies PDF',
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => ProxyPdfSheet(deck: deck),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            tooltip: 'Agregar carta',
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => AddCardSheet(deck: deck),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            tooltip: 'Analizar',
            onPressed: () => context.push(
              '/decks/${deck.id}/analysis',
              extra: {
                'formatId': deck.formatId,
                'gameId': deck.gameId,
              },
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Editar',
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => DeckFormSheet.edit(deck: deck),
            ),
          ),
          IconButton(
            icon: Icon(
              deck.isArchived
                  ? Icons.unarchive_outlined
                  : Icons.archive_outlined,
            ),
            tooltip: deck.isArchived ? 'Desarchivar' : 'Archivar',
            onPressed: () => _toggleArchive(context, ref, deck),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Eliminar',
            onPressed: () => _confirmDelete(context, ref, deck),
          ),
        ],
      ),
      body: Column(
        children: [
          DeckStatsHeader(deckId: id, deck: deck),
          Expanded(child: DeckCardsList(deckId: id)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.terrain),
        label: const Text('Tierras básicas'),
        onPressed: () => _showBasicLandsSheet(context, id),
      ),
    );
  }

  void _showBasicLandsSheet(BuildContext context, String deckId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => BasicLandsSheet(deckId: deckId),
    );
  }

  Future<void> _toggleArchive(
      BuildContext context, WidgetRef ref, Deck deck) async {
    try {
      await ref
          .read(deckNotifierProvider.notifier)
          .update(deck.id, UpdateDeckRequest(isArchived: !deck.isArchived));
      if (context.mounted) {
        showSuccessSnackBar(
          context,
          deck.isArchived ? '✓ Mazo desarchivado' : '✓ Mazo archivado',
        );
      }
    } catch (e) {
      if (context.mounted) showErrorSnackBar(context, e);
    }
  }

  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref, Deck deck) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar mazo'),
        content: Text(
            '¿Eliminar "${deck.name}"? Las cartas volverán a la colección.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(ctx).colorScheme.error),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      try {
        await ref.read(deckNotifierProvider.notifier).delete(deck.id);
        if (context.mounted) context.pop();
      } catch (e) {
        if (context.mounted) showErrorSnackBar(context, e);
      }
    }
  }
}

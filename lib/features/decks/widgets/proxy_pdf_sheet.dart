import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../models/deck.dart';
import '../../../providers/deck_provider.dart';
import '../../shared/widgets/error_snackbar.dart';

/// Bottom sheet para generar y compartir el PDF de proxies del mazo.
class ProxyPdfSheet extends ConsumerStatefulWidget {
  final Deck deck;

  const ProxyPdfSheet({super.key, required this.deck});

  @override
  ConsumerState<ProxyPdfSheet> createState() => _ProxyPdfSheetState();
}

class _ProxyPdfSheetState extends ConsumerState<ProxyPdfSheet> {
  bool _includeSideboard = false;
  bool _generating = false;
  String? _error;

  Future<void> _generate() async {
    setState(() {
      _generating = true;
      _error = null;
    });

    try {
      final bytes = await ref.read(deckNotifierProvider.notifier).downloadProxyPdf(
            widget.deck.id,
            includeSideboard: _includeSideboard,
          );

      // Guardar en directorio temporal
      final tempDir = await getTemporaryDirectory();
      final deckSlug = widget.deck.name
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
          .substring(0, widget.deck.name.length.clamp(0, 30));
      final file =
          File('${tempDir.path}/proxy_$deckSlug.pdf');
      await file.writeAsBytes(bytes);

      if (!mounted) return;

      // Compartir con el sistema (viewer de PDF, impresora, etc.)
      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'application/pdf')],
        subject: context.l10n.proxyPdfSubject(widget.deck.name),
      );

      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
        showErrorSnackBar(context, e);
      }
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 32,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título
          Row(
            children: [
              const Icon(Icons.picture_as_pdf_outlined),
              const SizedBox(width: 8),
              Text(
                context.l10n.navGenerateProxies,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            widget.deck.name,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 20),

          // Descripción del formato
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color:
                  Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 16,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    context.l10n.labelPdfLayout,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context)
                              .colorScheme
                              .onSurfaceVariant,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Toggle sideboard
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(context.l10n.labelIncludeSideboard),
            subtitle: Text(context.l10n.hintIncludeSideboard),
            value: _includeSideboard,
            onChanged: _generating
                ? null
                : (v) => setState(() => _includeSideboard = v),
          ),
          const SizedBox(height: 20),

          // Botón generar
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              icon: _generating
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : const Icon(Icons.download_outlined),
              label: Text(
                  _generating ? context.l10n.msgGeneratingPdf : context.l10n.actionGenerateAndShare),
              onPressed: _generating ? null : _generate,
            ),
          ),

          // Error
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

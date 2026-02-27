import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// A reusable fullscreen card image viewer with zoom support.
/// Can be opened as a dialog or bottom sheet.
class CardImageViewer {
  /// Shows the card image in a fullscreen dialog with zoom support.
  static void show(
    BuildContext context, {
    required String? imageUri,
    required String cardName,
    String? setCode,
    String? rarity,
    double? similarity,
  }) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withAlpha(200),
      builder: (context) => _CardImageDialog(
        imageUri: imageUri,
        cardName: cardName,
        setCode: setCode,
        rarity: rarity,
        similarity: similarity,
      ),
    );
  }
}

class _CardImageDialog extends StatelessWidget {
  final String? imageUri;
  final String cardName;
  final String? setCode;
  final String? rarity;
  final double? similarity;

  const _CardImageDialog({
    required this.imageUri,
    required this.cardName,
    this.setCode,
    this.rarity,
    this.similarity,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Dialog.fullscreen(
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            // Close button
            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white, size: 28),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ),
            ),
            // Card image with zoom
            Center(
              child: imageUri != null
                  ? InteractiveViewer(
                      minScale: 0.5,
                      maxScale: 4.0,
                      child: CachedNetworkImage(
                        imageUrl: imageUri!,
                        fit: BoxFit.contain,
                        placeholder: (_, __) => const SizedBox(
                          height: 100,
                          child: Center(
                            child: CircularProgressIndicator(color: Colors.white),
                          ),
                        ),
                        errorWidget: (_, __, ___) => _PlaceholderCard(cardName: cardName),
                      ),
                    )
                  : _PlaceholderCard(cardName: cardName),
            ),
            // Card info at bottom
            Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              cardName,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (similarity != null) ...[
                            const SizedBox(width: 8),
                            _SimilarityBadge(similarity: similarity!),
                          ],
                        ],
                      ),
                      if (setCode != null || rarity != null) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            if (setCode != null)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  setCode!.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                                  ),
                                ),
                              ),
                            if (rarity != null) ...[
                              const SizedBox(width: 8),
                              Text(
                                rarity!,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                      const SizedBox(height: 8),
                      Text(
                        'Tocá fuera para cerrar',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant.withAlpha(150),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderCard extends StatelessWidget {
  final String cardName;

  const _PlaceholderCard({required this.cardName});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      height: 336,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.style_outlined, size: 64),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              cardName,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}

class _SimilarityBadge extends StatelessWidget {
  final double similarity;

  const _SimilarityBadge({required this.similarity});

  @override
  Widget build(BuildContext context) {
    final Color color;
    if (similarity >= 0.8) {
      color = Colors.green.shade600;
    } else if (similarity >= 0.6) {
      color = Colors.orange.shade600;
    } else {
      color = Theme.of(context).colorScheme.onSurfaceVariant;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        border: Border.all(color: color, width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '${(similarity * 100).round()}%',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../models/search.dart';
import '../../shared/widgets/card_image_viewer.dart';

class CardMatchList extends StatelessWidget {
  final List<CardSearchResult> results;
  final bool isLoading;
  final String query;
  final ValueChanged<CardSearchResult> onTap;

  const CardMatchList({
    super.key,
    required this.results,
    required this.isLoading,
    required this.query,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (results.isEmpty && query.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text(
            context.l10n.scanMsgNoSearchResults(query),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: results.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, i) {
        final card = results[i];
        return ListTile(
          leading: GestureDetector(
            onTap: () => CardImageViewer.show(
              context,
              imageUri: card.imageUri,
              cardName: card.name,
            ),
            child: card.imageUri != null
                ? Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: CachedNetworkImage(
                          imageUrl: card.imageUri!,
                          width: 36,
                          height: 50,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(
                            width: 36,
                            height: 50,
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          ),
                          errorWidget: (_, __, ___) => const Icon(Icons.style_outlined),
                        ),
                      ),
                      Positioned(
                        right: 2,
                        bottom: 2,
                        child: Icon(
                          Icons.zoom_in,
                          size: 14,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  )
                : const Icon(Icons.style_outlined),
          ),
          title: Text(
            card.name,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          subtitle: Text(context.l10n.labelVersionCount(card.printCount)),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => onTap(card),
        );
      },
    );
  }
}

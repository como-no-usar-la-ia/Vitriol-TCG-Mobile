import 'package:flutter/material.dart';

class LegalityBadge extends StatelessWidget {
  final String status;

  const LegalityBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (color, label) = switch (status) {
      'banned' => (Colors.red, 'BANEADA'),
      'restricted' => (Colors.orange, 'RESTRINGIDA'),
      _ => (Colors.transparent, ''),
    };

    if (color == Colors.transparent) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

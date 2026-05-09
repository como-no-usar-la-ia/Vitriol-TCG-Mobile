import 'package:flutter/material.dart';
import '../../../core/theme/vitriol_theme.dart';

/// Rareza canónica de carta (compatible con cualquier juego del catálogo).
enum CardRarity { common, uncommon, rare, mythic }

/// Badge de rareza: C / U / R / M con color semántico Vitriol.
class RarityBadge extends StatelessWidget {
  final CardRarity rarity;
  final bool compact;

  const RarityBadge({
    super.key,
    required this.rarity,
    this.compact = false,
  });

  /// Construye el badge desde el string que devuelve la API ("common", "rare", etc).
  factory RarityBadge.fromString(String value, {bool compact = false}) {
    final r = switch (value.toLowerCase()) {
      'uncommon' => CardRarity.uncommon,
      'rare' => CardRarity.rare,
      'mythic' || 'mythic rare' => CardRarity.mythic,
      _ => CardRarity.common,
    };
    return RarityBadge(rarity: r, compact: compact);
  }

  String get _label => switch (rarity) {
        CardRarity.common => 'C',
        CardRarity.uncommon => 'U',
        CardRarity.rare => 'R',
        CardRarity.mythic => 'M',
      };

  Color get _color => switch (rarity) {
        CardRarity.common => VitrioleColors.ash,
        CardRarity.uncommon => VitrioleColors.vitriolPrimary,
        CardRarity.rare => VitrioleColors.brass,
        CardRarity.mythic => VitrioleColors.rustWarning,
      };

  @override
  Widget build(BuildContext context) {
    final color = _color;
    return Container(
      padding: compact
          ? const EdgeInsets.symmetric(horizontal: 5, vertical: 1)
          : const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        border: Border.all(color: color.withOpacity(0.40), width: 1),
        borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
      ),
      child: Text(
        _label,
        style: TextStyle(
          fontFamily: VitrioleFont.mono,
          fontSize: compact ? 9 : 11,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

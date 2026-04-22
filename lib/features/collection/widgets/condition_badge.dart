import 'package:flutter/material.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';

/// Indicador visual de condición de carta.
/// Usado en ItemCard y cualquier vista donde se muestre la condición.
class ConditionBadge extends StatelessWidget {
  final String condition;
  final bool compact;

  const ConditionBadge({
    super.key,
    required this.condition,
    this.compact = true,
  });

  // Semáforo sobre paleta Vitriol: verde-vitriol → latón → óxido
  static const Map<String, Color> _colors = {
    'mint':              VitrioleColors.vitriolPrimary,
    'near_mint':         VitrioleColors.vitriolPrimary,
    'lightly_played':    VitrioleColors.brass,
    'played':            VitrioleColors.rustSoft,
    'moderately_played': VitrioleColors.rustSoft,
    'heavily_played':    VitrioleColors.rustWarning,
    'damaged':           VitrioleColors.rustWarning,
  };

  static const Map<String, String> _labels = {
    'mint': 'M',
    'near_mint': 'NM',
    'lightly_played': 'LP',
    'played': 'MP',
    'moderately_played': 'MP', // Alias for backwards compatibility
    'heavily_played': 'HP',
    'damaged': 'D',
  };

  Color get _color => _colors[condition] ?? VitrioleColors.ash;

  /// Devuelve el label completo localizado para la condición dada.
  static String fullLabelFor(BuildContext context, String condition) {
    final l10n = context.l10n;
    return switch (condition) {
      'mint'              => l10n.labelConditionMint,
      'near_mint'         => l10n.labelConditionNearMint,
      'lightly_played'    => l10n.labelConditionLightlyPlayed,
      'played'            => l10n.labelConditionModeratelyPlayed,
      'moderately_played' => l10n.labelConditionModeratelyPlayed,
      'heavily_played'    => l10n.labelConditionHeavilyPlayed,
      'damaged'           => l10n.labelConditionDamaged,
      _                   => condition,
    };
  }

  @override
  Widget build(BuildContext context) {
    final label = compact
        ? (_labels[condition] ?? condition.toUpperCase())
        : fullLabelFor(context, condition);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 10,
        vertical: compact ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(compact ? 4 : 6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: compact ? 11 : 13,
          fontWeight: FontWeight.w600,
          color: _color,
        ),
      ),
    );
  }

  /// Returns the color for a given condition.
  static Color colorFor(String condition) {
    return _colors[condition] ?? VitrioleColors.ash;
  }

  /// Returns the __REDACTADO_INTERNAL_API_SECRET__ label for a given condition.
  static String shortLabelFor(String condition) {
    return _labels[condition] ?? condition.toUpperCase();
  }
}

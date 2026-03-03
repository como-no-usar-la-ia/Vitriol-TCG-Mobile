import 'package:flutter/material.dart';

/// A colored badge displaying card condition.
/// Used in ItemCard and other places where condition is shown.
class ConditionBadge extends StatelessWidget {
  final String condition;
  final bool compact;

  const ConditionBadge({
    super.key,
    required this.condition,
    this.compact = true,
  });

  static const Map<String, Color> _colors = {
    'mint': Colors.green,
    'near_mint': Colors.lightGreen,
    'lightly_played': Colors.lime,
    'played': Colors.orange,
    'moderately_played': Colors.orange, // Alias for backwards compatibility
    'heavily_played': Colors.deepOrange,
    'damaged': Colors.red,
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

  static const Map<String, String> _fullLabels = {
    'mint': 'Mint',
    'near_mint': 'Near Mint',
    'lightly_played': 'Lightly Played',
    'played': 'Moderately Played',
    'moderately_played': 'Moderately Played', // Alias for backwards compatibility
    'heavily_played': 'Heavily Played',
    'damaged': 'Damaged',
  };

  Color get _color => _colors[condition] ?? Colors.grey;
  String get _label {
    if (compact) {
      return _labels[condition] ?? condition.toUpperCase();
    }
    return _fullLabels[condition] ?? condition;
  }

  @override
  Widget build(BuildContext context) {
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
        _label,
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
    return _colors[condition] ?? Colors.grey;
  }

  /// Returns the __REDACTADO_INTERNAL_API_SECRET__ label for a given condition.
  static String shortLabelFor(String condition) {
    return _labels[condition] ?? condition.toUpperCase();
  }

  /// Returns the full label for a given condition.
  static String fullLabelFor(String condition) {
    return _fullLabels[condition] ?? condition;
  }
}

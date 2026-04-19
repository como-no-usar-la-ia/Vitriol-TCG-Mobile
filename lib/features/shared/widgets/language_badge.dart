import 'package:flutter/material.dart';
import '../../../core/theme/vitriol_theme.dart';

/// Pill de idioma de carta: EN, ES, JP, etc.
class LanguageBadge extends StatelessWidget {
  final String languageCode;
  final bool compact;

  const LanguageBadge({
    super.key,
    required this.languageCode,
    this.compact = false,
  });

  // Idiomas no-latinos reciben un trato ligeramente distinto (sin uppercase forzado)
  static const _nonLatin = {'ja', 'jp', 'ko', 'ru', 'zh', 'zhs', 'zht', 'he', 'ar'};

  String get _display {
    final code = languageCode.toLowerCase();
    if (_nonLatin.contains(code)) {
      return switch (code) {
        'ja' || 'jp' => 'JP',
        'ko' => 'KO',
        'ru' => 'RU',
        'zh' || 'zhs' => 'CS',
        'zht' => 'CT',
        _ => languageCode.toUpperCase().substring(0, 2),
      };
    }
    return languageCode.toUpperCase().substring(0, languageCode.length.clamp(0, 2));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: compact
          ? const EdgeInsets.symmetric(horizontal: 4, vertical: 1)
          : const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: VitrioleColors.surfaceOverlay,
        border: Border.all(color: VitrioleColors.borderDim),
        borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
      ),
      child: Text(
        _display,
        style: TextStyle(
          fontFamily: VitrioleFont.mono,
          fontSize: compact ? 9 : 11,
          fontWeight: FontWeight.w600,
          color: VitrioleColors.ash,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

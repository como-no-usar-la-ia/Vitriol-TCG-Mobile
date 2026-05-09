import 'package:flutter/widgets.dart';
import '../extensions/context_extensions.dart';

/// Condiciones de carta con el label "Sin especificar" traducido vía l10n.
List<(String?, String)> buildCardConditions(BuildContext context) => [
      (null, context.l10n.labelUnspecified),
      ('mint', 'Mint'),
      ('near_mint', 'Near Mint'),
      ('lightly_played', 'Lightly Played'),
      ('played', 'Mod. Played'),
      ('heavily_played', 'Heavily Played'),
      ('damaged', 'Damaged'),
    ];

/// Variantes sin el null para filtros (donde "Sin especificar" no aplica).
const cardConditionsForFilter = [
  ('mint', 'Mint'),
  ('near_mint', 'Near Mint'),
  ('lightly_played', 'Lightly Played'),
  ('played', 'Mod. Played'),
  ('heavily_played', 'Heavily Played'),
  ('damaged', 'Damaged'),
];

/// Idiomas disponibles para cartas, con labels traducidos.
///
/// Se construye en tiempo de render porque las etiquetas vienen de
/// [AppLocalizations]; no puede ser `const`.
List<(String?, String)> buildCardLanguages(BuildContext context) {
  final l = context.l10n;
  return [
    (null, l.labelUnspecified),
    ('en', l.labelLanguageEn),
    ('es', l.labelLanguageEs),
    ('fr', l.labelLanguageFr),
    ('de', l.labelLanguageDe),
    ('it', l.labelLanguageIt),
    ('pt', l.labelLanguagePt),
    ('ja', l.labelLanguageJa),
    ('ko', l.labelLanguageKo),
    ('ru', l.labelLanguageRu),
    ('zhs', l.labelLanguageZhs),
    ('zht', l.labelLanguageZht),
  ];
}

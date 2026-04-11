/// Condiciones de carta y sus labels, compartidas entre filtros, formularios y scan.
const cardConditions = [
  (null, 'Sin especificar'),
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

/// Idiomas disponibles para cartas.
const cardLanguages = [
  (null, 'Sin especificar'),
  ('en', 'Inglés'),
  ('es', 'Español'),
  ('fr', 'Francés'),
  ('de', 'Alemán'),
  ('it', 'Italiano'),
  ('pt', 'Portugués'),
  ('ja', 'Japonés'),
  ('ko', 'Coreano'),
  ('ru', 'Ruso'),
  ('zhs', 'Chino Simplificado'),
  ('zht', 'Chino Tradicional'),
];

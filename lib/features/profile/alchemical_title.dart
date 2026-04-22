import 'package:flutter/material.dart';

import '../../core/extensions/context_extensions.dart';

/// Sistema de títulos alquímicos basado en la cantidad de cartas en colección.
class AlchemicalTitle {
  final int minimoCartas;

  const AlchemicalTitle({
    required this.minimoCartas,
  });

  /// Título localizado.
  String titulo(BuildContext context) => _tituloFor(context, minimoCartas);

  /// Descripción localizada.
  String descripcion(BuildContext context) => _descripcionFor(context, minimoCartas);
}

String _tituloFor(BuildContext context, int minimo) => switch (minimo) {
  0 => context.l10n.profileTitleInitiate,
  100 => context.l10n.profileTitleApprentice,
  500 => context.l10n.profileTitleDistiller,
  2000 => context.l10n.profileTitleTransmuter,
  5000 => context.l10n.profileTitleAlchemist,
  10000 => context.l10n.profileTitleGrandMaster,
  _ => context.l10n.profileTitleInitiate,
};

String _descripcionFor(BuildContext context, int minimo) => switch (minimo) {
  0 => context.l10n.profileTitleInitiateDesc,
  100 => context.l10n.profileTitleApprenticeDesc,
  500 => context.l10n.profileTitleDistillerDesc,
  2000 => context.l10n.profileTitleTransmuterDesc,
  5000 => context.l10n.profileTitleAlchemistDesc,
  10000 => context.l10n.profileTitleGrandMasterDesc,
  _ => context.l10n.profileTitleInitiateDesc,
};

const _titulos = [
  AlchemicalTitle(minimoCartas: 0),
  AlchemicalTitle(minimoCartas: 100),
  AlchemicalTitle(minimoCartas: 500),
  AlchemicalTitle(minimoCartas: 2000),
  AlchemicalTitle(minimoCartas: 5000),
  AlchemicalTitle(minimoCartas: 10000),
];

/// Retorna el título alquímico correspondiente a la cantidad de cartas únicas.
AlchemicalTitle getTituloAlquimico(int totalItems) {
  AlchemicalTitle resultado = _titulos.first;
  for (final titulo in _titulos) {
    if (totalItems >= titulo.minimoCartas) {
      resultado = titulo;
    }
  }
  return resultado;
}

/// Retorna el progreso hacia el siguiente título (0.0 a 1.0).
/// Retorna 1.0 si ya es el título máximo.
double getProgresoTitulo(int totalItems) {
  for (int i = 0; i < _titulos.length - 1; i++) {
    final actual = _titulos[i];
    final siguiente = _titulos[i + 1];
    if (totalItems < siguiente.minimoCartas) {
      final rango = siguiente.minimoCartas - actual.minimoCartas;
      final avance = totalItems - actual.minimoCartas;
      return avance / rango;
    }
  }
  return 1.0;
}

/// Retorna el mínimo de cartas para el siguiente título, o null si es el máximo.
int? getMinSiguienteTitulo(int totalItems) {
  for (int i = 0; i < _titulos.length - 1; i++) {
    if (totalItems < _titulos[i + 1].minimoCartas) {
      return _titulos[i + 1].minimoCartas;
    }
  }
  return null;
}

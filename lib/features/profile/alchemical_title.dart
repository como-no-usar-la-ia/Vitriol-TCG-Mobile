/// Sistema de títulos alquímicos basado en la cantidad de cartas en colección.
class AlchemicalTitle {
  final String titulo;
  final String descripcion;
  final int minimoCartas;

  const AlchemicalTitle({
    required this.titulo,
    required this.descripcion,
    required this.minimoCartas,
  });
}

const _titulos = [
  AlchemicalTitle(
    titulo: 'El Iniciado',
    descripcion: 'Apenas comienza a descubrir los secretos del arte.',
    minimoCartas: 0,
  ),
  AlchemicalTitle(
    titulo: 'El Aprendiz',
    descripcion: 'Sus primeras destilaciones toman forma.',
    minimoCartas: 100,
  ),
  AlchemicalTitle(
    titulo: 'El Destilador',
    descripcion: 'Separa lo puro de lo impuro con maestría.',
    minimoCartas: 500,
  ),
  AlchemicalTitle(
    titulo: 'El Transmutador',
    descripcion: 'Capaz de transformar lo mundano en extraordinario.',
    minimoCartas: 2000,
  ),
  AlchemicalTitle(
    titulo: 'El Alquimista',
    descripcion: 'Domina los cuatro elementos del arte.',
    minimoCartas: 5000,
  ),
  AlchemicalTitle(
    titulo: 'El Gran Maestro',
    descripcion: 'Ha rozado la piedra filosofal.',
    minimoCartas: 10000,
  ),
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

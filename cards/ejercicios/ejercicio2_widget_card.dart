// ============================================================
// EJERCICIO 2: Clase WidgetCard
// Atributos: id, tipo, _interacciones (privado).
// Métodos: registrarInteraccion(), frecuenciaPromedio(n).
// ============================================================

class WidgetCard {
  final String id;
  final String tipo;
  final List<DateTime> _interacciones = [];

  WidgetCard({required this.id, required this.tipo});

  /// Registra un tap o interacción del usuario en este momento.
  void registrarInteraccion() {
    _interacciones.add(DateTime.now());
  }

  /// Devuelve la frecuencia promedio de uso (interacciones/minuto)
  /// calculada sobre las últimas [n] interacciones.
  double frecuenciaPromedio(int n) {
    if (_interacciones.length < 2) return 0.0;

    final ultimas = _interacciones.length <= n
        ? _interacciones
        : _interacciones.sublist(_interacciones.length - n);

    if (ultimas.length < 2) return 0.0;

    final duracionMinutos = ultimas.last
            .difference(ultimas.first)
            .inSeconds /
        60.0;

    if (duracionMinutos == 0) return 0.0;

    return (ultimas.length - 1) / duracionMinutos;
  }

  int get totalInteracciones => _interacciones.length;

  @override
  String toString() =>
      'WidgetCard(id: $id, tipo: $tipo, interacciones: ${_interacciones.length})';
}
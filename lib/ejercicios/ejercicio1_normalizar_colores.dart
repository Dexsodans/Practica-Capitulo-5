// ============================================================
// EJERCICIO 1: normalizarColores
// Recibe una lista de colores (brillo 0-255) y devuelve
// una nueva lista con valores escalados al rango [0, 1].
// ============================================================

List<double> normalizarColores(List<double> colores) {
  if (colores.isEmpty) return [];

  final double minVal = colores.reduce((a, b) => a < b ? a : b);
  final double maxVal = colores.reduce((a, b) => a > b ? a : b);

  // Si todos los valores son iguales, evitamos división entre cero
  if (maxVal == minVal) return colores.map((_) => 0.0).toList();

  return colores.map((c) => (c - minVal) / (maxVal - minVal)).toList();
}
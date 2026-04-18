// ============================================================
// EJERCICIO 6: Función tipoLayout(ancho)
// Determina el tipo de diseño responsivo según el ancho.
// mobile < 600 | tablet < 1024 | desktop >= 1024
// ============================================================

String tipoLayout(double ancho) {
  if (ancho < 600) return 'mobile';
  if (ancho < 1024) return 'tablet';
  return 'desktop';
}
// ============================================================
// EJERCICIO 3: Jerarquía de clases ComponenteUI
// Clase abstracta con subclases BotonPrimario y TarjetaInformativa.
// Cada una sobrescribe render() devolviendo su widget con estilos.
// ============================================================

import 'package:flutter/material.dart';

/// Clase abstracta base
abstract class ComponenteUI {
  final String etiqueta;
  const ComponenteUI({required this.etiqueta});

  /// Cada subclase devuelve su propio Widget con estilos.
  Widget render();
}

/// Botón primario con estilo destacado
class BotonPrimario extends ComponenteUI {
  final VoidCallback? onPressed;

  const BotonPrimario({required super.etiqueta, this.onPressed});

  @override
  Widget render() {
    return ElevatedButton(
      onPressed: onPressed ?? () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
      ),
      child: Text(
        etiqueta,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}

/// Tarjeta informativa con título y contenedor estilizado
class TarjetaInformativa extends ComponenteUI {
  final String descripcion;

  const TarjetaInformativa({
    required super.etiqueta,
    required this.descripcion,
  });

  @override
  Widget render() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: const Color(0xFFF0EFFF),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              etiqueta,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6C63FF),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              descripcion,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
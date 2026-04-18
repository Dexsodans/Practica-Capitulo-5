// ============================================================
// EJERCICIO 7: Jerarquía EvaluadorUX
// Clase abstracta con subclases EvaluadorUsabilidad y
// EvaluadorAccesibilidad. Cada una calcula sus métricas propias.
// ============================================================

/// Resultado de una evaluación UX
class ResultadoEvaluacion {
  final String nombre;
  final double puntaje; // 0.0 a 100.0
  final String descripcion;
  final List<String> recomendaciones;

  ResultadoEvaluacion({
    required this.nombre,
    required this.puntaje,
    required this.descripcion,
    required this.recomendaciones,
  });
}

/// Clase abstracta base
abstract class EvaluadorUX {
  final String nombreEvaluador;
  const EvaluadorUX({required this.nombreEvaluador});

  /// Cada subclase implementa su propia métrica.
  ResultadoEvaluacion evaluar(Map<String, dynamic> datos);
}

/// Evalúa usabilidad: claridad, navegación, eficiencia
class EvaluadorUsabilidad extends EvaluadorUX {
  const EvaluadorUsabilidad() : super(nombreEvaluador: 'Usabilidad');

  @override
  ResultadoEvaluacion evaluar(Map<String, dynamic> datos) {
    final int clics = datos['clics_promedio'] ?? 5;
    final double tiempoTarea = datos['tiempo_tarea_seg'] ?? 30.0;
    final int errores = datos['errores'] ?? 2;

    // Fórmula simple de puntaje
    double puntaje = 100 - (clics * 3) - (tiempoTarea * 0.5) - (errores * 5);
    puntaje = puntaje.clamp(0, 100);

    return ResultadoEvaluacion(
      nombre: 'Usabilidad',
      puntaje: puntaje,
      descripcion: 'Evalúa eficiencia, claridad y facilidad de navegación.',
      recomendaciones: [
        if (clics > 4) 'Reducir pasos para completar tareas clave.',
        if (tiempoTarea > 20) 'Simplificar flujos de usuario.',
        if (errores > 1) 'Mejorar mensajes de validación y guías.',
        'Añadir tooltips en acciones poco obvias.',
      ],
    );
  }
}

/// Evalúa accesibilidad: contraste, tamaño de texto, semántica
class EvaluadorAccesibilidad extends EvaluadorUX {
  const EvaluadorAccesibilidad() : super(nombreEvaluador: 'Accesibilidad');

  @override
  ResultadoEvaluacion evaluar(Map<String, dynamic> datos) {
    final double contraste = datos['ratio_contraste'] ?? 3.0;
    final double tamanoTexto = datos['tamano_texto_sp'] ?? 12.0;
    final bool tieneSemantica = datos['semantica'] ?? false;

    double puntaje = 0;
    if (contraste >= 4.5) puntaje += 40;
    else if (contraste >= 3.0) puntaje += 20;

    if (tamanoTexto >= 16) puntaje += 30;
    else if (tamanoTexto >= 12) puntaje += 15;

    if (tieneSemantica) puntaje += 30;

    return ResultadoEvaluacion(
      nombre: 'Accesibilidad',
      puntaje: puntaje,
      descripcion: 'Evalúa contraste, legibilidad y semántica para todos los usuarios.',
      recomendaciones: [
        if (contraste < 4.5) 'Aumentar contraste de color a ratio ≥ 4.5 (WCAG AA).',
        if (tamanoTexto < 16) 'Usar tamaño mínimo de texto 16sp.',
        if (!tieneSemantica) 'Agregar Semantics widgets para lectores de pantalla.',
        'Probar con TalkBack / VoiceOver.',
      ],
    );
  }
}
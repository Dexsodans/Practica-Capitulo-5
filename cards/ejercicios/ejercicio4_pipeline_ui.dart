// ============================================================
// EJERCICIO 4: PipelineUI
// Encadena 3 pasos: CargaDatos → TransformacionVisual → Renderizado.
// Cada etapa es una clase con su propia responsabilidad.
// ============================================================

import 'package:flutter/material.dart';

/// ETAPA 1 — Carga de datos (simula fetch de datos)
class CargaDatos {
  List<Map<String, dynamic>> cargar() {
    return [
      {'nombre': 'Flutter', 'version': 3.19, 'activo': true},
      {'nombre': 'Dart', 'version': 3.3, 'activo': true},
      {'nombre': 'React Native', 'version': 0.73, 'activo': false},
    ];
  }
}

/// ETAPA 2 — Transformación visual (filtra y formatea)
class TransformacionVisual {
  List<Map<String, dynamic>> transformar(List<Map<String, dynamic>> datos) {
    return datos
        .where((d) => d['activo'] == true)
        .map(
          (d) => {
            'titulo': d['nombre'],
            'subtitulo': 'v${d['version']}',
            'color': const Color(0xFF6C63FF),
          },
        )
        .toList();
  }
}

/// ETAPA 3 — Renderizado en pantalla
class RenderizadoPantalla {
  Widget renderizar(List<Map<String, dynamic>> items) {
    return Column(
      children: items
          .map(
            (item) => Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (item['color'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: item['color'] as Color),
              ),
              child: Row(
                children: [
                  Icon(Icons.widgets, color: item['color'] as Color),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['titulo'],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: item['color'] as Color,
                        ),
                      ),
                      Text(
                        item['subtitulo'],
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

/// Orquestador del pipeline completo
class PipelineUI {
  final _carga = CargaDatos();
  final _transformacion = TransformacionVisual();
  final _renderizado = RenderizadoPantalla();

  Widget ejecutar() {
    final datos = _carga.cargar();
    final transformados = _transformacion.transformar(datos);
    return _renderizado.renderizar(transformados);
  }
}
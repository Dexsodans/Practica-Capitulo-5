import 'package:flutter/material.dart';
import '../ejercicios/ejercicio4_pipeline_ui.dart';

class Screen4PipelineUI extends StatelessWidget {
  const Screen4PipelineUI({super.key});

  @override
  Widget build(BuildContext context) {
    final pipeline = PipelineUI();

    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 4 — PipelineUI')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _etapaIndicador(1, 'CargaDatos', 'Carga lista de frameworks', Icons.download),
            _flecha(),
            _etapaIndicador(2, 'TransformacionVisual', 'Filtra activos y formatea', Icons.tune),
            _flecha(),
            _etapaIndicador(3, 'RenderizadoPantalla', 'Construye widgets', Icons.phone_android),
            const Divider(height: 32),
            const Text(
              'Resultado del pipeline:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            pipeline.ejecutar(),
          ],
        ),
      ),
    );
  }

  Widget _etapaIndicador(int num, String titulo, String desc, IconData icono) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0EFFF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF6C63FF).withOpacity(0.4)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF6C63FF),
            child: Text('$num', style: const TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 12),
          Icon(icono, color: const Color(0xFF6C63FF)),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(desc, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _flecha() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 20),
      child: Icon(Icons.arrow_downward, color: Color(0xFF6C63FF)),
    );
  }
}
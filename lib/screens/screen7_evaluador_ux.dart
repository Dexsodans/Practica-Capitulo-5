import 'package:flutter/material.dart';
import '../ejercicios/ejercicio7_evaluador_ux.dart';

class Screen7EvaluadorUX extends StatefulWidget {
  const Screen7EvaluadorUX({super.key});
  @override
  State<Screen7EvaluadorUX> createState() => _State();
}

class _State extends State<Screen7EvaluadorUX> {
  // Parámetros de usabilidad
  double _clics = 4;
  double _tiempo = 25;
  double _errores = 2;

  // Parámetros de accesibilidad
  double _contraste = 3.5;
  double _tamTexto = 14;
  bool _semantica = false;

  ResultadoEvaluacion? _resUsabilidad;
  ResultadoEvaluacion? _resAccesibilidad;

  void _evaluar() {
    final evUs = const EvaluadorUsabilidad();
    final evAc = const EvaluadorAccesibilidad();
    setState(() {
      _resUsabilidad = evUs.evaluar({
        'clics_promedio': _clics.round(),
        'tiempo_tarea_seg': _tiempo,
        'errores': _errores.round(),
      });
      _resAccesibilidad = evAc.evaluar({
        'ratio_contraste': _contraste,
        'tamano_texto_sp': _tamTexto,
        'semantica': _semantica,
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 7 — EvaluadorUX')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _seccion('Parámetros de Usabilidad', [
              _slider('Clics promedio', _clics, 1, 15, (v) => setState(() => _clics = v)),
              _slider('Tiempo de tarea (s)', _tiempo, 5, 120, (v) => setState(() => _tiempo = v)),
              _slider('Errores', _errores, 0, 10, (v) => setState(() => _errores = v)),
            ]),
            const SizedBox(height: 16),
            _seccion('Parámetros de Accesibilidad', [
              _slider('Ratio contraste', _contraste, 1, 10, (v) => setState(() => _contraste = v)),
              _slider('Tamaño texto (sp)', _tamTexto, 8, 32, (v) => setState(() => _tamTexto = v)),
              SwitchListTile(
                title: const Text('Semántica implementada'),
                value: _semantica,
                onChanged: (v) => setState(() => _semantica = v),
                activeColor: const Color(0xFF6C63FF),
              ),
            ]),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton.icon(
                onPressed: _evaluar,
                icon: const Icon(Icons.analytics),
                label: const Text('Evaluar UX'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                ),
              ),
            ),
            if (_resUsabilidad != null) ...[
              const SizedBox(height: 24),
              _resultadoCard(_resUsabilidad!, Colors.blue),
              const SizedBox(height: 12),
              _resultadoCard(_resAccesibilidad!, Colors.teal),
            ],
          ],
        ),
      ),
    );
  }

  Widget _seccion(String titulo, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
          ...children,
        ],
      ),
    );
  }

  Widget _slider(String label, double value, double min, double max, ValueChanged<double> onChanged) {
    return Row(
      children: [
        SizedBox(width: 140, child: Text(label, style: const TextStyle(fontSize: 13))),
        Expanded(
          child: Slider(
            value: value,
            min: min,
            max: max,
            activeColor: const Color(0xFF6C63FF),
            onChanged: onChanged,
          ),
        ),
        SizedBox(width: 36, child: Text(value.toStringAsFixed(1), style: const TextStyle(fontSize: 12))),
      ],
    );
  }

  Widget _resultadoCard(ResultadoEvaluacion res, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(res.nombre,
                    style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
                const Spacer(),
                Text(
                  '${res.puntaje.toStringAsFixed(1)} / 100',
                  style: TextStyle(fontWeight: FontWeight.bold, color: color),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: res.puntaje / 100,
              color: color,
              backgroundColor: color.withOpacity(0.15),
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 10),
            Text(res.descripcion, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 8),
            ...res.recomendaciones.map(
              (r) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.arrow_right, size: 16, color: color),
                    Expanded(child: Text(r, style: const TextStyle(fontSize: 12))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
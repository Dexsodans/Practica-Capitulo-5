import 'package:flutter/material.dart';
import '../ejercicios/ejercicio1_normalizar_colores.dart';

class Screen1NormalizarColores extends StatefulWidget {
  const Screen1NormalizarColores({super.key});
  @override
  State<Screen1NormalizarColores> createState() => _State();
}

class _State extends State<Screen1NormalizarColores> {
  final _controller = TextEditingController(text: '200, 50, 128, 255, 10');
  List<double> _originales = [];
  List<double> _normalizados = [];

  void _calcular() {
    final partes = _controller.text
        .split(',')
        .map((s) => double.tryParse(s.trim()))
        .whereType<double>()
        .toList();

    setState(() {
      _originales = partes;
      _normalizados = normalizarColores(partes);
    });
  }

  Color _colorDesdeDouble(double v) {
    final int g = (v * 255).round();
    return Color.fromARGB(255, g ~/ 2, g, 255 - g);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 1 — normalizarColores')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ingresa valores de brillo (0–255) separados por coma:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: '200, 50, 128, 255, 10',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _calcular,
                  child: const Text('Normalizar'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (_normalizados.isNotEmpty) ...[
              const Text('Resultado:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...List.generate(_originales.length, (i) {
                final norm = _normalizados[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 60,
                        child: Text(
                          _originales[i].toStringAsFixed(0),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: norm,
                            minHeight: 20,
                            backgroundColor: Colors.grey.shade200,
                            valueColor: AlwaysStoppedAnimation(
                              _colorDesdeDouble(norm),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 50,
                        child: Text(
                          norm.toStringAsFixed(3),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}
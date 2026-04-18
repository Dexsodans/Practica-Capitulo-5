import 'package:flutter/material.dart';
import '../ejercicios/ejercicio2_widget_card.dart';

class Screen2WidgetCard extends StatefulWidget {
  const Screen2WidgetCard({super.key});
  @override
  State<Screen2WidgetCard> createState() => _State();
}

class _State extends State<Screen2WidgetCard> {
  final WidgetCard _card = WidgetCard(id: 'card-001', tipo: 'Botón CTA');
  double _frecuencia = 0;
  int _n = 5;

  void _tap() {
    setState(() {
      _card.registrarInteraccion();
      _frecuencia = _card.frecuenciaPromedio(_n);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 2 — WidgetCard')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.widgets, color: Color(0xFF6C63FF)),
                        const SizedBox(width: 8),
                        Text(
                          _card.id,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const Spacer(),
                        Chip(
                          label: Text(_card.tipo),
                          backgroundColor: const Color(0xFFEDE9FE),
                          labelStyle: const TextStyle(color: Color(0xFF6C63FF)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _stat('Interacciones', '${_card.totalInteracciones}'),
                        _stat(
                          'Frec. promedio\n(últimas $_n)',
                          '${_frecuencia.toStringAsFixed(2)}/min',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('n interacciones: '),
                Slider(
                  value: _n.toDouble(),
                  min: 2,
                  max: 20,
                  divisions: 18,
                  label: '$_n',
                  onChanged: (v) => setState(() {
                    _n = v.round();
                    _frecuencia = _card.frecuenciaPromedio(_n);
                  }),
                ),
                Text('$_n'),
              ],
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: _tap,
                icon: const Icon(Icons.touch_app),
                label: const Text('Registrar tap'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF6C63FF),
          ),
        ),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
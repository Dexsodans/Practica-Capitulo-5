import 'package:flutter/material.dart';
import '../ejercicios/ejercicio6_tipo_layout.dart';

class Screen6TipoLayout extends StatefulWidget {
  const Screen6TipoLayout({super.key});
  @override
  State<Screen6TipoLayout> createState() => _State();
}

class _State extends State<Screen6TipoLayout> {
  double _ancho = 400;

  String get _tipo => tipoLayout(_ancho);

  IconData get _icono {
    switch (_tipo) {
      case 'mobile':
        return Icons.phone_android;
      case 'tablet':
        return Icons.tablet;
      default:
        return Icons.desktop_mac;
    }
  }

  Color get _color {
    switch (_tipo) {
      case 'mobile':
        return const Color(0xFF6C63FF);
      case 'tablet':
        return Colors.teal;
      default:
        return Colors.deepOrange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 6 — tipoLayout')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Arrastra para simular diferentes anchos de pantalla:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('0'),
                Expanded(
                  child: Slider(
                    value: _ancho,
                    min: 0,
                    max: 1400,
                    divisions: 140,
                    activeColor: _color,
                    onChanged: (v) => setState(() => _ancho = v),
                  ),
                ),
                const Text('1400'),
              ],
            ),
            Center(
              child: Text(
                '${_ancho.round()} px',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _color,
                ),
              ),
            ),
            const SizedBox(height: 24),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: _color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _color, width: 2),
              ),
              child: Column(
                children: [
                  Icon(_icono, size: 60, color: _color),
                  const SizedBox(height: 12),
                  Text(
                    _tipo.toUpperCase(),
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: _color,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Rangos:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _rango('mobile', '< 600px', const Color(0xFF6C63FF)),
            _rango('tablet', '600px – 1023px', Colors.teal),
            _rango('desktop', '≥ 1024px', Colors.deepOrange),
          ],
        ),
      ),
    );
  }

  Widget _rango(String nombre, String rango, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text('$nombre: ', style: TextStyle(fontWeight: FontWeight.bold, color: color)),
          Text(rango),
        ],
      ),
    );
  }
}
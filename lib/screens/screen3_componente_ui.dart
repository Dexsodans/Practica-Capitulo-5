import 'package:flutter/material.dart';
import '../ejercicios/ejercicio3_componente_ui.dart';

class Screen3ComponenteUI extends StatelessWidget {
  const Screen3ComponenteUI({super.key});

  @override
  Widget build(BuildContext context) {
    final boton = BotonPrimario(
      etiqueta: 'Confirmar Acción',
      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡BotonPrimario presionado!')),
      ),
    );

    final tarjeta = const TarjetaInformativa(
      etiqueta: 'Flutter Framework',
      descripcion:
          'Flutter es el toolkit de UI de Google para construir apps nativas compiladas para móvil, web y desktop desde una sola base de código.',
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 3 — ComponenteUI')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'BotonPrimario.render()',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            boton.render(),
            const SizedBox(height: 24),
            const Text(
              'TarjetaInformativa.render()',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            tarjeta.render(),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 12),
            const Text(
              'Jerarquía de clases:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _jerarquiaWidget(),
          ],
        ),
      ),
    );
  }

  Widget _jerarquiaWidget() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: const Text(
        'ComponenteUI (abstracto)\n'
        '├── BotonPrimario\n'
        '│     └── render() → ElevatedButton\n'
        '└── TarjetaInformativa\n'
        '      └── render() → Card',
        style: TextStyle(fontFamily: 'monospace', fontSize: 13),
      ),
    );
  }
}
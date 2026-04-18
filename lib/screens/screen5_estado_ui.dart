import 'package:flutter/material.dart';
import '../ejercicios/ejercicio5_estado_ui.dart';

class Screen5EstadoUI extends StatefulWidget {
  const Screen5EstadoUI({super.key});
  @override
  State<Screen5EstadoUI> createState() => _State();
}

class _State extends State<Screen5EstadoUI> {
  final EstadoUI _estado = EstadoUI();
  TipoEstado _estadoActual = TipoEstado.loading;
  String? _mensaje;

  @override
  void initState() {
    super.initState();
    _estado.suscribir((estado, mensaje) {
      setState(() {
        _estadoActual = estado;
        _mensaje = mensaje;
      });
    });
    _estado.setLoading();
  }

  Widget _buildEstadoWidget() {
    switch (_estadoActual) {
      case TipoEstado.loading:
        return Column(
          children: [
            const CircularProgressIndicator(color: Color(0xFF6C63FF)),
            const SizedBox(height: 12),
            Text(_mensaje ?? 'Cargando...'),
          ],
        );
      case TipoEstado.success:
        return Column(
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 60),
            const SizedBox(height: 12),
            Text(
              _mensaje ?? '¡Éxito!',
              style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
            ),
          ],
        );
      case TipoEstado.error:
        return Column(
          children: [
            const Icon(Icons.error, color: Colors.red, size: 60),
            const SizedBox(height: 12),
            Text(
              _mensaje ?? 'Error',
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 5 — EstadoUI')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Center(child: _buildEstadoWidget()),
            ),
            const SizedBox(height: 24),
            const Text(
              'Cambiar estado:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _estado.setLoading(),
                  icon: const Icon(Icons.hourglass_empty),
                  label: const Text('Loading'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                ),
                ElevatedButton.icon(
                  onPressed: () =>
                      _estado.setSuccess(mensaje: '¡Datos cargados correctamente!'),
                  icon: const Icon(Icons.check),
                  label: const Text('Success'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
                ElevatedButton.icon(
                  onPressed: () =>
                      _estado.setError(mensaje: 'Error: no se pudo conectar.'),
                  icon: const Icon(Icons.close),
                  label: const Text('Error'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Estado actual: ${_estadoActual.name.toUpperCase()}',
                      style: const TextStyle(fontFamily: 'monospace'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../ejercicios/ejercicio8_animacion_ui.dart';

class Screen8AnimacionUI extends StatelessWidget {
  const Screen8AnimacionUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 8 — AnimacionUI')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Animaciones disponibles:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            _animCard(
              'Fade',
              AnimacionUI(duracion: const Duration(milliseconds: 800), tipo: TipoAnimacion.fade),
              _demoWidget('Fade In', const Color(0xFF6C63FF)),
            ),

            const SizedBox(height: 16),

            _animCard(
              'Slide',
              AnimacionUI(duracion: const Duration(milliseconds: 700), tipo: TipoAnimacion.slide),
              _demoWidget('Slide Up', Colors.teal),
            ),

            const SizedBox(height: 16),

            _animCard(
              'Scale',
              AnimacionUI(
                duracion: const Duration(milliseconds: 600),
                tipo: TipoAnimacion.scale,
                curva: Curves.elasticOut,
              ),
              _demoWidget('Scale In', Colors.deepOrange),
            ),
          ],
        ),
      ),
    );
  }

  Widget _animCard(String nombre, AnimacionUI animacion, Widget hijo) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Chip(
                label: Text(nombre.toUpperCase()),
                backgroundColor: const Color(0xFFEDE9FE),
                labelStyle: const TextStyle(
                    color: Color(0xFF6C63FF), fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 8),
              Text(
                '${animacion.duracion.inMilliseconds}ms · ${animacion.curva.toString().split('.').last}',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: DemoAnimacion(animacion: animacion, hijo: hijo),
          ),
        ],
      ),
    );
  }

  Widget _demoWidget(String label, Color color) {
    return Container(
      width: 160,
      height: 60,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}
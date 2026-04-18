// ============================================================
// EJERCICIO 8: Clase AnimacionUI
// Atributos: duración y tipo (fade, slide, scale).
// Método aplicar(widget) integra la animación al componente.
// ============================================================

import 'package:flutter/material.dart';

enum TipoAnimacion { fade, slide, scale }

class AnimacionUI {
  final Duration duracion;
  final TipoAnimacion tipo;
  final Curve curva;

  const AnimacionUI({
    required this.duracion,
    required this.tipo,
    this.curva = Curves.easeInOut,
  });

  /// Envuelve el [widget] con la animación correspondiente.
  Widget aplicar(Widget widget, AnimationController controller) {
    final animation = CurvedAnimation(parent: controller, curve: curva);

    switch (tipo) {
      case TipoAnimacion.fade:
        return FadeTransition(opacity: animation, child: widget);

      case TipoAnimacion.slide:
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.3),
            end: Offset.zero,
          ).animate(animation),
          child: widget,
        );

      case TipoAnimacion.scale:
        return ScaleTransition(scale: animation, child: widget);
    }
  }

  @override
  String toString() =>
      'AnimacionUI(tipo: ${tipo.name}, duración: ${duracion.inMilliseconds}ms)';
}

/// Widget stateful de demostración que aplica AnimacionUI
class DemoAnimacion extends StatefulWidget {
  final AnimacionUI animacion;
  final Widget hijo;

  const DemoAnimacion({super.key, required this.animacion, required this.hijo});

  @override
  State<DemoAnimacion> createState() => _DemoAnimacionState();
}

class _DemoAnimacionState extends State<DemoAnimacion>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animacion.duracion,
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _replay() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.animacion.aplicar(widget.hijo, _controller),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: _replay,
          icon: const Icon(Icons.replay, size: 16),
          label: const Text('Repetir'),
        ),
      ],
    );
  }
}
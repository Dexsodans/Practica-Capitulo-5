import 'package:flutter/material.dart';
import 'screens/screen1_normalizar_colores.dart';
import 'screens/screen2_widget_card.dart';
import 'screens/screen3_componente_ui.dart';
import 'screens/screen4_pipeline_ui.dart';
import 'screens/screen5_estado_ui.dart';
import 'screens/screen6_tipo_layout.dart';
import 'screens/screen7_evaluador_ux.dart';
import 'screens/screen8_animacion_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicios Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C63FF)),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final List<_EjercicioInfo> ejercicios = [
    _EjercicioInfo(
      numero: 1,
      titulo: 'normalizarColores',
      descripcion: 'Escala valores de brillo al rango [0, 1]',
      icono: Icons.palette,
      color: const Color(0xFF6C63FF),
      screen: const Screen1NormalizarColores(),
    ),
    _EjercicioInfo(
      numero: 2,
      titulo: 'WidgetCard',
      descripcion: 'Registra interacciones y calcula frecuencia promedio',
      icono: Icons.touch_app,
      color: const Color(0xFF43B89C),
      screen: const Screen2WidgetCard(),
    ),
    _EjercicioInfo(
      numero: 3,
      titulo: 'ComponenteUI',
      descripcion: 'Jerarquía abstracta con BotonPrimario y TarjetaInformativa',
      icono: Icons.widgets,
      color: const Color(0xFFE15F41),
      screen: const Screen3ComponenteUI(),
    ),
    _EjercicioInfo(
      numero: 4,
      titulo: 'PipelineUI',
      descripcion: 'Pipeline de 3 etapas: carga → transformación → render',
      icono: Icons.account_tree,
      color: const Color(0xFF3498DB),
      screen: const Screen4PipelineUI(),
    ),
    _EjercicioInfo(
      numero: 5,
      titulo: 'EstadoUI',
      descripcion: 'Manejo de estados: loading, success y error',
      icono: Icons.sync_alt,
      color: const Color(0xFFF39C12),
      screen: const Screen5EstadoUI(),
    ),
    _EjercicioInfo(
      numero: 6,
      titulo: 'tipoLayout',
      descripcion: 'Layout responsivo: mobile, tablet o desktop',
      icono: Icons.devices,
      color: const Color(0xFF8E44AD),
      screen: const Screen6TipoLayout(),
    ),
    _EjercicioInfo(
      numero: 7,
      titulo: 'EvaluadorUX',
      descripcion: 'Métricas de usabilidad y accesibilidad',
      icono: Icons.analytics,
      color: const Color(0xFF27AE60),
      screen: const Screen7EvaluadorUX(),
    ),
    _EjercicioInfo(
      numero: 8,
      titulo: 'AnimacionUI',
      descripcion: 'Animaciones fade, slide y scale para widgets',
      icono: Icons.animation,
      color: const Color(0xFFE74C3C),
      screen: const Screen8AnimacionUI(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4FF),
      appBar: AppBar(
        title: const Text('Ejercicios Flutter 🚀'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: ejercicios.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.95,
          ),
          itemBuilder: (context, index) {
            final ej = ejercicios[index];
            return _EjercicioCard(info: ej);
          },
        ),
      ),
    );
  }
}

class _EjercicioCard extends StatelessWidget {
  final _EjercicioInfo info;
  const _EjercicioCard({required this.info});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => info.screen),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: info.color.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: info.color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(info.icono, color: info.color, size: 32),
            ),
            const SizedBox(height: 12),
            Text(
              'Ejercicio ${info.numero}',
              style: TextStyle(
                fontSize: 11,
                color: info.color,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                info.titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                info.descripcion,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: info.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Ver ejercicio →',
                style: TextStyle(
                  fontSize: 11,
                  color: info.color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EjercicioInfo {
  final int numero;
  final String titulo;
  final String descripcion;
  final IconData icono;
  final Color color;
  final Widget screen;

  const _EjercicioInfo({
    required this.numero,
    required this.titulo,
    required this.descripcion,
    required this.icono,
    required this.color,
    required this.screen,
  });
}
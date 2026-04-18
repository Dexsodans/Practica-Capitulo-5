// ============================================================
// EJERCICIO 5: Clase EstadoUI
// Maneja estados: loading, success, error.
// Notifica cambios a listeners suscritos.
// ============================================================

enum TipoEstado { loading, success, error }

/// Observador que recibe notificaciones de cambio de estado
typedef ListenerEstado = void Function(TipoEstado estado, String? mensaje);

class EstadoUI {
  TipoEstado _estadoActual = TipoEstado.loading;
  String? _mensaje;
  final List<ListenerEstado> _listeners = [];

  TipoEstado get estadoActual => _estadoActual;
  String? get mensaje => _mensaje;

  /// Suscribe un listener para recibir notificaciones de cambio.
  void suscribir(ListenerEstado listener) {
    _listeners.add(listener);
  }

  /// Desuscribe un listener.
  void desuscribir(ListenerEstado listener) {
    _listeners.remove(listener);
  }

  /// Cambia el estado y notifica a todos los listeners.
  void cambiarEstado(TipoEstado nuevoEstado, {String? mensaje}) {
    _estadoActual = nuevoEstado;
    _mensaje = mensaje;
    _notificar();
  }

  void setLoading({String? mensaje}) =>
      cambiarEstado(TipoEstado.loading, mensaje: mensaje ?? 'Cargando...');

  void setSuccess({String? mensaje}) =>
      cambiarEstado(TipoEstado.success, mensaje: mensaje ?? '¡Éxito!');

  void setError({String? mensaje}) =>
      cambiarEstado(TipoEstado.error, mensaje: mensaje ?? 'Ocurrió un error.');

  void _notificar() {
    for (final listener in _listeners) {
      listener(_estadoActual, _mensaje);
    }
  }
}
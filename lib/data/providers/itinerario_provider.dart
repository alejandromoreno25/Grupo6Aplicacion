import 'package:flutter/foundation.dart';

import '../models/actividad.dart';
import '../models/itinerario.dart';
import '../repositories/itinerario_repository.dart';

/// Estado de la pantalla de itinerario.
class ItinerarioProvider extends ChangeNotifier {
  ItinerarioProvider(this._repositorio);

  final ItinerarioRepository _repositorio;

  Itinerario? itinerario;
  bool cargando = false;
  String? error;
  int diaSeleccionado = 0;

  /// Día que se está mostrando, o `null` si no hay itinerario.
  DiaItinerario? get dia {
    final it = itinerario;
    if (it == null || it.dias.isEmpty) return null;
    return it.dias[diaSeleccionado];
  }

  /// Carga el itinerario de forma asíncrona para no congelar la interfaz.
  Future<void> cargar(String destino) async {
    cargando = true;
    error = null;
    notifyListeners();
    try {
      itinerario = await _repositorio.obtenerItinerario(destino);
      diaSeleccionado = 0;
    } catch (_) {
      error = 'No se ha podido cargar el itinerario.';
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  void seleccionarDia(int indice) {
    final it = itinerario;
    if (it == null || indice < 0 || indice >= it.dias.length) return;
    diaSeleccionado = indice;
    notifyListeners();
  }

  /// Indica si [sugerencia] ya está en el día seleccionado.
  bool estaAnadida(Sugerencia sugerencia) =>
      dia?.actividades.any((a) => a.titulo == sugerencia.titulo) ?? false;

  /// Añade [sugerencia] al día seleccionado y ordena las actividades por hora.
  ///
  /// Devuelve `false` si no hay día o si ya estaba añadida.
  bool anadirSugerencia(Sugerencia sugerencia) {
    final d = dia;
    if (d == null || estaAnadida(sugerencia)) return false;

    d.actividades.add(Actividad(
      hora: _siguienteHora(d),
      tipo: TipoActividad.cultura,
      titulo: sugerencia.titulo,
      descripcion: sugerencia.descripcion,
      precio: sugerencia.precio,
    ));
    d.actividades.sort((a, b) => a.hora.compareTo(b.hora));
    notifyListeners();
    return true;
  }

  /// Hora para una actividad nueva: las 10:00 si el día está vacío, o dos
  /// horas después de la última (como mucho a las 22:00).
  static String _siguienteHora(DiaItinerario dia) {
    if (dia.actividades.isEmpty) return '10:00';
    final ultima = dia.actividades
        .map((a) => a.hora)
        .reduce((a, b) => a.compareTo(b) >= 0 ? a : b);
    final hora = int.parse(ultima.split(':').first) + 2;
    final nueva = hora > 22 ? 22 : hora;
    return '${nueva.toString().padLeft(2, '0')}:00';
  }
}

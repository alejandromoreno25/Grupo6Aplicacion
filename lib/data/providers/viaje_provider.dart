import 'package:flutter/material.dart';

import '../models/borrador_viaje.dart';
import '../models/viaje.dart';
import '../repositories/viaje_repository.dart';
import '../validators/viaje_validator.dart';

/// Une la pantalla del paso 1 con la capa de datos (data binding).
///
/// Las pantallas leen el estado con `context.watch<ViajeProvider>()` y se
/// redibujan solas cada vez que se llama a `notifyListeners()`.
class ViajeProvider extends ChangeNotifier {
  ViajeProvider(this._repositorio);

  final ViajeRepository _repositorio;

  /// Destinos de las sugerencias rápidas. Se usan estos si falla la carga.
  List<String> destinosSugeridos = const [
    'Lisboa', 'París', 'Roma', 'Barcelona', 'Ámsterdam', 'Londres',
  ];

  final BorradorViaje borrador = BorradorViaje();
  List<String> errores = [];
  List<Viaje> viajes = [];
  Viaje? viajeActual;

  /// `true` mientras se está guardando. La pantalla muestra un indicador
  /// de carga y desactiva los botones, pero no se congela.
  bool guardando = false;

  /// Carga las sugerencias de destino sin bloquear la interfaz.
  Future<void> cargarDestinos() async {
    try {
      destinosSugeridos = await _repositorio.obtenerDestinosSugeridos();
      notifyListeners();
    } catch (_) {
      // Si no se pueden cargar, se quedan las sugerencias por defecto.
    }
  }

  void cambiarDestino(String destino) {
    borrador.destino = destino;
    notifyListeners();
  }

  void cambiarFechaLlegada(DateTime fecha) {
    borrador.fechaLlegada = fecha;
    notifyListeners();
  }

  void cambiarHoraLlegada(TimeOfDay hora) {
    borrador.horaLlegada = hora;
    notifyListeners();
  }

  void cambiarFechaSalida(DateTime fecha) {
    borrador.fechaSalida = fecha;
    notifyListeners();
  }

  void cambiarHoraSalida(TimeOfDay hora) {
    borrador.horaSalida = hora;
    notifyListeners();
  }

  void cambiarViajeros(int viajeros) {
    borrador.viajeros = viajeros;
    notifyListeners();
  }

  /// Vacía el formulario y los errores.
  void cancelar() {
    borrador.limpiar();
    errores = [];
    notifyListeners();
  }

  /// Valida el paso 1 y, si es correcto, guarda el viaje.
  ///
  /// Devuelve `true` si se ha guardado y se puede pasar al paso 2.
  Future<bool> confirmarPaso1() async {
    errores = ViajeValidator.validar(borrador);
    if (errores.isNotEmpty) {
      notifyListeners();
      return false;
    }

    guardando = true;
    notifyListeners();
    try {
      final viaje = borrador.aViaje(id: DateTime.now().microsecondsSinceEpoch.toString());
      viajeActual = await _repositorio.guardar(viaje);
      viajes = await _repositorio.obtenerViajes();
      return true;
    } catch (_) {
      errores = ['No se ha podido guardar el viaje. Inténtalo de nuevo.'];
      return false;
    } finally {
      guardando = false;
      notifyListeners();
    }
  }
}

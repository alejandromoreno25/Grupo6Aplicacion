import 'package:flutter/material.dart' show TimeOfDay;

import 'viaje.dart';

/// Datos que el usuario va rellenando en el paso 1, antes de guardar el viaje.
class BorradorViaje {
  String destino = '';
  DateTime? fechaLlegada;
  TimeOfDay? horaLlegada;
  DateTime? fechaSalida;
  TimeOfDay? horaSalida;
  int viajeros = 1;

  /// Fecha y hora de llegada juntas, o `null` si falta alguna.
  DateTime? get llegada => _combinar(fechaLlegada, horaLlegada);

  /// Fecha y hora de salida juntas, o `null` si falta alguna.
  DateTime? get salida => _combinar(fechaSalida, horaSalida);

  static DateTime? _combinar(DateTime? fecha, TimeOfDay? hora) {
    if (fecha == null || hora == null) return null;
    return DateTime(fecha.year, fecha.month, fecha.day, hora.hour, hora.minute);
  }

  /// Vacía todos los campos.
  void limpiar() {
    destino = '';
    fechaLlegada = null;
    horaLlegada = null;
    fechaSalida = null;
    horaSalida = null;
    viajeros = 1;
  }

  /// Convierte el borrador en un [Viaje]. Solo se debe llamar tras validarlo.
  Viaje aViaje({required String id}) => Viaje(
        id: id,
        destino: destino.trim(),
        llegada: llegada!,
        salida: salida!,
        viajeros: viajeros,
      );
}

import '../models/borrador_viaje.dart';

/// Reglas que tiene que cumplir el paso 1 antes de guardar el viaje.
class ViajeValidator {
  const ViajeValidator._();

  /// Devuelve la lista de errores del [borrador]. Si está vacía, es válido.
  ///
  /// [ahora] solo se usa en las pruebas, para fijar el día de hoy.
  static List<String> validar(BorradorViaje borrador, {DateTime? ahora}) {
    final errores = <String>[];

    if (borrador.destino.trim().isEmpty) {
      errores.add('Escribe o elige un destino.');
    }
    if (borrador.fechaLlegada == null) errores.add('Elige la fecha de llegada.');
    if (borrador.horaLlegada == null) errores.add('Elige la hora de llegada.');
    if (borrador.fechaSalida == null) errores.add('Elige la fecha de salida.');
    if (borrador.horaSalida == null) errores.add('Elige la hora de salida.');

    final hoy = ahora ?? DateTime.now();
    final fechaLlegada = borrador.fechaLlegada;
    if (fechaLlegada != null && fechaLlegada.isBefore(DateTime(hoy.year, hoy.month, hoy.day))) {
      errores.add('La llegada no puede ser anterior a hoy.');
    }

    final llegada = borrador.llegada;
    final salida = borrador.salida;
    if (llegada != null && salida != null && !salida.isAfter(llegada)) {
      errores.add('La salida tiene que ser posterior a la llegada.');
    }

    if (borrador.viajeros < 1) {
      errores.add('Indica cuántas personas viajáis.');
    }
    return errores;
  }
}

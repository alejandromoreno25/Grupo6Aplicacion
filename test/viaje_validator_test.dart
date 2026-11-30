import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lazytrip/data/models/borrador_viaje.dart';
import 'package:lazytrip/data/validators/viaje_validator.dart';

final _ahora = DateTime(2030, 1, 1);

BorradorViaje _valido() => BorradorViaje()
  ..destino = 'Lisboa'
  ..fechaLlegada = DateTime(2030, 6, 12)
  ..horaLlegada = const TimeOfDay(hour: 11, minute: 30)
  ..fechaSalida = DateTime(2030, 6, 16)
  ..horaSalida = const TimeOfDay(hour: 18, minute: 0)
  ..viajeros = 2;

void main() {
  group('ViajeValidator', () {
    test('un viaje completo y coherente no tiene errores', () {
      expect(ViajeValidator.validar(_valido(), ahora: _ahora), isEmpty);
    });

    test('detecta el destino vacío', () {
      final b = _valido()..destino = '   ';
      expect(ViajeValidator.validar(b, ahora: _ahora), contains('Escribe o elige un destino.'));
    });

    test('pide las fechas y las horas si faltan', () {
      final b = BorradorViaje()..destino = 'Roma';
      expect(
        ViajeValidator.validar(b, ahora: _ahora),
        containsAll([
          'Elige la fecha de llegada.',
          'Elige la hora de llegada.',
          'Elige la fecha de salida.',
          'Elige la hora de salida.',
        ]),
      );
    });

    test('la salida tiene que ser posterior a la llegada', () {
      final b = _valido()
        ..fechaSalida = DateTime(2030, 6, 12)
        ..horaSalida = const TimeOfDay(hour: 10, minute: 0);
      expect(ViajeValidator.validar(b, ahora: _ahora),
          contains('La salida tiene que ser posterior a la llegada.'));
    });

    test('llegada y salida a la misma hora también es un error', () {
      final b = _valido()
        ..fechaSalida = DateTime(2030, 6, 12)
        ..horaSalida = const TimeOfDay(hour: 11, minute: 30);
      expect(ViajeValidator.validar(b, ahora: _ahora),
          contains('La salida tiene que ser posterior a la llegada.'));
    });

    test('la llegada no puede ser anterior a hoy', () {
      expect(ViajeValidator.validar(_valido(), ahora: DateTime(2030, 7, 1)),
          contains('La llegada no puede ser anterior a hoy.'));
    });

    test('tiene que viajar al menos una persona', () {
      final b = _valido()..viajeros = 0;
      expect(ViajeValidator.validar(b, ahora: _ahora),
          contains('Indica cuántas personas viajáis.'));
    });
  });
}

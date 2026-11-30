import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lazytrip/data/providers/viaje_provider.dart';

import 'fakes.dart';

void _rellenarCorrecto(ViajeProvider p) {
  p.cambiarDestino('Lisboa');
  p.cambiarFechaLlegada(DateTime(2099, 6, 12));
  p.cambiarHoraLlegada(const TimeOfDay(hour: 11, minute: 30));
  p.cambiarFechaSalida(DateTime(2099, 6, 16));
  p.cambiarHoraSalida(const TimeOfDay(hour: 18, minute: 0));
  p.cambiarViajeros(2);
}

void main() {
  late ViajeRepositoryFalso repo;
  late ViajeProvider provider;

  setUp(() {
    repo = ViajeRepositoryFalso();
    provider = ViajeProvider(repo);
  });

  test('cargarDestinos trae las sugerencias del repositorio', () async {
    await provider.cargarDestinos();
    expect(provider.destinosSugeridos, ['Lisboa', 'Roma']);
  });

  test('cada cambio avisa a la interfaz', () {
    var avisos = 0;
    provider.addListener(() => avisos++);
    provider.cambiarDestino('Roma');
    provider.cambiarViajeros(3);
    expect(avisos, 2);
  });

  test('con datos incompletos no guarda y muestra errores', () async {
    provider.cambiarDestino('Lisboa');
    final ok = await provider.confirmarPaso1();
    expect(ok, isFalse);
    expect(provider.errores, isNotEmpty);
    expect(repo.guardados, isEmpty);
  });

  test('con datos correctos guarda el viaje', () async {
    _rellenarCorrecto(provider);
    final ok = await provider.confirmarPaso1();
    expect(ok, isTrue);
    expect(provider.errores, isEmpty);
    expect(repo.guardados, hasLength(1));
    expect(provider.viajeActual?.destino, 'Lisboa');
    expect(provider.viajeActual?.dias, 5);
    expect(provider.viajes, hasLength(1));
    expect(provider.guardando, isFalse);
  });

  test('si el repositorio falla muestra un error y deja de guardar', () async {
    repo.fallar = true;
    _rellenarCorrecto(provider);
    final ok = await provider.confirmarPaso1();
    expect(ok, isFalse);
    expect(provider.errores.single, contains('No se ha podido guardar'));
    expect(provider.guardando, isFalse);
  });

  test('cancelar vacía el formulario', () {
    _rellenarCorrecto(provider);
    provider.cancelar();
    expect(provider.borrador.destino, isEmpty);
    expect(provider.borrador.fechaLlegada, isNull);
    expect(provider.borrador.viajeros, 1);
  });
}

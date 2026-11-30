import 'package:flutter_test/flutter_test.dart';
import 'package:lazytrip/data/providers/itinerario_provider.dart';

import 'fakes.dart';

void main() {
  late ItinerarioRepositoryFalso repo;
  late ItinerarioProvider provider;

  setUp(() {
    repo = ItinerarioRepositoryFalso();
    provider = ItinerarioProvider(repo);
  });

  test('cargar deja el itinerario listo con el día 1 seleccionado', () async {
    await provider.cargar('Lisboa');
    expect(provider.cargando, isFalse);
    expect(provider.error, isNull);
    expect(provider.dia?.numero, 1);
  });

  test('si falla la carga muestra un error', () async {
    repo.fallar = true;
    await provider.cargar('Lisboa');
    expect(provider.error, isNotNull);
    expect(provider.cargando, isFalse);
  });

  test('el total del día suma los precios', () async {
    await provider.cargar('Lisboa');
    expect(provider.dia!.totalEstimado, 12);
  });

  test('añadir una sugerencia la mete en el día y ordena por hora', () async {
    await provider.cargar('Lisboa');
    final castillo = provider.itinerario!.sugerencias.first;

    expect(provider.anadirSugerencia(castillo), isTrue);

    final horas = provider.dia!.actividades.map((a) => a.hora).toList();
    expect(horas, ['11:30', '16:00', '18:00']);
    expect(provider.estaAnadida(castillo), isTrue);
  });

  test('no se puede añadir dos veces lo mismo', () async {
    await provider.cargar('Lisboa');
    final museo = provider.itinerario!.sugerencias[1];
    expect(provider.estaAnadida(museo), isTrue);
    expect(provider.anadirSugerencia(museo), isFalse);
    expect(provider.dia!.actividades, hasLength(2));
  });

  test('en un día vacío la primera actividad es a las 10:00', () async {
    await provider.cargar('Lisboa');
    provider.seleccionarDia(1);
    provider.anadirSugerencia(provider.itinerario!.sugerencias.first);
    expect(provider.dia!.actividades.single.hora, '10:00');
  });
}

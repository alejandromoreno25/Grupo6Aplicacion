import 'package:lazytrip/data/models/actividad.dart';
import 'package:lazytrip/data/models/itinerario.dart';
import 'package:lazytrip/data/models/viaje.dart';
import 'package:lazytrip/data/repositories/itinerario_repository.dart';
import 'package:lazytrip/data/repositories/viaje_repository.dart';

/// Repositorio falso de viajes para las pruebas: no lee archivos ni espera.
class ViajeRepositoryFalso implements ViajeRepository {
  final guardados = <Viaje>[];
  bool fallar = false;

  @override
  Future<List<String>> obtenerDestinosSugeridos() async => ['Lisboa', 'Roma'];

  @override
  Future<Viaje> guardar(Viaje viaje) async {
    if (fallar) throw Exception('Sin conexión');
    guardados.add(viaje);
    return viaje;
  }

  @override
  Future<List<Viaje>> obtenerViajes() async => List<Viaje>.of(guardados);
}

/// Repositorio falso de itinerarios con un viaje de dos días.
class ItinerarioRepositoryFalso implements ItinerarioRepository {
  bool fallar = false;

  @override
  Future<Itinerario> obtenerItinerario(String destino) async {
    if (fallar) throw Exception('Sin conexión');
    return Itinerario(
      destino: destino,
      resumen: 'Viaje de prueba',
      dias: [
        DiaItinerario(numero: 1, etiqueta: 'Vie, 12 Jun', titulo: 'Día 1', actividades: [
          const Actividad(
              hora: '16:00', tipo: TipoActividad.cultura, titulo: 'Museo',
              descripcion: '', precio: 12),
          const Actividad(
              hora: '11:30', tipo: TipoActividad.alojamiento, titulo: 'Check-in',
              descripcion: '', precio: 0),
        ]),
        DiaItinerario(numero: 2, etiqueta: 'Sáb, 13 Jun', titulo: 'Día 2'),
      ],
      restaurantes: const [],
      sugerencias: const [
        Sugerencia(titulo: 'Castillo', descripcion: 'Vistas', valoracion: 4.9, precio: 15),
        Sugerencia(titulo: 'Museo', descripcion: 'Ya está en el día 1', valoracion: 4.5, precio: 12),
      ],
    );
  }
}

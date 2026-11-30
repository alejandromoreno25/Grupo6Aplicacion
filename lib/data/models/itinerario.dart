import 'actividad.dart';

/// Un día del itinerario.
class DiaItinerario {
  DiaItinerario({
    required this.numero,
    required this.etiqueta,
    required this.titulo,
    this.ruta,
    List<Actividad>? actividades,
  }) : actividades = actividades ?? [];

  final int numero;

  /// Por ejemplo `Vie, 12 Jun`.
  final String etiqueta;
  final String titulo;

  /// Distancia y tiempo de la ruta, por ejemplo `5,8 km · 42 min andando`.
  final String? ruta;
  final List<Actividad> actividades;

  /// Suma de los precios de las actividades del día.
  double get totalEstimado => actividades.fold<double>(0, (suma, a) => suma + a.precio);

  factory DiaItinerario.fromJson(Map<String, dynamic> json) => DiaItinerario(
        numero: json['numero'] as int,
        etiqueta: json['etiqueta'] as String,
        titulo: json['titulo'] as String,
        ruta: json['ruta'] as String?,
        actividades: (json['actividades'] as List? ?? [])
            .map((e) => Actividad.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

/// Restaurante cercano a la ruta.
class Restaurante {
  const Restaurante({
    required this.nombre,
    required this.valoracion,
    required this.minutos,
    required this.precio,
  });

  final String nombre;
  final double valoracion;
  final int minutos;
  final String precio;

  factory Restaurante.fromJson(Map<String, dynamic> json) => Restaurante(
        nombre: json['nombre'] as String,
        valoracion: (json['valoracion'] as num).toDouble(),
        minutos: json['minutos'] as int,
        precio: json['precio'] as String,
      );
}

/// Lugar recomendado que se puede añadir al día.
class Sugerencia {
  const Sugerencia({
    required this.titulo,
    required this.descripcion,
    required this.valoracion,
    required this.precio,
  });

  final String titulo;
  final String descripcion;
  final double valoracion;
  final double precio;

  factory Sugerencia.fromJson(Map<String, dynamic> json) => Sugerencia(
        titulo: json['titulo'] as String,
        descripcion: json['descripcion'] as String,
        valoracion: (json['valoracion'] as num).toDouble(),
        precio: (json['precio'] as num? ?? 0).toDouble(),
      );
}

/// Itinerario completo de un viaje.
class Itinerario {
  const Itinerario({
    required this.destino,
    required this.resumen,
    required this.dias,
    required this.restaurantes,
    required this.sugerencias,
  });

  final String destino;
  final String resumen;
  final List<DiaItinerario> dias;
  final List<Restaurante> restaurantes;
  final List<Sugerencia> sugerencias;

  factory Itinerario.fromJson(Map<String, dynamic> json) => Itinerario(
        destino: json['destino'] as String,
        resumen: json['resumen'] as String,
        dias: (json['dias'] as List)
            .map((e) => DiaItinerario.fromJson(e as Map<String, dynamic>))
            .toList(),
        restaurantes: (json['restaurantes'] as List? ?? [])
            .map((e) => Restaurante.fromJson(e as Map<String, dynamic>))
            .toList(),
        sugerencias: (json['sugerencias'] as List? ?? [])
            .map((e) => Sugerencia.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

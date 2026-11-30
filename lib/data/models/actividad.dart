/// Tipo de parada del itinerario. Decide el icono que se muestra.
enum TipoActividad { alojamiento, comida, cultura }

/// Una parada del itinerario de un día.
class Actividad {
  const Actividad({
    required this.hora,
    required this.tipo,
    required this.titulo,
    required this.descripcion,
    required this.precio,
  });

  /// Hora con el formato `HH:mm`.
  final String hora;
  final TipoActividad tipo;
  final String titulo;
  final String descripcion;

  /// Coste estimado por persona, en euros. 0 significa gratis.
  final double precio;

  factory Actividad.fromJson(Map<String, dynamic> json) => Actividad(
        hora: json['hora'] as String,
        tipo: TipoActividad.values.byName(json['tipo'] as String),
        titulo: json['titulo'] as String,
        descripcion: json['descripcion'] as String? ?? '',
        precio: (json['precio'] as num? ?? 0).toDouble(),
      );
}

/// Viaje guardado por el usuario.
class Viaje {
  const Viaje({
    required this.id,
    required this.destino,
    required this.llegada,
    required this.salida,
    required this.viajeros,
    this.presupuestoPorPersona,
    this.estilo,
  });

  final String id;
  final String destino;

  /// Fecha y hora de llegada.
  final DateTime llegada;

  /// Fecha y hora de salida.
  final DateTime salida;

  final int viajeros;

  /// Se rellena en el paso 2 (presupuesto).
  final double? presupuestoPorPersona;

  /// Cultura, fiesta, relax o gastronomía. Se rellena en el paso 2.
  final String? estilo;

  /// Número de días del viaje, contando el de llegada y el de salida.
  int get dias {
    final inicio = DateTime(llegada.year, llegada.month, llegada.day);
    final fin = DateTime(salida.year, salida.month, salida.day);
    return fin.difference(inicio).inDays + 1;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'destino': destino,
        'llegada': llegada.toIso8601String(),
        'salida': salida.toIso8601String(),
        'viajeros': viajeros,
        'presupuestoPorPersona': presupuestoPorPersona,
        'estilo': estilo,
      };

  factory Viaje.fromJson(Map<String, dynamic> json) => Viaje(
        id: json['id'] as String,
        destino: json['destino'] as String,
        llegada: DateTime.parse(json['llegada'] as String),
        salida: DateTime.parse(json['salida'] as String),
        viajeros: json['viajeros'] as int,
        presupuestoPorPersona: (json['presupuestoPorPersona'] as num?)?.toDouble(),
        estilo: json['estilo'] as String?,
      );
}

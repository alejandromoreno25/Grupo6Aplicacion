import 'package:flutter/material.dart';

import '../data/models/actividad.dart';
import '../theme/app_colors.dart';

/// Etiqueta pequeña en mayúsculas, como "¿DÓNDE QUIERES IR?".
class Etiqueta extends StatelessWidget {
  const Etiqueta(this.texto, {super.key, this.color = AppColors.textoSecundario});

  final String texto;
  final Color color;

  @override
  Widget build(BuildContext context) => Text(
        texto,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
          color: color,
        ),
      );
}

/// Logo "LazyTrip" en dos colores.
class LogoLazyTrip extends StatelessWidget {
  const LogoLazyTrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'LazyTrip',
      excludeSemantics: true,
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.flight, color: AppColors.azul),
          SizedBox(width: 6),
          Text('Lazy',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.azul)),
          Text('Trip',
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.turquesaOscuro)),
        ],
      ),
    );
  }
}

/// Contenedor blanco con borde y esquinas redondeadas.
class Tarjeta extends StatelessWidget {
  const Tarjeta({super.key, required this.child, this.padding = const EdgeInsets.all(16)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borde),
        ),
        child: child,
      );
}

/// Caja de errores. Usa icono y texto, no solo color, y avisa al lector de
/// pantalla en cuanto aparece.
class MensajeError extends StatelessWidget {
  const MensajeError(this.mensajes, {super.key});

  final List<String> mensajes;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.errorFondo,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.error_outline, color: AppColors.errorTexto, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final m in mensajes)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: Text(m,
                          style: const TextStyle(color: AppColors.errorTexto, fontSize: 14)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// `18 €`, `12,50 €` o `Gratis`.
String formatearPrecio(double precio) {
  if (precio == 0) return 'Gratis';
  final texto = precio == precio.roundToDouble()
      ? precio.toStringAsFixed(0)
      : precio.toStringAsFixed(2).replaceAll('.', ',');
  return '$texto €';
}

/// `12/06/2026 11:30`.
String formatearFechaHora(DateTime f) {
  String dos(int n) => n.toString().padLeft(2, '0');
  return '${dos(f.day)}/${dos(f.month)}/${f.year} ${dos(f.hour)}:${dos(f.minute)}';
}

/// `4,7`.
String formatearValoracion(double v) => v.toStringAsFixed(1).replaceAll('.', ',');

IconData iconoActividad(TipoActividad tipo) => switch (tipo) {
      TipoActividad.alojamiento => Icons.hotel_outlined,
      TipoActividad.comida => Icons.restaurant_outlined,
      TipoActividad.cultura => Icons.map_outlined,
    };

/// Muestra un aviso de que algo llega en el siguiente sprint.
void avisarPendiente(BuildContext context, String que) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$que llegará en el siguiente sprint.')));
}

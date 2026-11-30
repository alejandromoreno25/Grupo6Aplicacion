import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/providers/viaje_provider.dart';
import '../rutas.dart';
import '../theme/app_colors.dart';
import '../widgets/cabecera_lazytrip.dart';
import '../widgets/comunes.dart';

/// Paso 2 de 3. De momento solo enseña el viaje guardado en el paso 1,
/// para comprobar que los datos llegan bien de una pantalla a otra.
class PresupuestoScreen extends StatelessWidget {
  const PresupuestoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viaje = context.watch<ViajeProvider>().viajeActual;

    return Scaffold(
      appBar: const CabeceraLazyTrip(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Tarjeta(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Etiqueta('PASO 2 DE 3', color: AppColors.turquesaOscuro),
                  const SizedBox(height: 6),
                  const Text('Presupuesto y estilo',
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textoOscuro)),
                  const SizedBox(height: 8),
                  const Text('Esta pantalla se desarrollará en el siguiente sprint.',
                      style: TextStyle(color: AppColors.textoSecundario)),
                  if (viaje != null) ...[
                    const SizedBox(height: 20),
                    const Etiqueta('VIAJE GUARDADO'),
                    const SizedBox(height: 8),
                    _Fila(Icons.place_outlined, viaje.destino),
                    _Fila(Icons.flight_land, 'Llegada: ${formatearFechaHora(viaje.llegada)}'),
                    _Fila(Icons.flight_takeoff, 'Salida: ${formatearFechaHora(viaje.salida)}'),
                    _Fila(Icons.group_outlined,
                        '${viaje.viajeros} ${viaje.viajeros == 1 ? 'persona' : 'personas'}'),
                    _Fila(Icons.calendar_month_outlined, '${viaje.dias} días'),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () => Navigator.pushNamed(context, Rutas.itinerario),
                    child: const Text('Ver itinerario de ejemplo  →'),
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

class _Fila extends StatelessWidget {
  const _Fila(this.icono, this.texto);

  final IconData icono;
  final String texto;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icono, size: 20, color: AppColors.azul),
            const SizedBox(width: 10),
            Expanded(
              child: Text(texto,
                  style: const TextStyle(fontSize: 15, color: AppColors.textoOscuro)),
            ),
          ],
        ),
      );
}

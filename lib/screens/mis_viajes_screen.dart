import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/providers/viaje_provider.dart';
import '../rutas.dart';
import '../theme/app_colors.dart';
import '../widgets/cabecera_lazytrip.dart';
import '../widgets/comunes.dart';

/// Pantalla 6 del Sprint 2: lista de viajes guardados.
class MisViajesScreen extends StatelessWidget {
  const MisViajesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viajes = context.watch<ViajeProvider>().viajes;

    return Scaffold(
      appBar: const CabeceraLazyTrip(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Mis viajes',
                style: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textoOscuro)),
            const SizedBox(height: 16),
            if (viajes.isEmpty)
              const Tarjeta(
                child: Text('Aún no has guardado ningún viaje.',
                    style: TextStyle(color: AppColors.textoSecundario)),
              ),
            for (final v in viajes)
              _TarjetaViaje(
                titulo: v.destino,
                subtitulo: '${formatearFechaHora(v.llegada)} · ${v.dias} días',
              ),
            const _TarjetaViaje(
              titulo: 'Lisboa (ejemplo)',
              subtitulo: '12/06/2026 · 5 días · Cultura y turismo',
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => Navigator.pushNamed(context, Rutas.fecha),
              icon: const Icon(Icons.add),
              label: const Text('Nuevo viaje'),
            ),
          ],
        ),
      ),
    );
  }
}

class _TarjetaViaje extends StatelessWidget {
  const _TarjetaViaje({required this.titulo, required this.subtitulo});

  final String titulo;
  final String subtitulo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.borde),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          leading: const CircleAvatar(
            backgroundColor: AppColors.turquesaClaro,
            child: Icon(Icons.flight_takeoff, color: AppColors.turquesaOscuro),
          ),
          title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(subtitulo),
          trailing: const Icon(Icons.chevron_right, color: AppColors.azul),
          onTap: () => Navigator.pushNamed(context, Rutas.itinerario),
        ),
      ),
    );
  }
}

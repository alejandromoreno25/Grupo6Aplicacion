import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/providers/sesion_provider.dart';
import '../rutas.dart';
import '../theme/app_colors.dart';
import '../widgets/cabecera_lazytrip.dart';
import '../widgets/dialogo_inicio_sesion.dart';

/// Pantalla 1 del Sprint 2: Inicio / Bienvenida.
class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  Future<void> _abrirMisViajes(BuildContext context) async {
    if (!context.read<SesionProvider>().iniciada) {
      final ok = await mostrarDialogoInicioSesion(context);
      if (ok != true || !context.mounted) return;
    }
    Navigator.pushNamed(context, Rutas.misViajes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CabeceraLazyTrip(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 8),
            const Text('¿Qué quieres hacer hoy?',
                style: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textoOscuro)),
            const SizedBox(height: 6),
            const Text('Organiza tu viaje ajustado a tu presupuesto en pocos pasos.',
                style: TextStyle(fontSize: 15, color: AppColors.textoSecundario)),
            const SizedBox(height: 24),
            _OpcionInicio(
              icono: Icons.add_location_alt_outlined,
              titulo: 'Nuevo viaje',
              descripcion: 'Elige destino, fechas y presupuesto.',
              onTap: () => Navigator.pushNamed(context, Rutas.fecha),
            ),
            const SizedBox(height: 12),
            _OpcionInicio(
              icono: Icons.luggage_outlined,
              titulo: 'Mis viajes',
              descripcion: 'Consulta los viajes que has guardado.',
              onTap: () => _abrirMisViajes(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _OpcionInicio extends StatelessWidget {
  const _OpcionInicio({
    required this.icono,
    required this.titulo,
    required this.descripcion,
    required this.onTap,
  });

  final IconData icono;
  final String titulo;
  final String descripcion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.borde),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.turquesaClaro,
                  child: Icon(icono, color: AppColors.turquesaOscuro, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(titulo,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textoOscuro)),
                      const SizedBox(height: 2),
                      Text(descripcion,
                          style: const TextStyle(color: AppColors.textoSecundario)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.azul),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

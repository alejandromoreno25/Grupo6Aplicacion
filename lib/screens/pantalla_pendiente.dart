import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/cabecera_lazytrip.dart';
import '../widgets/comunes.dart';

/// Pantalla para las vistas que en Swing estaban vacías.
class PantallaPendiente extends StatelessWidget {
  const PantallaPendiente({super.key, required this.titulo});

  final String titulo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CabeceraLazyTrip(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Tarjeta(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textoOscuro)),
              const SizedBox(height: 8),
              const Text('Esta pantalla se desarrollará en el siguiente sprint.',
                  style: TextStyle(color: AppColors.textoSecundario)),
            ],
          ),
        ),
      ),
    );
  }
}

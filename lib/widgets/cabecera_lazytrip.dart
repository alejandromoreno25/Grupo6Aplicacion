import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/providers/sesion_provider.dart';
import '../theme/app_colors.dart';
import 'comunes.dart';
import 'dialogo_inicio_sesion.dart';

/// Barra superior común: logo y botón de inicio de sesión (o saludo).
class CabeceraLazyTrip extends StatelessWidget implements PreferredSizeWidget {
  const CabeceraLazyTrip({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final sesion = context.watch<SesionProvider>();

    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      foregroundColor: AppColors.azul,
      shape: const Border(bottom: BorderSide(color: AppColors.borde)),
      title: const LogoLazyTrip(),
      actions: [
        if (sesion.iniciada)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const Icon(Icons.person_outline, color: AppColors.azul),
                const SizedBox(width: 4),
                Text('Hola, ${sesion.usuario}',
                    style: const TextStyle(
                        color: AppColors.azul, fontWeight: FontWeight.w600)),
              ],
            ),
          )
        else
          TextButton.icon(
            onPressed: () => mostrarDialogoInicioSesion(context),
            icon: const Icon(Icons.person_outline),
            label: const Text('Iniciar sesión'),
          ),
        const SizedBox(width: 8),
      ],
    );
  }
}

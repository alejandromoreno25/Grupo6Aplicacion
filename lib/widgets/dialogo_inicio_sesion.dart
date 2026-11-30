import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/providers/sesion_provider.dart';
import '../theme/app_colors.dart';
import 'comunes.dart';

/// Abre el diálogo de inicio de sesión. Devuelve `true` si se ha iniciado.
Future<bool?> mostrarDialogoInicioSesion(BuildContext context) {
  context.read<SesionProvider>().limpiarError();
  return showDialog<bool>(context: context, builder: (_) => const DialogoInicioSesion());
}

/// Versión en Flutter de `VistaInicioSesion`.
class DialogoInicioSesion extends StatefulWidget {
  const DialogoInicioSesion({super.key});

  @override
  State<DialogoInicioSesion> createState() => _DialogoInicioSesionState();
}

class _DialogoInicioSesionState extends State<DialogoInicioSesion> {
  final _correo = TextEditingController();
  final _contrasena = TextEditingController();
  bool _enviando = false;

  @override
  void dispose() {
    _correo.dispose();
    _contrasena.dispose();
    super.dispose();
  }

  Future<void> _entrar() async {
    setState(() => _enviando = true);
    final ok = await context.read<SesionProvider>().iniciarSesion(_correo.text, _contrasena.text);
    if (!mounted) return;
    setState(() => _enviando = false);
    if (ok) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final error = context.watch<SesionProvider>().error;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.flight, color: AppColors.turquesaOscuro, size: 28),
                const Spacer(),
                IconButton(
                  tooltip: 'Cerrar',
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(false),
                ),
              ],
            ),
            const Text(
              'Tus viajes, siempre contigo',
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textoOscuro),
            ),
            const SizedBox(height: 6),
            const Text(
              'Accede a tus planes, itinerarios y fotografías.',
              style: TextStyle(fontSize: 14, color: AppColors.textoSecundario),
            ),
            const SizedBox(height: 20),
            const Etiqueta('CORREO ELECTRÓNICO'),
            const SizedBox(height: 6),
            TextField(
              controller: _correo,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              decoration: const InputDecoration(hintText: 'maria@ejemplo.com'),
            ),
            const SizedBox(height: 14),
            const Etiqueta('CONTRASEÑA'),
            const SizedBox(height: 6),
            TextField(
              controller: _contrasena,
              obscureText: true,
              autofillHints: const [AutofillHints.password],
              decoration: const InputDecoration(hintText: 'Mínimo 8 caracteres'),
              onSubmitted: (_) => _enviando ? null : _entrar(),
            ),
            if (error != null) ...[
              const SizedBox(height: 12),
              MensajeError([error]),
            ],
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _enviando ? null : _entrar,
              child: _enviando
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Iniciar sesión  →'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:lazytrip_widgets/lazytrip_widgets.dart';
import 'package:provider/provider.dart';

import '../data/providers/viaje_provider.dart';
import '../rutas.dart';
import '../theme/app_colors.dart';
import '../widgets/cabecera_lazytrip.dart';
import '../widgets/comunes.dart';

/// Paso 1 de 3: destino, fechas y viajeros. Versión en Flutter de `VistaFecha`.
///
/// Usa los componentes [SelectorFechaField] y [SelectorHorarioField] del paquete
/// `lazytrip_widgets` y guarda los datos a través de [ViajeProvider].
class FechaScreen extends StatefulWidget {
  const FechaScreen({super.key});

  @override
  State<FechaScreen> createState() => _FechaScreenState();
}

class _FechaScreenState extends State<FechaScreen> {
  late final TextEditingController _destino;

  @override
  void initState() {
    super.initState();
    _destino = TextEditingController(text: context.read<ViajeProvider>().borrador.destino);
  }

  @override
  void dispose() {
    _destino.dispose();
    super.dispose();
  }

  void _elegirSugerencia(String ciudad) {
    _destino.text = ciudad;
    context.read<ViajeProvider>().cambiarDestino(ciudad);
  }

  void _cancelar() {
    context.read<ViajeProvider>().cancelar();
    Navigator.pop(context);
  }

  Future<void> _continuar() async {
    final ok = await context.read<ViajeProvider>().confirmarPaso1();
    if (!mounted || !ok) return;
    Navigator.pushNamed(context, Rutas.presupuesto);
  }

  static String _textoViajeros(int n) {
    if (n == 1) return '1 persona';
    if (n == 6) return '6+ personas';
    return '$n personas';
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ViajeProvider>();
    final b = p.borrador;
    final ahora = DateTime.now();
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);

    return Scaffold(
      appBar: const CabeceraLazyTrip(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Tarjeta(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Etiqueta('PASO 1 DE 3', color: AppColors.turquesaOscuro),
                const SizedBox(height: 6),
                const Text('Elige cualquier destino',
                    style: TextStyle(
                        fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textoOscuro)),
                const SizedBox(height: 20),

                // Destino
                const Etiqueta('¿DÓNDE QUIERES IR?'),
                const SizedBox(height: 8),
                TextField(
                  controller: _destino,
                  textInputAction: TextInputAction.done,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    hintText: 'Ciudad de destino',
                    prefixIcon: Icon(Icons.place_outlined),
                  ),
                  onChanged: p.cambiarDestino,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Puedes escribir cualquier ciudad del mundo o elegir una sugerencia.',
                  style: TextStyle(fontSize: 13, color: AppColors.textoSecundario),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final ciudad in p.destinosSugeridos)
                      ChoiceChip(
                        label: Text(ciudad),
                        selected: b.destino == ciudad,
                        onSelected: (_) => _elegirSugerencia(ciudad),
                      ),
                  ],
                ),
                const SizedBox(height: 20),

                // Llegada
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SelectorFechaField(
                        etiqueta: 'LLEGADA',
                        fechaInicial: b.fechaLlegada,
                        fechaMinima: hoy,
                        habilitado: !p.guardando,
                        onFechaCambiada: p.cambiarFechaLlegada,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SelectorHorarioField(
                        etiqueta: 'HORA DE LLEGADA',
                        horaInicial: b.horaLlegada,
                        habilitado: !p.guardando,
                        onHoraCambiada: p.cambiarHoraLlegada,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Salida
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SelectorFechaField(
                        etiqueta: 'SALIDA',
                        fechaInicial: b.fechaSalida,
                        fechaMinima: b.fechaLlegada ?? hoy,
                        habilitado: !p.guardando,
                        onFechaCambiada: p.cambiarFechaSalida,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SelectorHorarioField(
                        etiqueta: 'HORA DE SALIDA',
                        horaInicial: b.horaSalida,
                        habilitado: !p.guardando,
                        onHoraCambiada: p.cambiarHoraSalida,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Viajeros
                const Etiqueta('VIAJEROS'),
                const SizedBox(height: 8),
                InputDecorator(
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    prefixIcon: Icon(Icons.group_outlined),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      value: b.viajeros,
                      isExpanded: true,
                      items: [
                        for (var n = 1; n <= 6; n++)
                          DropdownMenuItem(value: n, child: Text(_textoViajeros(n))),
                      ],
                      onChanged: (v) {
                        if (v != null) p.cambiarViajeros(v);
                      },
                    ),
                  ),
                ),

                if (p.errores.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  MensajeError(p.errores),
                ],
                const SizedBox(height: 24),

                // Botones
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: p.guardando ? null : _cancelar,
                        child: const Text('Cancelar'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: p.guardando ? null : _continuar,
                        child: p.guardando
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  semanticsLabel: 'Guardando viaje',
                                ),
                              )
                            : const Text('Continuar  →'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

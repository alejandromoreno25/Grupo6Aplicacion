import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/models/actividad.dart';
import '../data/models/itinerario.dart';
import '../data/providers/itinerario_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/cabecera_lazytrip.dart';
import '../widgets/comunes.dart';

/// Pantalla 5 del Sprint 2: itinerario por días. Versión en Flutter de
/// `VistaItinerarios`.
class ItinerarioScreen extends StatefulWidget {
  const ItinerarioScreen({super.key});

  @override
  State<ItinerarioScreen> createState() => _ItinerarioScreenState();
}

class _ItinerarioScreenState extends State<ItinerarioScreen> {
  @override
  void initState() {
    super.initState();
    // Se carga después del primer frame para no bloquear la apertura.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final p = context.read<ItinerarioProvider>();
      if (p.itinerario == null && !p.cargando) p.cargar('Lisboa');
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ItinerarioProvider>();

    final Widget cuerpo;
    if (p.error != null) {
      cuerpo = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MensajeError([p.error!]),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => p.cargar('Lisboa'),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    } else if (p.cargando || p.itinerario == null || p.dia == null) {
      cuerpo = const Center(
        child: CircularProgressIndicator(semanticsLabel: 'Cargando itinerario'),
      );
    } else {
      cuerpo = _Contenido(p: p);
    }

    return Scaffold(
      appBar: const CabeceraLazyTrip(),
      body: SafeArea(child: cuerpo),
    );
  }
}

class _Contenido extends StatelessWidget {
  const _Contenido({required this.p});

  final ItinerarioProvider p;

  static const _titulo = TextStyle(
      fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textoOscuro);
  static const _secundario = TextStyle(fontSize: 13, color: AppColors.textoSecundario);

  @override
  Widget build(BuildContext context) {
    final it = p.itinerario!;
    final dia = p.dia!;
    final total = dia.totalEstimado;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Cabecera del viaje
        Tarjeta(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Etiqueta('MI VIAJE', color: AppColors.turquesaOscuro),
              const SizedBox(height: 4),
              Text(it.destino,
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textoOscuro)),
              const SizedBox(height: 4),
              Text(it.resumen, style: _secundario),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Resumen'),
                    selected: false,
                    onSelected: (_) => avisarPendiente(context, 'El resumen'),
                  ),
                  ChoiceChip(
                    label: const Text('Itinerario'),
                    selected: true,
                    onSelected: (_) {},
                  ),
                  ChoiceChip(
                    label: const Text('Fotos'),
                    selected: false,
                    onSelected: (_) => avisarPendiente(context, 'La galería de fotos'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => avisarPendiente(context, 'La descarga en PDF'),
                icon: const Icon(Icons.download),
                label: const Text('Descargar PDF'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Selector de días
        SizedBox(
          height: 72,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: it.dias.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final d = it.dias[i];
              return Center(
                child: ChoiceChip(
                  selected: i == p.diaSeleccionado,
                  onSelected: (_) => p.seleccionarDia(i),
                  label: Text('DÍA ${d.numero}\n${d.etiqueta}', textAlign: TextAlign.center),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),

        // Ruta del día
        if (dia.ruta != null) ...[
          Tarjeta(
            child: Row(
              children: [
                const Icon(Icons.route, color: AppColors.azul),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Etiqueta('RUTA DEL DÍA ${dia.numero}'),
                      const SizedBox(height: 4),
                      Text(dia.ruta!, style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => avisarPendiente(context, 'Abrir Google Maps'),
                  child: const Text('Google Maps ↗'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],

        // Actividades del día
        Tarjeta(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Etiqueta('DÍA ${dia.numero} DE ${it.dias.length}',
                  color: AppColors.turquesaOscuro),
              const SizedBox(height: 4),
              Text(dia.titulo, style: _titulo),
              const SizedBox(height: 4),
              Text(total == 0 ? 'Sin gastos previstos' : '${formatearPrecio(total)} estimados',
                  style: _secundario),
              const SizedBox(height: 12),
              if (dia.actividades.isEmpty)
                Text('Aún no hay actividades planificadas para el día ${dia.numero}.',
                    style: _secundario)
              else
                for (final a in dia.actividades) _FilaActividad(a),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Dónde comer
        const Etiqueta('DÓNDE COMER'),
        const SizedBox(height: 4),
        const Text('Elige una opción', style: _titulo),
        const SizedBox(height: 10),
        SizedBox(
          height: 130,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: it.restaurantes.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) => _TarjetaRestaurante(it.restaurantes[i]),
          ),
        ),
        const SizedBox(height: 24),

        // Sugerencias
        const Etiqueta('CERCA DE TU RUTA'),
        const SizedBox(height: 4),
        const Text('También te puede gustar', style: _titulo),
        const SizedBox(height: 4),
        const Text('Sugerencias basadas en ubicación, valoraciones e intereses.',
            style: _secundario),
        const SizedBox(height: 10),
        for (final s in it.sugerencias)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _TarjetaSugerencia(
              sugerencia: s,
              anadida: p.estaAnadida(s),
              onAnadir: () {
                if (p.anadirSugerencia(s)) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(SnackBar(
                        content: Text('Añadido al día ${dia.numero}: ${s.titulo}')));
                }
              },
            ),
          ),
      ],
    );
  }
}

class _FilaActividad extends StatelessWidget {
  const _FilaActividad(this.actividad);

  final Actividad actividad;

  @override
  Widget build(BuildContext context) {
    final a = actividad;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 52,
            child: Text(a.hora,
                style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.azul)),
          ),
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.turquesaClaro,
            child: Icon(iconoActividad(a.tipo), size: 18, color: AppColors.turquesaOscuro),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.titulo,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textoOscuro)),
                const SizedBox(height: 2),
                Text(a.descripcion,
                    style: const TextStyle(fontSize: 13, color: AppColors.textoSecundario)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(formatearPrecio(a.precio),
              style: const TextStyle(
                  fontWeight: FontWeight.w700, color: AppColors.turquesaOscuro)),
        ],
      ),
    );
  }
}

class _TarjetaRestaurante extends StatelessWidget {
  const _TarjetaRestaurante(this.restaurante);

  final Restaurante restaurante;

  @override
  Widget build(BuildContext context) {
    final r = restaurante;
    return SizedBox(
      width: 180,
      child: Tarjeta(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.restaurant, color: AppColors.turquesaOscuro),
            const SizedBox(height: 6),
            Text(r.nombre,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textoOscuro)),
            const SizedBox(height: 2),
            Text('★ ${formatearValoracion(r.valoracion)} · ${r.minutos} min',
                style: const TextStyle(fontSize: 12, color: AppColors.textoSecundario)),
            const SizedBox(height: 2),
            Text(r.precio,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.turquesaOscuro)),
          ],
        ),
      ),
    );
  }
}

class _TarjetaSugerencia extends StatelessWidget {
  const _TarjetaSugerencia({
    required this.sugerencia,
    required this.anadida,
    required this.onAnadir,
  });

  final Sugerencia sugerencia;
  final bool anadida;
  final VoidCallback onAnadir;

  @override
  Widget build(BuildContext context) {
    final s = sugerencia;
    return Tarjeta(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.turquesaClaro,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('★ ${formatearValoracion(s.valoracion)}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, color: AppColors.turquesaOscuro)),
              ),
              const Spacer(),
              const Text('A menos de 15 min',
                  style: TextStyle(fontSize: 12, color: AppColors.textoSecundario)),
            ],
          ),
          const SizedBox(height: 8),
          Text(s.titulo,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textoOscuro)),
          const SizedBox(height: 4),
          Text(s.descripcion,
              style: const TextStyle(fontSize: 13, color: AppColors.textoSecundario)),
          const SizedBox(height: 10),
          Row(
            children: [
              TextButton(
                onPressed: () => avisarPendiente(context, 'Abrir Google Maps'),
                child: const Text('Google Maps ↗'),
              ),
              const Spacer(),
              if (anadida)
                const OutlinedButton(
                  onPressed: null,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [Icon(Icons.check, size: 18), SizedBox(width: 6), Text('Añadido')],
                  ),
                )
              else
                FilledButton(onPressed: onAnadir, child: const Text('+ Añadir')),
            ],
          ),
        ],
      ),
    );
  }
}

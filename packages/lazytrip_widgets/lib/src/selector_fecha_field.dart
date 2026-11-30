import 'package:flutter/material.dart';

import 'caja_selector.dart';

/// Campo para elegir una fecha con el calendario nativo.
///
/// Muestra la fecha con el formato `dd/mm/aaaa` y, al pulsarlo, abre el
/// calendario. Cuando el usuario confirma una fecha, avisa con
/// [onFechaCambiada].
///
/// Es una «caja negra»: solo captura la interacción. Lo que se hace con la
/// fecha lo decide quien lo usa (por ejemplo, un provider de la capa de datos).
class SelectorFechaField extends StatefulWidget {
  const SelectorFechaField({
    super.key,
    this.etiqueta,
    this.fechaInicial,
    this.fechaMinima,
    this.fechaMaxima,
    this.onFechaCambiada,
    this.habilitado = true,
  });

  /// Texto que se muestra encima del campo (ej. "FECHA"). Por defecto, ninguno.
  final String? etiqueta;

  /// Fecha precargada, por ejemplo al editar un viaje. Si la pantalla le pasa
  /// otra fecha (o `null`), el campo se actualiza.
  final DateTime? fechaInicial;

  /// Primer día que se puede elegir. Por defecto, el día de hoy.
  final DateTime? fechaMinima;

  /// Último día que se puede elegir. Por defecto, cinco años después de hoy.
  final DateTime? fechaMaxima;

  /// Se llama cada vez que el usuario confirma una fecha nueva.
  final ValueChanged<DateTime>? onFechaCambiada;

  /// Si es `false`, el campo se ve gris y no abre el calendario.
  final bool habilitado;

  /// Devuelve [fecha] con el formato `dd/mm/aaaa`.
  static String formatear(DateTime fecha) {
    String dos(int n) => n.toString().padLeft(2, '0');
    return '${dos(fecha.day)}/${dos(fecha.month)}/${fecha.year}';
  }

  @override
  State<SelectorFechaField> createState() => _SelectorFechaFieldState();
}

class _SelectorFechaFieldState extends State<SelectorFechaField> {
  DateTime? _fechaSeleccionada;

  @override
  void initState() {
    super.initState();
    _fechaSeleccionada = widget.fechaInicial;
  }

  @override
  void didUpdateWidget(covariant SelectorFechaField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.fechaInicial != oldWidget.fechaInicial) {
      _fechaSeleccionada = widget.fechaInicial;
    }
  }

  Future<void> _abrirCalendario() async {
    final ahora = DateTime.now();
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);
    final minima = widget.fechaMinima ?? hoy;
    final maxima = widget.fechaMaxima ?? DateTime(hoy.year + 5, hoy.month, hoy.day);

    var inicial = _fechaSeleccionada ?? hoy;
    if (inicial.isBefore(minima)) inicial = minima;
    if (inicial.isAfter(maxima)) inicial = maxima;

    final elegida = await showDatePicker(
      context: context,
      initialDate: inicial,
      firstDate: minima,
      lastDate: maxima,
      builder: temaSelector,
    );
    if (elegida == null || !mounted) return;

    setState(() => _fechaSeleccionada = elegida);
    widget.onFechaCambiada?.call(elegida);
  }

  @override
  Widget build(BuildContext context) {
    final fecha = _fechaSeleccionada;
    final texto = fecha == null ? 'dd/mm/aaaa' : SelectorFechaField.formatear(fecha);
    final nombre = widget.etiqueta ?? 'Fecha';
    return CajaSelector(
      etiqueta: widget.etiqueta,
      texto: texto,
      conValor: fecha != null,
      icono: Icons.calendar_today_outlined,
      descripcionAccesible: '$nombre: ${fecha == null ? 'sin elegir' : texto}',
      habilitado: widget.habilitado,
      onTap: _abrirCalendario,
    );
  }
}

import 'package:flutter/material.dart';

import 'caja_selector.dart';

/// Campo para elegir una hora con el reloj nativo.
///
/// Muestra la hora con el formato `HH:mm` y, al pulsarlo, abre el selector
/// de hora. Cuando el usuario confirma una hora, avisa con [onHoraCambiada].
class SelectorHorarioField extends StatefulWidget {
  const SelectorHorarioField({
    super.key,
    this.etiqueta,
    this.horaInicial,
    this.onHoraCambiada,
    this.habilitado = true,
  });

  /// Texto que se muestra encima del campo (ej. "HORA"). Por defecto, ninguno.
  final String? etiqueta;

  /// Hora precargada, por ejemplo al editar un viaje. Si la pantalla le pasa
  /// otra hora (o `null`), el campo se actualiza.
  final TimeOfDay? horaInicial;

  /// Se llama cada vez que el usuario confirma una hora nueva.
  final ValueChanged<TimeOfDay>? onHoraCambiada;

  /// Si es `false`, el campo se ve gris y no abre el reloj.
  final bool habilitado;

  /// Devuelve [hora] con el formato `HH:mm` (24 horas, formato español).
  static String formatear(TimeOfDay hora) {
    String dos(int n) => n.toString().padLeft(2, '0');
    return '${dos(hora.hour)}:${dos(hora.minute)}';
  }

  @override
  State<SelectorHorarioField> createState() => _SelectorHorarioFieldState();
}

class _SelectorHorarioFieldState extends State<SelectorHorarioField> {
  TimeOfDay? _horaSeleccionada;

  @override
  void initState() {
    super.initState();
    _horaSeleccionada = widget.horaInicial;
  }

  @override
  void didUpdateWidget(covariant SelectorHorarioField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.horaInicial != oldWidget.horaInicial) {
      _horaSeleccionada = widget.horaInicial;
    }
  }

  Future<void> _abrirReloj() async {
    final elegida = await showTimePicker(
      context: context,
      initialTime: _horaSeleccionada ?? const TimeOfDay(hour: 12, minute: 0),
      builder: temaSelector,
    );
    if (elegida == null || !mounted) return;

    setState(() => _horaSeleccionada = elegida);
    widget.onHoraCambiada?.call(elegida);
  }

  @override
  Widget build(BuildContext context) {
    final hora = _horaSeleccionada;
    final texto = hora == null ? '--:--' : SelectorHorarioField.formatear(hora);
    final nombre = widget.etiqueta ?? 'Hora';
    return CajaSelector(
      etiqueta: widget.etiqueta,
      texto: texto,
      conValor: hora != null,
      icono: Icons.schedule,
      descripcionAccesible: '$nombre: ${hora == null ? 'sin elegir' : texto}',
      habilitado: widget.habilitado,
      onTap: _abrirReloj,
    );
  }
}

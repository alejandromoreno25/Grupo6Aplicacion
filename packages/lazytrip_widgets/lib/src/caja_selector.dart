import 'package:flutter/material.dart';

/// Colores de la guía de estilo de LazyTrip que usan los selectores.
class ColoresSelector {
  const ColoresSelector._();

  /// Superficie de la app (blanco hielo).
  static const superficie = Color(0xFFF6FAFA);

  /// Teal: borde e icono cuando ya hay un valor elegido.
  static const teal = Color(0xFF0D8A99);

  /// Azul petróleo: color de los calendarios y relojes nativos.
  static const azulPetroleo = Color(0xFF1C5D73);

  /// Azul petróleo oscuro: texto del valor elegido.
  static const azulOscuro = Color(0xFF133440);

  /// Texto guía (dd/mm/aaaa, --:--) y etiqueta superior.
  static const textoGuia = Color(0xFF5A6B7A);

  /// Borde cuando todavía no hay valor.
  static const borde = Color(0xFFE2EAEB);
}

/// Caja común de [SelectorFechaField] y [SelectorHorarioField]: una etiqueta
/// opcional encima y un recuadro con texto e icono que se pulsa para abrir
/// el selector nativo.
///
/// Mide al menos 48 dp de alto para que sea fácil de pulsar, y se presenta
/// a los lectores de pantalla como un botón.
class CajaSelector extends StatelessWidget {
  const CajaSelector({
    super.key,
    required this.etiqueta,
    required this.texto,
    required this.conValor,
    required this.icono,
    required this.descripcionAccesible,
    required this.habilitado,
    required this.onTap,
  });

  final String? etiqueta;
  final String texto;
  final bool conValor;
  final IconData icono;
  final String descripcionAccesible;
  final bool habilitado;
  final VoidCallback onTap;

  static const _radio = 18.0;

  @override
  Widget build(BuildContext context) {
    final colorAcento = conValor ? ColoresSelector.teal : ColoresSelector.borde;

    final caja = Semantics(
      button: true,
      enabled: habilitado,
      label: descripcionAccesible,
      excludeSemantics: true,
      child: Material(
        color: habilitado ? Colors.white : const Color(0xFFF1F4F5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radio),
          side: BorderSide(color: colorAcento, width: conValor ? 1.5 : 1),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(_radio),
          onTap: habilitado ? onTap : null,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      texto,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: conValor ? FontWeight.w600 : FontWeight.w400,
                        color: conValor ? ColoresSelector.azulOscuro : ColoresSelector.textoGuia,
                      ),
                    ),
                  ),
                  Icon(
                    icono,
                    size: 20,
                    color: conValor ? ColoresSelector.teal : ColoresSelector.azulPetroleo,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    final textoEtiqueta = etiqueta;
    if (textoEtiqueta == null) return caja;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // La etiqueta ya va incluida en la descripción accesible de la caja.
        ExcludeSemantics(
          child: Text(
            textoEtiqueta,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: ColoresSelector.textoGuia,
            ),
          ),
        ),
        const SizedBox(height: 8),
        caja,
      ],
    );
  }
}

/// Aplica el azul petróleo de LazyTrip a los calendarios y relojes nativos.
Widget temaSelector(BuildContext context, Widget? child) {
  final tema = Theme.of(context);
  return Theme(
    data: tema.copyWith(
      colorScheme: tema.colorScheme.copyWith(
        primary: ColoresSelector.azulPetroleo,
        onPrimary: Colors.white,
      ),
    ),
    child: child ?? const SizedBox.shrink(),
  );
}

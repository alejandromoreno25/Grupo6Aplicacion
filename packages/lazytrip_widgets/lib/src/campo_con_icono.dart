import 'package:flutter/material.dart';

/// Caja común de [CampoCalendario] y [CampoReloj]: un texto y un icono que
/// se pulsan para abrir un selector.
///
/// Mide al menos 48 dp de alto para que sea fácil de pulsar, y se presenta
/// a los lectores de pantalla como un botón con [etiquetaAccesible].
class CampoConIcono extends StatelessWidget {
  const CampoConIcono({
    super.key,
    required this.texto,
    required this.vacio,
    required this.icono,
    required this.etiquetaAccesible,
    required this.habilitado,
    required this.onTap,
  });

  final String texto;
  final bool vacio;
  final IconData icono;
  final String etiquetaAccesible;
  final bool habilitado;
  final VoidCallback onTap;

  static const _colorBorde = Color(0xFFE2EAEB);
  static const _colorTexto = Color(0xFF1A2633);
  static const _colorTextoVacio = Color(0xFF5A6B7A);
  static const _colorIcono = Color(0xFF245670);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: habilitado,
      label: etiquetaAccesible,
      excludeSemantics: true,
      child: Material(
        color: habilitado ? Colors.white : const Color(0xFFF1F4F5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: _colorBorde),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: habilitado ? onTap : null,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      texto,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        color: vacio ? _colorTextoVacio : _colorTexto,
                      ),
                    ),
                  ),
                  Icon(icono, size: 20, color: _colorIcono),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

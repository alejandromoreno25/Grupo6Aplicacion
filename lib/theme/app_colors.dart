import 'package:flutter/material.dart';

/// Colores de la guía de estilo de LazyTrip (blanco hielo, teal y azul petróleo).
///
/// Los colores de texto cumplen un contraste de al menos 4,5:1 sobre blanco
/// (WCAG 2.2 nivel AA). El teal #0D8A99 solo se usa en bordes e iconos,
/// porque como texto no llega a 4,5:1; para texto se usa [turquesaOscuro].
class AppColors {
  const AppColors._();

  static const azul = Color(0xFF1C5D73);
  static const turquesa = Color(0xFF0D8A99);
  static const turquesaOscuro = Color(0xFF0B7684);
  static const turquesaClaro = Color(0xFFE1F2F4);
  static const textoOscuro = Color(0xFF133440);
  static const textoSecundario = Color(0xFF5A6B7A);
  static const borde = Color(0xFFE2EAEB);
  static const fondo = Color(0xFFF6FAFA);
  static const errorFondo = Color(0xFFFDECEC);
  static const errorTexto = Color(0xFFA12622);
}

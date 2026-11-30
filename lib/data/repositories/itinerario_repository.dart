import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/itinerario.dart';

/// Origen de datos de los itinerarios.
abstract class ItinerarioRepository {
  Future<Itinerario> obtenerItinerario(String destino);
}

/// Implementación con mock data. De momento solo existe el itinerario de Lisboa.
class ItinerarioRepositoryMock implements ItinerarioRepository {
  ItinerarioRepositoryMock({
    AssetBundle? bundle,
    this.retardo = const Duration(milliseconds: 600),
  }) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final Duration retardo;

  @override
  Future<Itinerario> obtenerItinerario(String destino) async {
    await Future<void>.delayed(retardo);
    final texto = await _bundle.loadString('assets/mock/itinerario_lisboa.json');
    return Itinerario.fromJson(jsonDecode(texto) as Map<String, dynamic>);
  }
}

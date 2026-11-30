import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/viaje.dart';

/// Origen de datos de los viajes.
///
/// La interfaz solo conoce esta clase abstracta, así que se puede cambiar el
/// mock por una base de datos o una API sin tocar las pantallas.
abstract class ViajeRepository {
  Future<List<String>> obtenerDestinosSugeridos();
  Future<Viaje> guardar(Viaje viaje);
  Future<List<Viaje>> obtenerViajes();
}

/// Implementación con mock data: lee los destinos de `assets/mock` y guarda
/// los viajes en memoria mientras la app está abierta.
class ViajeRepositoryMock implements ViajeRepository {
  ViajeRepositoryMock({
    AssetBundle? bundle,
    this.retardo = const Duration(milliseconds: 400),
  }) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  /// Simula el tiempo de respuesta de un servidor.
  final Duration retardo;

  final List<Viaje> _viajes = [];

  @override
  Future<List<String>> obtenerDestinosSugeridos() async {
    final texto = await _bundle.loadString('assets/mock/destinos.json');
    return (jsonDecode(texto) as List).cast<String>();
  }

  @override
  Future<Viaje> guardar(Viaje viaje) async {
    await Future<void>.delayed(retardo);
    _viajes.removeWhere((v) => v.id == viaje.id);
    _viajes.add(viaje);
    return viaje;
  }

  @override
  Future<List<Viaje>> obtenerViajes() async => List<Viaje>.unmodifiable(_viajes);
}

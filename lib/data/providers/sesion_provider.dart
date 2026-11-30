import 'package:flutter/foundation.dart';

/// Inicio de sesión simulado (no hay servidor todavía).
///
/// Acepta cualquier correo válido con una contraseña de 8 caracteres o más.
class SesionProvider extends ChangeNotifier {
  String? usuario;
  String? error;

  bool get iniciada => usuario != null;

  static final _formatoCorreo = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  Future<bool> iniciarSesion(String correo, String contrasena) async {
    final c = correo.trim();
    if (!_formatoCorreo.hasMatch(c)) {
      error = 'Escribe un correo electrónico válido.';
      notifyListeners();
      return false;
    }
    if (contrasena.length < 8) {
      error = 'La contraseña debe tener al menos 8 caracteres.';
      notifyListeners();
      return false;
    }

    await Future<void>.delayed(const Duration(milliseconds: 300));
    final nombre = c.split('@').first;
    usuario = nombre[0].toUpperCase() + nombre.substring(1);
    error = null;
    notifyListeners();
    return true;
  }

  /// Borra el error anterior sin redibujar (se usa al abrir el diálogo).
  void limpiarError() => error = null;

  void cerrarSesion() {
    usuario = null;
    notifyListeners();
  }
}

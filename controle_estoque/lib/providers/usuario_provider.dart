import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../services/usuario_service.dart';

class UsuarioProvider extends ChangeNotifier {
  Usuario? usuario;
  final UsuarioService _service = UsuarioService();

  Future<bool> login(String email, String senha) async {
    final u = await _service.login(email, senha);
    if (u != null) {
      usuario = u;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> cadastrar(Usuario u) async {
    await _service.inserirUsuario(u);
  }

  void logout() {
    usuario = null;
    notifyListeners();
  }
}

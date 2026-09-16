import 'package:sqflite/sqflite.dart';
import 'db_helper.dart';
import '../models/usuario.dart';

class UsuarioService {
  Future<int> inserirUsuario(Usuario u) async {
    final db = await DBHelper.database;
    // Verificar email existente
    print('SELECT - Procurando usuário: ${u.email}');
    final existing = await db.query('usuarios', where: 'email = ?', whereArgs: [u.email]);
    if (existing.isNotEmpty) {
      print('SELECT - E-mail já cadastrado: ${u.email}');
      throw Exception('E-mail já cadastrado');
    }
    final id = await db.insert('usuarios', u.toMap());
    print('INSERT - Usuário cadastrado: ${u.nome}');
    return id;
  }

  Future<Usuario?> login(String email, String senha) async {
    final db = await DBHelper.database;
    print('SELECT - Procurando usuário: $email');
    final result = await db.query('usuarios', where: 'email = ? AND senha = ?', whereArgs: [email, senha]);
    if (result.isEmpty) {
      print('SELECT - Usuário não encontrado');
      return null;
    } else {
      final usuario = Usuario.fromMap(result.first);
      print('SELECT - Usuário encontrado: ${usuario.nome}');
      return usuario;
    }
  }
}

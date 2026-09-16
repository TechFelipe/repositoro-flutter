import 'package:sqflite/sqflite.dart';
import 'db_helper.dart';
import '../models/produto.dart';

class ProdutoService {
  Future<int> inserirProduto(Produto p) async {
    final db = await DBHelper.database;
    final id = await db.insert('produtos', p.toMap());
    print('INSERT - Produto cadastrado: ${p.nome}');
    return id;
  }

  Future<List<Map<String, dynamic>>> listarProdutos() async {
    final db = await DBHelper.database;
    final produtos = await db.query('produtos');
    print('SELECT - Produtos encontrados :');
    for (final prod in produtos) {
      print(prod);
    }
    return produtos;
  }

  Future<void> atualizarQuantidade(int id, int novaQuantidade) async {
    final db = await DBHelper.database;
    final before = await db.query('produtos', where: 'id = ?', whereArgs: [id]);
    if (before.isNotEmpty) {
      final nome = before.first['nome'];
      final anterior = before.first['quantidade'];
      await db.update('produtos', {'quantidade': novaQuantidade}, where: 'id = ?', whereArgs: [id]);
      print('UPDATE - $nome');
      print('Quantidade anterior: $anterior');
      print('Nova quantidade: $novaQuantidade');
    }
  }

  Future<void> excluirProduto(int id) async {
    final db = await DBHelper.database;
    final before = await db.query('produtos', where: 'id = ?', whereArgs: [id]);
    if (before.isNotEmpty) {
      final nome = before.first['nome'];
      await db.delete('produtos', where: 'id = ?', whereArgs: [id]);
      print('DELETE - Produto excluído: $nome');
    }
  }
}

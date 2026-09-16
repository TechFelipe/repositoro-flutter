import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../services/produto_service.dart';

class ProdutoProvider extends ChangeNotifier {
  List<Produto> produtos = [];
  final ProdutoService _service = ProdutoService();

  Future<void> carregarProdutos() async {
    final rows = await _service.listarProdutos();
    produtos = rows.map((r) => Produto.fromMap(r)).toList();
    notifyListeners();
  }

  Future<void> adicionarProduto(Produto p) async {
    await _service.inserirProduto(p);
    await carregarProdutos();
  }

  Future<void> alterarQuantidade(int id, int novaQuantidade) async {
    await _service.atualizarQuantidade(id, novaQuantidade);
    await carregarProdutos();
  }

  Future<void> excluir(int id) async {
    await _service.excluirProduto(id);
    await carregarProdutos();
  }
}

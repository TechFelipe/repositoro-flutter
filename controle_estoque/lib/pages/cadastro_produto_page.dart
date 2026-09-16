import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/produto.dart';
import '../providers/produto_provider.dart';

class CadastroProdutoPage extends StatefulWidget {
  @override
  _CadastroProdutoPageState createState() => _CadastroProdutoPageState();
}

class _CadastroProdutoPageState extends State<CadastroProdutoPage> {
  final _nomeCtrl = TextEditingController();
  final _categoriaCtrl = TextEditingController();
  final _quantidadeCtrl = TextEditingController();
  final _precoCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final produtoProvider = Provider.of<ProdutoProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Cadastrar Produto')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _nomeCtrl, decoration: InputDecoration(labelText: 'Nome')),
            TextField(controller: _categoriaCtrl, decoration: InputDecoration(labelText: 'Categoria')),
            TextField(controller: _quantidadeCtrl, decoration: InputDecoration(labelText: 'Quantidade'), keyboardType: TextInputType.number),
            TextField(controller: _precoCtrl, decoration: InputDecoration(labelText: 'Preço'), keyboardType: TextInputType.numberWithOptions(decimal: true)),
            SizedBox(height: 12),
            if (_error != null) Text(_error!, style: TextStyle(color: Colors.red)),
            ElevatedButton(
              onPressed: _loading ? null : () async {
                setState(() { _loading = true; _error = null; });
                try {
                  final p = Produto(
                    nome: _nomeCtrl.text.trim(),
                    categoria: _categoriaCtrl.text.trim(),
                    quantidade: int.tryParse(_quantidadeCtrl.text.trim()) ?? 0,
                    preco: double.tryParse(_precoCtrl.text.trim()) ?? 0.0,
                  );
                  await produtoProvider.adicionarProduto(p);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Produto cadastrado')));
                  Navigator.of(context).pop();
                } catch (e) {
                  setState(() { _error = e.toString(); });
                } finally {
                  setState(() { _loading = false; });
                }
              },
              child: _loading ? CircularProgressIndicator(color: Colors.white) : Text('CADASTRAR PRODUTO'),
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/produto_provider.dart';
import '../models/produto.dart';
import 'package:intl/intl.dart';

class EstoquePage extends StatefulWidget {
  @override
  _EstoquePageState createState() => _EstoquePageState();
}

class _EstoquePageState extends State<EstoquePage> {
  final currency = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProdutoProvider>(context, listen: false).carregarProdutos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final produtoProvider = Provider.of<ProdutoProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('ESTOQUE')),
      body: RefreshIndicator(
        onRefresh: () => produtoProvider.carregarProdutos(),
        child: ListView.builder(
          itemCount: produtoProvider.produtos.length,
          itemBuilder: (context, index) {
            final Produto p = produtoProvider.produtos[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                title: Text(p.nome),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.categoria),
                    Text('Quantidade: ${p.quantidade}'),
                    Text(currency.format(p.preco)),
                    if (p.quantidade <= 3) Text('ESTOQUE BAIXO', style: TextStyle(color: Colors.red)),
                  ],
                ),
                trailing: Column(
                  children: [
                    IconButton(
                      icon: Icon(Icons.add),
                      onPressed: () async {
                        await produtoProvider.alterarQuantidade(p.id!, p.quantidade + 1);
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.remove),
                      onPressed: () async {
                        final nova = p.quantidade - 1;
                        if (nova >= 0) {
                          await produtoProvider.alterarQuantidade(p.id!, nova);
                        }
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () async {
                        await produtoProvider.excluir(p.id!);
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

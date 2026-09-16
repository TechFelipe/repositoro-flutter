import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/usuario_provider.dart';
import 'cadastro_produto_page.dart';
import 'estoque_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final usuarioProvider = Provider.of<UsuarioProvider>(context);
    final nome = usuarioProvider.usuario?.nome ?? '';
    return Scaffold(
      appBar: AppBar(title: Text('CONTROLE DE ESTOQUE')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Olá, $nome!', style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => EstoquePage()));
              },
              child: Text('VER PRODUTOS'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => CadastroProdutoPage()));
              },
              child: Text('CADASTRAR PRODUTO'),
            ),
            ElevatedButton(
              onPressed: () {
                usuarioProvider.logout();
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: Text('SAIR'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/usuario.dart';
import '../providers/usuario_provider.dart';

class CadastroPage extends StatefulWidget {
  @override
  _CadastroPageState createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final _nomeCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _senhaCtrl = TextEditingController();
  String? _error;
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final usuarioProvider = Provider.of<UsuarioProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Cadastro')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _nomeCtrl, decoration: InputDecoration(labelText: 'Nome')),
            TextField(controller: _emailCtrl, decoration: InputDecoration(labelText: 'E-mail')),
            TextField(controller: _senhaCtrl, decoration: InputDecoration(labelText: 'Senha'), obscureText: true),
            SizedBox(height: 12),
            if (_error != null) Text(_error!, style: TextStyle(color: Colors.red)),
            ElevatedButton(
              onPressed: _loading ? null : () async {
                setState(() { _loading = true; _error = null; });
                try {
                  final u = Usuario(nome: _nomeCtrl.text.trim(), email: _emailCtrl.text.trim(), senha: _senhaCtrl.text.trim());
                  await usuarioProvider.cadastrar(u);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Cadastro realizado com sucesso')));
                  Navigator.of(context).pop();
                } catch (e) {
                  setState(() { _error = e.toString().replaceAll('Exception: ', ''); });
                } finally {
                  setState(() { _loading = false; });
                }
              },
              child: _loading ? CircularProgressIndicator(color: Colors.white) : Text('CADASTRAR'),
            )
          ],
        ),
      ),
    );
  }
}

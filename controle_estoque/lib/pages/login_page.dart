import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/usuario_provider.dart';
import 'cadastro_page.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailCtrl = TextEditingController();
  final _senhaCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final usuarioProvider = Provider.of<UsuarioProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('ÁREA RESTRITA')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _emailCtrl, decoration: InputDecoration(labelText: 'E-mail')),
            TextField(controller: _senhaCtrl, decoration: InputDecoration(labelText: 'Senha'), obscureText: true),
            SizedBox(height: 12),
            if (_error != null) Text(_error!, style: TextStyle(color: Colors.red)),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: _loading ? null : () async {
                setState(() { _loading = true; _error = null; });
                final ok = await usuarioProvider.login(_emailCtrl.text.trim(), _senhaCtrl.text.trim());
                setState(() { _loading = false; });
                if (ok) {
                  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => HomePage()));
                } else {
                  setState(() { _error = 'E-mail ou senha incorretos.'; });
                }
              },
              child: _loading ? CircularProgressIndicator(color: Colors.white) : Text('ENTRAR'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => CadastroPage()));
              },
              child: Text('Ainda não possui conta? CRIAR CONTA'),
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class TelaJogos extends StatelessWidget {
  const TelaJogos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.deepPurple,
              child: Icon(
                Icons.person,
                size: 70,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Jogos Favoritos',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Anchored',
              style: TextStyle(
                fontSize: 16,
                color: Colors.deepPurpleAccent,
              ),
            ),
            const SizedBox(height: 30),
            Card(
              child: ListTile(
                title: const Text('Minecraft'),
                color: Colors.green
                subtitle: const Text('Jogo de bloco'),
                color: Colors.gray
              ),
            ),
            Card(
              child: ListTile(
                title: const Text('Anchored'),
                color: Colors.deepPurpleAccent,
                subtitle: const Text('Jogo de missão infiita'),
                color: Colors.purple,
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on),
                title: const Text('Briges'),
                color: Colors.red,
                subtitle: const Text('Conquista de zona'),
                color: Colors.blue
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                print('Editar Favorritos');
              },
              icon: const Icon(Icons.edit),
              label: const Text('Editar Favorritos'),
            ),
          ],
        ),
      ),
    );
  }
}
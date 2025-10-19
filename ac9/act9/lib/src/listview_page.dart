import 'package:flutter/material.dart';

class ListaPage extends StatelessWidget {
  const ListaPage({super.key});

  static const String iconUrl =
      'https://cdn-icons-png.flaticon.com/512/188/188918.png';

  static const List<String> tipos = [
    'Normal',
    'Fighting',
    'Flying',
    'Poison',
    'Ground',
    'Rock',
    'Bug',
    'Ghost',
    'Steel',
    'Fire',
    'Water',
    'Grass',
    'Electric',
    'Psychic',
    'Ice',
    'Dragon',
    'Dark',
    'Fairy',
    'Unknown',
    'Shadow',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ListView / ListTile')),
      body: ListView(
        children: tipos
            .map(
              (t) => ListTile(
                leading: const CircleAvatar(
                  backgroundImage: NetworkImage(iconUrl),
                ),
                title: Text(t),
                // subtitle: Text('Tipo: $t'), // <- eliminado
                trailing: const Icon(Icons.keyboard_arrow_right),
                onTap: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Seleccionaste: $t')));
                },
              ),
            )
            .toList(),
      ),
    );
  }
}

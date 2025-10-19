import 'package:flutter/material.dart';

class ListaPage extends StatelessWidget {
  const ListaPage({super.key});

  // Ícono (mejor usar el dominio cdn de flaticon actual).
  static const String iconUrl =
      'https://cdn-icons-png.flaticon.com/512/188/188918.png';

  // Lista de clases/tipos para construir el ListView.builder.
  static const List<String> _clasesPokemon = [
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
      appBar: AppBar(title: const Text('practica 10 - poké')),
      body: ListView.builder(
        itemCount: _clasesPokemon.length,
        itemBuilder: (context, index) {
          final nombre = _clasesPokemon[index];
          return ListTile(
            leading: const CircleAvatar(backgroundImage: NetworkImage(iconUrl)),
            title: Text(nombre),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Seleccionaste: $nombre')));
            },
          );
        },
      ),
    );
  }
}

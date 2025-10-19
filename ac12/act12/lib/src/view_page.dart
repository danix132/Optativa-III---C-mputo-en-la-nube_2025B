import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class ViewPage extends StatefulWidget {
  const ViewPage({super.key});

  @override
  State<ViewPage> createState() => _ViewPageState();
}

class _ViewPageState extends State<ViewPage> {
  late Future<List<Pokemon>> _future;

  @override
  void initState() {
    super.initState();
    _future = _loadFromAssets();
  }

  Future<List<Pokemon>> _loadFromAssets() async {
    final raw = await rootBundle.loadString('assets/pokedex.json');
    final data = jsonDecode(raw) as List<dynamic>;
    return data.map((e) => Pokemon.fromMap(e as Map<String, dynamic>)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Practica 12 - Leer JSON'),
        backgroundColor: Colors.red, // 🔴 AppBar rojo
        foregroundColor: Colors.white, // texto en blanco
      ),
      body: FutureBuilder<List<Pokemon>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('Error: ${snap.error}'));
          }
          final list = snap.data ?? const [];
          if (list.isEmpty) {
            return const Center(child: Text('Sin datos'));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, i) {
              final p = list[i];
              return ListTile(
                title: Text(p.name),
                subtitle: Text('[${p.types.join(', ')}]'),
                dense: true,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              );
            },
          );
        },
      ),
    );
  }
}

class Pokemon {
  final int id;
  final String name;
  final List<String> types;

  Pokemon({required this.id, required this.name, required this.types});

  factory Pokemon.fromMap(Map<String, dynamic> map) {
    final nameMap = map['name'] as Map<String, dynamic>;
    return Pokemon(
      id: map['id'] as int,
      name: nameMap['english'] as String,
      types: (map['type'] as List<dynamic>).map((e) => e.toString()).toList(),
    );
  }
}

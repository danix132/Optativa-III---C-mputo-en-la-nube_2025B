import 'package:flutter/material.dart';
import 'src/listview_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Practica 09',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.red),
      // Como indica el PDF: cambiar el home por ListaPage()
      home: const ListaPage(),
    );
  }
}

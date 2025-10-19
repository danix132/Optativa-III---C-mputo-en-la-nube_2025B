import 'package:flutter/material.dart';
import 'package:ac1/src/userData.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Oculta la etiqueta "debug"
      title: 'AC1 App',
      home: Scaffold(body: Center(child: DatosUsuarios())),
    );
  }
}

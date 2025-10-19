import 'package:flutter/material.dart';
import 'package:act4/src/datos_recibidos.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ctrlnom = new TextEditingController();
  final data = new Data(nombre: '', sexo: '');
  int _valor = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange[200],
        title: Text('Practica 04'),
        centerTitle: true,
      ), // AppBar
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: ctrlnom,
              keyboardType: TextInputType.name,
              decoration: InputDecoration(
                hintText: 'Ingresa el nombre',
                contentPadding: EdgeInsets.all(20),
              ), // InputDecoration
            ), // TextField
            SizedBox(height: 20),
            DropdownButton(
              value: _valor,
              items: [
                DropdownMenuItem(
                  child: Text('Mujer'),
                  value: 1,
                ), // DropdownMenuItem
                DropdownMenuItem(
                  child: Text('Hombre'),
                  value: 2,
                ), // DropdownMenuItem
              ],
              onChanged: (selected) {
                setState(() {
                  _valor = selected!;
                });
              },
            ), // DropdownButton
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.orange[200],
              ),
              child: Text('Enviar'),
              onPressed: () {
                setState(() {
                  data.nombre = ctrlnom.text;

                  if (_valor == 1) {
                    data.sexo = 'Mujer';
                  } else {
                    data.sexo = 'Hombre';
                  }

                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => DatosPage(data: data),
                    ),
                  );
                });
              },
            ), // ElevatedButton
          ],
        ),
      ),
    );
  }
}

class Data {
  String nombre;
  String sexo;

  Data({required this.nombre, required this.sexo});
}

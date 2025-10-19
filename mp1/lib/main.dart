import 'package:flutter/material.dart';
import 'src/splash_page.dart';
import 'src/imc_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Proyecto 01 - IMC',
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashPage(),
        '/imc': (_) => const ImcPage(),
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
    );
  }
}

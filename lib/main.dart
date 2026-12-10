import 'package:flutter/material.dart';

import 'screens/lista_screen.dart';

void main() => runApp(const ControleUpsApp());

class ControleUpsApp extends StatelessWidget {
  const ControleUpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Controle de UPS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF14532D)),
      home: const ListaScreen(),
    );
  }
}

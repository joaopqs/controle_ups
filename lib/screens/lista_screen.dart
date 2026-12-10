import 'package:flutter/material.dart';

import '../models/ups.dart';
import '../widgets/ups_card.dart';

class ListaScreen extends StatelessWidget {
  const ListaScreen({super.key});

  // Dados fictícios, até o armazenamento local ser implementado.
  static const _exemplos = [
    Ups(id: '1', nome: 'UPS 01', pop: 'POP Centro', status: StatusUps.operando),
    Ups(id: '2', nome: 'UPS 02', pop: 'POP Norte', status: StatusUps.atencao),
    Ups(id: '3', nome: 'UPS 03', pop: 'POP Sul', status: StatusUps.defeito),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Controle de UPS')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _exemplos.length,
        itemBuilder: (context, i) => UpsCard(ups: _exemplos[i]),
      ),
    );
  }
}

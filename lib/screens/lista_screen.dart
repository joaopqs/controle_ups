import 'package:flutter/material.dart';

import '../models/ups.dart';
import '../widgets/ups_card.dart';
import 'detalhes_screen.dart';
import 'form_screen.dart';

class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  // Dados fictícios, até o armazenamento local ser implementado.
  final List<Ups> _lista = [
    const Ups(id: '1', nome: 'UPS 01', pop: 'POP Centro', status: StatusUps.operando),
    const Ups(id: '2', nome: 'UPS 02', pop: 'POP Norte', status: StatusUps.atencao),
    const Ups(id: '3', nome: 'UPS 03', pop: 'POP Sul', status: StatusUps.defeito),
  ];

  Future<void> _cadastrar() async {
    final novo = await Navigator.push<Ups>(
      context,
      MaterialPageRoute(builder: (_) => const FormScreen()),
    );
    if (novo == null || !mounted) return;

    setState(() => _lista.add(novo));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('UPS salvo')),
    );
  }

  void _atualizar(Ups ups) {
    setState(() {
      final i = _lista.indexWhere((u) => u.id == ups.id);
      if (i != -1) _lista[i] = ups;
    });
  }

  void _abrir(Ups ups) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetalhesScreen(ups: ups, onAlterado: _atualizar),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Controle de UPS')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Novo UPS',
        onPressed: _cadastrar,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
        itemCount: _lista.length,
        itemBuilder: (context, i) =>
            UpsCard(ups: _lista[i], onTap: () => _abrir(_lista[i])),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/ups.dart';
import '../widgets/status_badge.dart';
import 'form_screen.dart';

class DetalhesScreen extends StatefulWidget {
  final Ups ups;
  final ValueChanged<Ups> onAlterado;
  const DetalhesScreen({super.key, required this.ups, required this.onAlterado});

  @override
  State<DetalhesScreen> createState() => _DetalhesScreenState();
}

class _DetalhesScreenState extends State<DetalhesScreen> {
  late Ups _ups = widget.ups;

  Future<void> _editar() async {
    final editado = await Navigator.push<Ups>(
      context,
      MaterialPageRoute(builder: (_) => FormScreen(ups: _ups)),
    );
    if (editado == null || !mounted) return;

    setState(() => _ups = editado);
    widget.onAlterado(editado);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('UPS salvo')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_ups.nome),
        actions: [
          IconButton(
            tooltip: 'Editar',
            icon: const Icon(Icons.edit),
            onPressed: _editar,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(_ups.pop, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: StatusBadge(status: _ups.status),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/manutencao.dart';
import '../models/ups.dart';

class ManutencaoScreen extends StatefulWidget {
  final Ups ups;
  final Future<void> Function(Ups) onSalvar;
  const ManutencaoScreen({super.key, required this.ups, required this.onSalvar});

  @override
  State<ManutencaoScreen> createState() => _ManutencaoScreenState();
}

class _ManutencaoScreenState extends State<ManutencaoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descricao = TextEditingController();
  DateTime _data = DateTime.now();
  bool _salvando = false;

  @override
  void dispose() {
    _descricao.dispose();
    super.dispose();
  }

  Future<void> _escolherData() async {
    final data = await showDatePicker(
      context: context,
      initialDate: _data,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(), // manutenção registrada já aconteceu
    );
    if (data != null && mounted) setState(() => _data = data);
  }

  Future<void> _salvar() async {
    if (_salvando || !_formKey.currentState!.validate()) return;
    setState(() => _salvando = true);

    final atual = widget.ups;
    final atualizado = Ups(
      id: atual.id,
      nome: atual.nome,
      pop: atual.pop,
      status: atual.status,
      manutencoes: [
        ...atual.manutencoes,
        Manutencao(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          data: _data,
          descricao: _descricao.text.trim(),
        ),
      ],
    );

    try {
      await widget.onSalvar(atualizado);
      if (mounted) Navigator.pop(context, atualizado);
    } catch (_) {
      if (!mounted) return;
      setState(() => _salvando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível salvar. Tente de novo.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nova manutenção')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            OutlinedButton.icon(
              onPressed: _escolherData,
              icon: const Icon(Icons.calendar_today),
              label: Text(MaterialLocalizations.of(context).formatShortDate(_data)),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descricao,
              decoration: const InputDecoration(labelText: 'O que foi feito'),
              maxLines: 3,
              validator: (v) => (v ?? '').trim().length < 5
                  ? 'Descreva com pelo menos 5 caracteres'
                  : null,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _salvando ? null : _salvar,
              child: Text(_salvando ? 'Salvando...' : 'Salvar manutenção'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/ups.dart';

/// Cadastra um UPS novo ou edita o que for recebido.
class FormScreen extends StatefulWidget {
  final Ups? ups;
  const FormScreen({super.key, this.ups});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _nome = TextEditingController(text: widget.ups?.nome);
  late final _pop = TextEditingController(text: widget.ups?.pop);
  late StatusUps _status = widget.ups?.status ?? StatusUps.operando;

  @override
  void dispose() {
    _nome.dispose();
    _pop.dispose();
    super.dispose();
  }

  String? _validar(String? valor) {
    if ((valor ?? '').trim().length < 3) return 'Informe pelo menos 3 caracteres';
    return null;
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;

    final ups = Ups(
      // Na edição o id é mantido; no cadastro, geramos um novo.
      id: widget.ups?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      nome: _nome.text.trim(),
      pop: _pop.text.trim(),
      status: _status,
      manutencoes: widget.ups?.manutencoes ?? const [],
    );
    Navigator.pop(context, ups);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.ups == null ? 'Novo UPS' : 'Editar UPS'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nome,
              decoration: const InputDecoration(labelText: 'Nome'),
              validator: _validar,
            ),
            TextFormField(
              controller: _pop,
              decoration: const InputDecoration(labelText: 'POP'),
              validator: _validar,
            ),
            DropdownButtonFormField<StatusUps>(
              initialValue: _status,
              decoration: const InputDecoration(labelText: 'Status'),
              items: [
                for (final s in StatusUps.values)
                  DropdownMenuItem(value: s, child: Text(s.rotulo)),
              ],
              onChanged: (s) => _status = s ?? _status,
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _salvar, child: const Text('Salvar UPS')),
          ],
        ),
      ),
    );
  }
}

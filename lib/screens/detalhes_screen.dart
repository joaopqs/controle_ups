import 'package:flutter/material.dart';

import '../models/ups.dart';
import '../widgets/status_badge.dart';
import 'form_screen.dart';
import 'manutencao_screen.dart';

class DetalhesScreen extends StatefulWidget {
  final Ups ups;
  final Future<void> Function(Ups) onSalvar;
  final Future<void> Function(Ups) onExcluir;
  const DetalhesScreen({
    super.key,
    required this.ups,
    required this.onSalvar,
    required this.onExcluir,
  });

  @override
  State<DetalhesScreen> createState() => _DetalhesScreenState();
}

class _DetalhesScreenState extends State<DetalhesScreen> {
  late Ups _ups = widget.ups;

  Future<void> _editar() async {
    final editado = await Navigator.push<Ups>(
      context,
      MaterialPageRoute(builder: (_) => FormScreen(ups: _ups, onSalvar: widget.onSalvar)),
    );
    if (editado == null || !mounted) return;

    setState(() => _ups = editado);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('UPS salvo')),
    );
  }

  Future<void> _novaManutencao() async {
    final atualizado = await Navigator.push<Ups>(
      context,
      MaterialPageRoute(
        builder: (_) => ManutencaoScreen(ups: _ups, onSalvar: widget.onSalvar),
      ),
    );
    if (atualizado == null || !mounted) return;

    setState(() => _ups = atualizado);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Manutenção salva')),
    );
  }

  Future<void> _excluir() async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Excluir ${_ups.nome}?'),
        content: const Text('Essa ação não pode ser desfeita.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (confirmou != true || !mounted) return;

    final mensagens = ScaffoldMessenger.of(context);
    final navegador = Navigator.of(context);
    try {
      await widget.onExcluir(_ups);
      if (mounted) navegador.pop();
      mensagens.showSnackBar(const SnackBar(content: Text('UPS excluído')));
    } catch (_) {
      mensagens.showSnackBar(
        const SnackBar(content: Text('Não foi possível excluir. Tente de novo.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Mais recentes primeiro.
    final historico = [..._ups.manutencoes]
      ..sort((a, b) => b.data.compareTo(a.data));
    final datas = MaterialLocalizations.of(context);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _novaManutencao,
        icon: const Icon(Icons.build),
        label: const Text('Nova manutenção'),
      ),
      appBar: AppBar(
        title: Text(_ups.nome),
        actions: [
          IconButton(
            tooltip: 'Editar',
            icon: const Icon(Icons.edit),
            onPressed: _editar,
          ),
          IconButton(
            tooltip: 'Excluir',
            icon: const Icon(Icons.delete),
            onPressed: _excluir,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: _ups.status.cor.withAlpha(36),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(Icons.battery_charging_full,
                        size: 30, color: _ups.status.cor),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _ups.pop,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 8),
                        StatusBadge(status: _ups.status),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Histórico de manutenções',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          if (historico.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text('Nenhuma manutenção registrada.'),
              ),
            ),
          for (final m in historico)
            Card(
              child: ListTile(
                leading: const Icon(Icons.build_circle_outlined),
                title: Text(m.descricao),
                subtitle: Text(datas.formatShortDate(m.data)),
              ),
            ),
        ],
      ),
    );
  }
}

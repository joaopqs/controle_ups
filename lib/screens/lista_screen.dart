import 'package:flutter/material.dart';

import '../models/ups.dart';
import '../services/pdf_service.dart';
import '../services/ups_service.dart';
import '../widgets/ups_card.dart';
import 'detalhes_screen.dart';
import 'form_screen.dart';

class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  final _service = UpsService();
  List<Ups> _lista = [];
  bool _carregando = true;
  bool _erro = false;
  bool _exportando = false;
  String _busca = '';
  StatusUps? _filtro; // null mostra todos

  List<Ups> get _visiveis {
    final termo = _busca.trim().toLowerCase();
    return _lista
        .where((u) =>
            (_filtro == null || u.status == _filtro) &&
            '${u.nome} ${u.pop}'.toLowerCase().contains(termo))
        .toList()
      // Com defeito aparece primeiro.
      ..sort((a, b) => b.status.index.compareTo(a.status.index));
  }

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() {
      _carregando = true;
      _erro = false;
    });
    try {
      final dados = await _service.carregar();
      if (mounted) setState(() => _lista = dados);
    } catch (_) {
      if (mounted) setState(() => _erro = true);
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  // A tela só muda depois que a gravação dá certo.
  Future<void> _gravar(List<Ups> nova) async {
    await _service.salvar(nova);
    if (mounted) setState(() => _lista = nova);
  }

  Future<void> _salvar(Ups ups) {
    final existe = _lista.any((u) => u.id == ups.id);
    return _gravar(existe
        ? _lista.map((u) => u.id == ups.id ? ups : u).toList()
        : [..._lista, ups]);
  }

  Future<void> _excluir(Ups ups) =>
      _gravar(_lista.where((u) => u.id != ups.id).toList());

  Future<void> _cadastrar() async {
    final novo = await Navigator.push<Ups>(
      context,
      MaterialPageRoute(builder: (_) => FormScreen(onSalvar: _salvar)),
    );
    if (novo == null || !mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('UPS salvo')),
    );
  }

  // Exporta apenas o que a busca e o filtro estão mostrando.
  Future<void> _exportar() async {
    final mensagens = ScaffoldMessenger.of(context);
    final lista = _visiveis;
    if (lista.isEmpty) {
      mensagens.showSnackBar(
        const SnackBar(content: Text('Não há UPS para exportar.')),
      );
      return;
    }

    setState(() => _exportando = true);
    try {
      await PdfService().exportar(lista);
      mensagens.showSnackBar(const SnackBar(content: Text('Relatório gerado')));
    } catch (_) {
      mensagens.showSnackBar(
        const SnackBar(content: Text('Não foi possível gerar o PDF.')),
      );
    } finally {
      if (mounted) setState(() => _exportando = false);
    }
  }

  void _abrir(Ups ups) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetalhesScreen(
          ups: ups,
          onSalvar: _salvar,
          onExcluir: _excluir,
        ),
      ),
    );
  }

  Widget _vazio(IconData icone, String titulo, String dica) {
    final cor = Theme.of(context).colorScheme.onSurfaceVariant;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, size: 56, color: cor),
          const SizedBox(height: 12),
          Text(titulo, style: Theme.of(context).textTheme.titleMedium),
          Text(dica, style: TextStyle(color: cor)),
        ],
      ),
    );
  }

  Widget _corpo() {
    if (_carregando) return const Center(child: CircularProgressIndicator());
    if (_erro) {
      return Center(
        child: FilledButton(
          onPressed: _carregar,
          child: const Text('Falha ao carregar. Tentar de novo'),
        ),
      );
    }
    if (_lista.isEmpty) {
      return _vazio(Icons.battery_unknown, 'Nenhum UPS cadastrado', 'Toque em Novo UPS para começar.');
    }
    final visiveis = _visiveis;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: const InputDecoration(
              labelText: 'Buscar por nome ou POP',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (v) => setState(() => _busca = v),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              for (final s in [null, ...StatusUps.values])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(
                      '${s?.rotulo ?? 'Todos'} '
                      '(${s == null ? _lista.length : _lista.where((u) => u.status == s).length})',
                    ),
                    selected: _filtro == s,
                    onSelected: (_) => setState(() => _filtro = s),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: visiveis.isEmpty
              ? _vazio(Icons.search_off, 'Nada encontrado', 'Ajuste a busca ou o filtro.')
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
                  itemCount: visiveis.length,
                  itemBuilder: (context, i) => UpsCard(
                    ups: visiveis[i],
                    onTap: () => _abrir(visiveis[i]),
                  ),
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Controle de UPS'),
        actions: [
          IconButton(
            tooltip: 'Exportar PDF',
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: _carregando || _erro || _exportando ? null : _exportar,
          ),
        ],
      ),
      // Sem o botão durante carga ou erro, para não sobrescrever dados salvos.
      floatingActionButton: _carregando || _erro
          ? null
          : FloatingActionButton.extended(
              onPressed: _cadastrar,
              icon: const Icon(Icons.add),
              label: const Text('Novo UPS'),
            ),
      body: _corpo(),
    );
  }
}

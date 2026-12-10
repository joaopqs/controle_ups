import 'manutencao.dart';

enum StatusUps {
  operando('Operando'),
  atencao('Atenção'),
  defeito('Com defeito');

  final String rotulo;
  const StatusUps(this.rotulo);
}

class Ups {
  final String id;
  final String nome;
  final String pop;
  final StatusUps status;
  final List<Manutencao> manutencoes;

  const Ups({
    required this.id,
    required this.nome,
    required this.pop,
    required this.status,
    this.manutencoes = const [],
  });
}

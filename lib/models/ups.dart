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

  Map<String, dynamic> toMap() => {
        'id': id,
        'nome': nome,
        'pop': pop,
        'status': status.name,
        'manutencoes': manutencoes.map((m) => m.toMap()).toList(),
      };

  factory Ups.fromMap(Map<String, dynamic> map) => Ups(
        id: map['id'] as String,
        nome: map['nome'] as String,
        pop: map['pop'] as String,
        status: StatusUps.values.byName(map['status'] as String),
        manutencoes: (map['manutencoes'] as List? ?? [])
            .map((m) => Manutencao.fromMap(m as Map<String, dynamic>))
            .toList(),
      );
}

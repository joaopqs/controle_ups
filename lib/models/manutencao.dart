class Manutencao {
  final String id;
  final DateTime data;
  final String descricao;

  const Manutencao({
    required this.id,
    required this.data,
    required this.descricao,
  });

  Map<String, dynamic> toMap() =>
      {'id': id, 'data': data.toIso8601String(), 'descricao': descricao};

  factory Manutencao.fromMap(Map<String, dynamic> map) => Manutencao(
        id: map['id'] as String,
        data: DateTime.parse(map['data'] as String),
        descricao: map['descricao'] as String,
      );
}

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/ups.dart';

/// Grava a lista de UPS como um texto JSON no armazenamento local.
class UpsService {
  static const _chave = 'lista_ups';
  final _prefs = SharedPreferencesAsync();

  Future<List<Ups>> carregar() async {
    final texto = await _prefs.getString(_chave);
    if (texto == null) return [];

    return (jsonDecode(texto) as List)
        .map((item) => Ups.fromMap(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> salvar(List<Ups> lista) => _prefs.setString(
        _chave,
        jsonEncode(lista.map((u) => u.toMap()).toList()),
      );
}

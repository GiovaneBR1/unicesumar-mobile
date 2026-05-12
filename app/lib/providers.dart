import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'models/filme_item.dart';

Future<List<FilmeItem>> carregarFilmes() async {
  final String jsonString = await rootBundle.loadString('assets/data/filmes.json');
  final List<dynamic> dados = jsonDecode(jsonString) as List<dynamic>;
  return dados.cast<Map<String, dynamic>>().map(FilmeItem.fromJson).toList(growable: false);
}

final filmesProvider = FutureProvider<List<FilmeItem>>((ref) async {
  return carregarFilmes();
});

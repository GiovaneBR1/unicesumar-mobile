  import 'package:flutter/material.dart';
import '../models/filme_item.dart';

class DetalhesFilmeTela extends StatelessWidget {
  const DetalhesFilmeTela({super.key, required this.filme});

  final FilmeItem filme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes do Filme'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            filme.titulo,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
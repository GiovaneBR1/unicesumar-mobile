import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../app_router.dart';
import '../providers.dart';
import 'package:flutter/material.dart';


import 'package:example_application/models/filme_item.dart';
import 'package:example_application/models/tema_item.dart'; 
import 'package:example_application/widgets/filmes_listview.dart';
import 'package:example_application/widgets/temas_gridview.dart';

const List<TemaItem> temas = <TemaItem>[
  TemaItem(nome: 'Ação', imageUrl: 'https://picsum.photos/seed/acao/500/350', cor: Color(0xFF264653)),
  TemaItem(nome: 'Comédia', imageUrl: 'https://picsum.photos/seed/comedia/500/350', cor: Color(0xFF2A9D8F)),
  TemaItem(nome: 'Drama', imageUrl: 'https://picsum.photos/seed/drama/500/350', cor: Color(0xFFE76F51)),
  TemaItem(nome: 'Ficção Científica', imageUrl: 'https://picsum.photos/seed/ficcao/500/350', cor: Color(0xFF1D3557)),
  TemaItem(nome: 'Suspense', imageUrl: 'https://picsum.photos/seed/suspense/500/350', cor: Color(0xFF6A4C93)),
  TemaItem(nome: 'Animação', imageUrl: 'https://picsum.photos/seed/animacao/500/350', cor: Color(0xFFF4A261)),
];

@RoutePage()
class TelaPrincipalScreen extends ConsumerWidget {
  const TelaPrincipalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filmesAsync = ref.watch(filmesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Movie App - Lista de Filmes'), centerTitle: true),
      body: filmesAsync.when(
        data: (filmes) => SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text('Temas', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              Expanded(flex: 1, child: TemasGridView(temas: temas)),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Text('Filmes em Destaque', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              Expanded(
                flex: 4,
                child: FilmesListView(
                  filmes: filmes,
                  onTap: (filme) {
                    context.pushRoute(DetalhesFilmeRoute(filme: filme));
                  },
                ),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Erro ao carregar filmes: $err')),
      ),
    );
  }
}

@RoutePage()
class DetalhesFilmeScreen extends StatelessWidget {
  final FilmeItem filme;

  const DetalhesFilmeScreen({super.key, required this.filme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes do Filme'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), 
          onPressed: () => context.router.maybePop() 
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(
                width: 320,
                height: 180,
                child: Image.network(
                  filme.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[300], alignment: Alignment.center, child: const Icon(Icons.broken_image)),
                ),
              ),
              const SizedBox(height: 16),
              Text(filme.titulo, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
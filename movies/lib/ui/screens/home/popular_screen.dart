import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies/providers.dart';
import 'package:movies/router/app_routes.dart';

@RoutePage(name: 'PopularRoute')
class PopularScreen extends ConsumerStatefulWidget {
  const PopularScreen({super.key});

  @override
  ConsumerState<PopularScreen> createState() => _PopularScreenState();
}

class _PopularScreenState extends ConsumerState<PopularScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        final viewModel = ref.read(movieViewModelProvider).value;
        
        if (viewModel != null && !viewModel.isLoadingMore) {
          // 1. Avisa a tela na mesma hora: "Começou a carregar, desenhe a bolinha!"
          setState(() {}); 

          viewModel.loadMorePopular().then((_) {
            // 2. Avisa a tela: "Terminou! Esconda a bolinha e mostre os filmes novos."
            if (mounted) setState(() {});
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final movieViewModelAsync = ref.watch(movieViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Todos os Populares')),
      body: movieViewModelAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => const Center(child: Text('Erro ao carregar')),
        data: (viewModel) {
          return ListView.builder(
            controller: _scrollController, // O controlador da paginação
            itemCount: viewModel.popularMovies.length + 1, // +1 pro ícone de loading no fim
            itemBuilder: (context, index) {
              
              // Se chegou no último item, mostra a bolinha rodando
              if (index == viewModel.popularMovies.length) {
                return viewModel.isLoadingMore
                    ? const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : const SizedBox.shrink();
              }

              final movie = viewModel.popularMovies[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: const Icon(Icons.movie, size: 40), // Ícone padrão pra não dar erro de imagem
                  title: Text(movie.title ?? 'Sem título'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                     // Vai para os detalhes do filme quando clica
                     context.router.push(MovieDetailRoute(movieId: movie.id!));
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
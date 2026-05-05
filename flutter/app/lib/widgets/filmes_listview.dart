import 'package:flutter/material.dart';
import 'detalhes_filme_tela.dart';
import '../models/filme_item.dart';

class FilmesListView extends StatelessWidget {
  const FilmesListView({super.key, required this.filmes});

  final List<FilmeItem> filmes;

  @override
  Widget build(BuildContext context) {
    // 'ListView(' virou 'ListView.builder(' (lazy loading)
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      //adicionado 'itemCount' para limitar o número de itens renderizados
      itemCount: filmes.length,
      //itemBuilder no lugar de children para construir os itens sob demanda
      itemBuilder: (BuildContext context, int index) {
        //acesso ao filme atual usando o índice
        final filme = filmes[index];
        //itemBuilder exige retornar um widget
        return Center(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Material(
              color: Colors.white,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: Colors.black12),
              ),
              child: InkWell(
                onTap: () {
                  Navigator.push( 
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetalhesFilmeTela(filme: filme),
                    ),
                  );
                },
                 child: SizedBox(
                  width: 220,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AspectRatio(
                        aspectRatio: 27 / 40,
                        child: Image.network(
                          filme.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: const Color(0xFFB0BEC5),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.broken_image_rounded,
                                color: Colors.white,
                                size: 40,
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          filme.titulo,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
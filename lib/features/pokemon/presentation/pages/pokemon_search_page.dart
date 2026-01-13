import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:poke_friendly/core/di/injection_container.dart';
import 'package:poke_friendly/features/pokemon/presentation/bloc/pokemon_search/pokemon_search_bloc.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/error_display.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/pokemon_card.dart';

/// Search page with debounced search functionality
class PokemonSearchPage extends StatefulWidget {
  const PokemonSearchPage({super.key});

  @override
  State<PokemonSearchPage> createState() => _PokemonSearchPageState();
}

class _PokemonSearchPageState extends State<PokemonSearchPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PokemonSearchBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Buscar Pokémon'),
        ),
        body: Column(
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: BlocBuilder<PokemonSearchBloc, PokemonSearchState>(
                builder: (context, state) {
                  return TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Digite o nome do Pokémon...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                context.read<PokemonSearchBloc>().add(
                                      ClearSearchEvent(),
                                    );
                              },
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      filled: true,
                    ),
                    onChanged: (query) {
                      setState(() {}); // Update suffix icon visibility
                      context.read<PokemonSearchBloc>().add(
                            SearchPokemonEvent(query: query),
                          );
                    },
                    autofocus: true,
                    textInputAction: TextInputAction.search,
                  );
                },
              ),
            ),

            // Search results
            Expanded(
              child: BlocBuilder<PokemonSearchBloc, PokemonSearchState>(
                builder: (context, state) {
                  if (state is PokemonSearchInitial) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search,
                            size: 80,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Digite para buscar um Pokémon',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is PokemonSearchLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (state is PokemonSearchEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.sentiment_dissatisfied,
                            size: 80,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Nenhum Pokémon encontrado',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Tente buscar por outro nome',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is PokemonSearchError) {
                    return ErrorDisplay(
                      message: state.message,
                      onRetry: () {
                        if (_searchController.text.isNotEmpty) {
                          context.read<PokemonSearchBloc>().add(
                                SearchPokemonEvent(
                                  query: _searchController.text,
                                ),
                              );
                        }
                      },
                    );
                  }

                  if (state is PokemonSearchLoaded) {
                    return ListView.builder(
                      itemCount: state.results.length,
                      itemBuilder: (context, index) {
                        final pokemon = state.results[index];
                        return PokemonCard(
                          pokemon: pokemon,
                          onTap: () => context.push('/pokemon/${pokemon.id}'),
                        );
                      },
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

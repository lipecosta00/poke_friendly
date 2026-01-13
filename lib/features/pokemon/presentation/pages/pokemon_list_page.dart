import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:poke_friendly/core/di/injection_container.dart';
import 'package:poke_friendly/features/pokemon/presentation/bloc/pokemon_list/pokemon_list_bloc.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/error_display.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/pokemon_card.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/skeleton_loader.dart';

/// Main page displaying list of Pokemon with infinite scroll
class PokemonListPage extends StatefulWidget {
  const PokemonListPage({super.key});

  @override
  State<PokemonListPage> createState() => _PokemonListPageState();
}

class _PokemonListPageState extends State<PokemonListPage> {
  final ScrollController _scrollController = ScrollController();
  late final PokemonListBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = getIt<PokemonListBloc>()..add(LoadPokemonListEvent());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _bloc.close();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      _bloc.add(LoadMorePokemonEvent());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 9 / 10);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pokédex'),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => context.push('/search'),
              tooltip: 'Buscar Pokémon',
            ),
          ],
        ),
        body: BlocBuilder<PokemonListBloc, PokemonListState>(
          builder: (context, state) {
            if (state is PokemonListLoading) {
              return const SkeletonLoader();
            }

            if (state is PokemonListError) {
              return ErrorDisplay(
                message: state.message,
                onRetry: () => context.read<PokemonListBloc>().add(
                      LoadPokemonListEvent(),
                    ),
              );
            }

            if (state is PokemonListLoaded) {
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<PokemonListBloc>().add(
                        RefreshPokemonListEvent(),
                      );
                  // Wait for refresh to complete
                  await Future<void>.delayed(const Duration(seconds: 1));
                },
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: state.hasReachedMax
                      ? state.pokemonList.length
                      : state.pokemonList.length + 1,
                  itemBuilder: (context, index) {
                    if (index >= state.pokemonList.length) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    final pokemon = state.pokemonList[index];
                    return PokemonCard(
                      key: ValueKey('pokemon-card-${pokemon.id}'),
                      pokemon: pokemon,
                      onTap: () => context.push('/pokemon/${pokemon.id}'),
                    );
                  },
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push('/favorites'),
          tooltip: 'Favoritos',
          child: const Icon(Icons.favorite),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:poke_friendly/core/di/injection_container.dart';
import 'package:poke_friendly/features/pokemon/presentation/bloc/favorites/favorites_bloc.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/error_display.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/pokemon_card.dart';

/// Page displaying user's favorite Pokemon
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<FavoritesBloc>()
        ..add(LoadFavoritesEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Favoritos'),
          actions: [
            BlocBuilder<FavoritesBloc, FavoritesState>(
              builder: (context, state) {
                if (state is FavoritesLoaded) {
                  return IconButton(
                    icon: const Icon(Icons.refresh),
                    onPressed: () => context.read<FavoritesBloc>().add(
                          RefreshFavoritesEvent(),
                        ),
                    tooltip: 'Atualizar',
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
        body: BlocBuilder<FavoritesBloc, FavoritesState>(
          builder: (context, state) {
            if (state is FavoritesLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is FavoritesEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 100,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Nenhum favorito ainda',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.grey[600],
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Adicione Pokémon aos favoritos para\nvê-los aqui',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[500],
                          ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: () => context.go('/'),
                      icon: const Icon(Icons.explore),
                      label: const Text('Explorar Pokémon'),
                    ),
                  ],
                ),
              );
            }

            if (state is FavoritesError) {
              return ErrorDisplay(
                message: state.message,
                onRetry: () => context.read<FavoritesBloc>().add(
                      LoadFavoritesEvent(),
                    ),
              );
            }

            if (state is FavoritesLoaded) {
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<FavoritesBloc>().add(
                        RefreshFavoritesEvent(),
                      );
                  await Future<void>.delayed(const Duration(seconds: 1));
                },
                child: ListView.builder(
                  itemCount: state.favorites.length,
                  itemBuilder: (context, index) {
                    final pokemon = state.favorites[index];
                    return PokemonCard(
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
      ),
    );
  }
}

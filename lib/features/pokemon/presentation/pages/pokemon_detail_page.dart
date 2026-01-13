import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poke_friendly/core/di/injection_container.dart';
import 'package:poke_friendly/core/theme/app_colors.dart';
import 'package:poke_friendly/core/utils/extensions.dart';
import 'package:poke_friendly/features/pokemon/presentation/bloc/pokemon_detail/pokemon_detail_bloc.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/error_display.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/favorite_button.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/pokemon_stat_bar.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/pokemon_type_chip.dart';

/// Detail page for a single Pokemon
class PokemonDetailPage extends StatelessWidget {
  final String pokemonId;

  const PokemonDetailPage({
    required this.pokemonId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PokemonDetailBloc>()
        ..add(LoadPokemonDetailEvent(idOrName: pokemonId)),
      child: Scaffold(
        body: BlocBuilder<PokemonDetailBloc, PokemonDetailState>(
          builder: (context, state) {
            if (state is PokemonDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is PokemonDetailError) {
              return ErrorDisplay(
                message: state.message,
                onRetry: () => context.read<PokemonDetailBloc>().add(
                      LoadPokemonDetailEvent(idOrName: pokemonId),
                    ),
              );
            }

            if (state is PokemonDetailLoaded) {
              final pokemon = state.pokemon;
              final primaryType = pokemon.types.first.name;
              final backgroundColor = AppColors.getTypeColor(primaryType);

              return CustomScrollView(
                slivers: [
                  // App Bar with Pokemon image
                  SliverAppBar(
                    expandedHeight: 300,
                    pinned: true,
                    backgroundColor: backgroundColor,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Hero(
                        tag: 'pokemon-${pokemon.id}',
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                backgroundColor,
                                backgroundColor.withValues(alpha: 0.8),
                              ],
                            ),
                          ),
                          child: Center(
                            child: CachedNetworkImage(
                              imageUrl: pokemon.imageUrl,
                              height: 200,
                              fit: BoxFit.contain,
                              placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              ),
                              errorWidget: (context, url, error) => const Icon(
                                Icons.catching_pokemon,
                                size: 100,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    actions: [
                      FavoriteButton(
                        isFavorite: state.isFavorite,
                        onPressed: () => context.read<PokemonDetailBloc>().add(
                              ToggleFavoriteEvent(),
                            ),
                      ),
                    ],
                  ),

                  // Content
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Pokemon ID and Name
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      pokemon.id.toPokemonId(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: Colors.grey[600],
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      pokemon.name.capitalizeWords(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Types
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: pokemon.types
                                  .map((type) => PokemonTypeChip(type: type))
                                  .toList(),
                            ),
                            const SizedBox(height: 24),

                            // Physical attributes
                            Row(
                              children: [
                                Expanded(
                                  child: _AttributeCard(
                                    label: 'Altura',
                                    value: '${(pokemon.height / 10).toStringAsFixed(1)} m',
                                    icon: Icons.height,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _AttributeCard(
                                    label: 'Peso',
                                    value: '${(pokemon.weight / 10).toStringAsFixed(1)} kg',
                                    icon: Icons.fitness_center,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),

                            // Abilities
                            Text(
                              'Habilidades',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: pokemon.abilities
                                  .map(
                                    (ability) => Chip(
                                      label: Text(ability.name.capitalizeWords()),
                                    ),
                                  )
                                  .toList(),
                            ),
                            const SizedBox(height: 24),

                            // Stats
                            Text(
                              'Estatísticas Base',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 12),
                            ...pokemon.stats.map(
                              (stat) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: PokemonStatBar(stat: stat),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _AttributeCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _AttributeCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Theme.of(context).primaryColor),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

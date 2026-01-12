import 'package:poke_friendly/features/pokemon/data/models/pokemon_model.dart';

/// Abstract interface for local data source (caching)
abstract class PokemonLocalDataSource {
  /// Get cached Pokemon list
  Future<List<PokemonModel>> getCachedPokemonList();

  /// Cache Pokemon list
  Future<void> cachePokemonList(List<PokemonModel> pokemonList);

  /// Get cached Pokemon detail by ID or name
  Future<PokemonModel> getCachedPokemonDetail(String idOrName);

  /// Cache Pokemon detail
  Future<void> cachePokemonDetail(PokemonModel pokemon);

  /// Add Pokemon to favorites
  Future<void> addFavorite(int pokemonId);

  /// Remove Pokemon from favorites
  Future<void> removeFavorite(int pokemonId);

  /// Get list of favorite Pokemon IDs
  Future<List<int>> getFavoriteIds();

  /// Check if Pokemon is favorited
  Future<bool> isFavorite(int pokemonId);
}

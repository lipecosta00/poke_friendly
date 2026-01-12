import 'package:dartz/dartz.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';

/// Abstract repository contract for Pokemon operations
/// Returns Either<Failure, Success> for explicit error handling
abstract class PokemonRepository {
  /// Get paginated list of Pokemon
  Future<Either<Failure, List<PokemonEntity>>> getPokemonList({
    required int limit,
    required int offset,
  });

  /// Get detailed information about a Pokemon by ID or name
  Future<Either<Failure, PokemonEntity>> getPokemonDetail({
    required String idOrName,
  });

  /// Search Pokemon by query string
  Future<Either<Failure, List<PokemonEntity>>> searchPokemon({
    required String query,
  });

  /// Add Pokemon to favorites
  Future<Either<Failure, void>> addFavorite({required int pokemonId});

  /// Remove Pokemon from favorites
  Future<Either<Failure, void>> removeFavorite({required int pokemonId});

  /// Get list of favorite Pokemon IDs
  Future<Either<Failure, List<int>>> getFavoriteIds();

  /// Get full details of favorite Pokemon
  Future<Either<Failure, List<PokemonEntity>>> getFavorites();

  /// Check if Pokemon is favorited
  Future<Either<Failure, bool>> isFavorite({required int pokemonId});
}

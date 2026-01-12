import 'package:poke_friendly/features/pokemon/data/models/pokemon_model.dart';

/// Abstract interface for remote data source
abstract class PokemonRemoteDataSource {
  /// Get paginated list of Pokemon from API
  Future<List<PokemonModel>> getPokemonList({
    required int limit,
    required int offset,
  });

  /// Get detailed Pokemon information by ID or name
  Future<PokemonModel> getPokemonDetail({required String idOrName});
}

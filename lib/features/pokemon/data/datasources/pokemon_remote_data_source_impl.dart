import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/exceptions.dart';
import 'package:poke_friendly/core/utils/constants.dart';
import 'package:poke_friendly/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_list_response_model.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_model.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_sprites_model.dart';

@LazySingleton(as: PokemonRemoteDataSource)
class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {

  PokemonRemoteDataSourceImpl(this.dio);
  
  final Dio dio;

  @override
  Future<List<PokemonModel>> getPokemonList({
    required int limit,
    required int offset,
  }) async {
    try {
      final response = await dio.get<Map<String, dynamic>>(
        ApiConstants.pokemonEndpoint,
        queryParameters: {'limit': limit, 'offset': offset},
      );

      if (response.statusCode == 200) {
        final listResponse = PokemonListResponseModel.fromJson(
          response.data!,
        );

        // OPTIMIZED: Extract ID from URL and use default sprite
        // This follows PokéAPI fair use policy: minimize requests!
        // Only fetch full details when user clicks on a Pokemon
        final allPokemon = <PokemonModel>[];

        for (final result in listResponse.results) {
          // Extract ID from URL: https://pokeapi.co/api/v2/pokemon/25/ -> 25
          final id = _extractIdFromUrl(result.url);

          // Create minimal model with default sprite (no extra request!)
          final minimalModel = PokemonModel(
            id: id,
            name: result.name,
            height: 0, // Will be loaded on detail view
            weight: 0, // Will be loaded on detail view
            sprites: PokemonSpritesModel(
              frontDefault:
                  'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png',
              other: null,
            ),
            types: [], // Will be loaded on detail view
            stats: [], // Will be loaded on detail view
            abilities: [], // Will be loaded on detail view
          );

          allPokemon.add(minimalModel);
        }

        return allPokemon;
      } else {
        throw ServerException('Failed to load Pokemon list');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        throw NetworkException('Connection timeout');
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException();
      } else if (e.response?.statusCode == 404) {
        throw NotFoundException('Pokemon list not found');
      } else {
        throw ServerException('Server error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<PokemonModel> getPokemonDetail({required String idOrName}) async {
    try {
      final response = await dio.get<Map<String, dynamic>>(
        '${ApiConstants.pokemonEndpoint}/$idOrName',
      );

      if (response.statusCode == 200) {
        return PokemonModel.fromJson(response.data!);
      } else {
        throw ServerException('Failed to load Pokemon detail');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        throw NetworkException('Connection timeout');
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException();
      } else if (e.response?.statusCode == 404) {
        throw NotFoundException('Pokemon not found: $idOrName');
      } else {
        throw ServerException('Server error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  /// Extracts Pokemon ID from PokéAPI URL
  /// Example: https://pokeapi.co/api/v2/pokemon/25/ -> 25
  /// Handles both formats: with and without trailing slash
  int _extractIdFromUrl(String url) {
    final uri = Uri.parse(url);
    final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    // Path segments after filtering: ['api', 'v2', 'pokemon', '25']
    // ID is always the last segment after 'pokemon'
    final idString = segments.last;
    return int.parse(idString);
  }
}

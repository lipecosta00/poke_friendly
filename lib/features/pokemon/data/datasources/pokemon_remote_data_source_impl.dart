import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/exceptions.dart';
import 'package:poke_friendly/core/utils/constants.dart';
import 'package:poke_friendly/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_list_response_model.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_model.dart';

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

        // PokéAPI returns only URLs in list endpoint
        // Fetch details in batches to avoid memory issues
        const batchSize = 5;
        final allPokemon = <PokemonModel>[];

        for (var i = 0; i < listResponse.results.length; i += batchSize) {
          final end = (i + batchSize < listResponse.results.length)
              ? i + batchSize
              : listResponse.results.length;
          final batch = listResponse.results.sublist(i, end);

          final batchFutures = batch.map((result) async {
            try {
              final detailResponse = await dio.get<Map<String, dynamic>>(
                result.url,
              );
              return PokemonModel.fromJson(
                detailResponse.data!,
              );
            } catch (e) {
              // If individual fetch fails, skip this Pokemon
              return null;
            }
          }).toList();

          final batchResults = await Future.wait(batchFutures);
          allPokemon.addAll(batchResults.whereType<PokemonModel>());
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
}

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/exceptions.dart';
import 'package:poke_friendly/core/utils/constants.dart';
import 'package:poke_friendly/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_list_response_model.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_model.dart';

@LazySingleton(as: PokemonRemoteDataSource)
class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  final Dio dio;

  PokemonRemoteDataSourceImpl(this.dio);

  @override
  Future<List<PokemonModel>> getPokemonList({
    required int limit,
    required int offset,
  }) async {
    try {
      final response = await dio.get(
        ApiConstants.pokemonEndpoint,
        queryParameters: {'limit': limit, 'offset': offset},
      );

      if (response.statusCode == 200) {
        final listResponse = PokemonListResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );

        // PokéAPI returns only URLs in list endpoint
        // We need to fetch details for each Pokemon
        final detailsFutures = listResponse.results.map((result) async {
          try {
            final detailResponse = await dio.get(result.url);
            return PokemonModel.fromJson(
              detailResponse.data as Map<String, dynamic>,
            );
          } catch (e) {
            // If individual fetch fails, skip this Pokemon
            return null;
          }
        }).toList();

        final pokemonList = await Future.wait(detailsFutures);

        // Filter out nulls (failed fetches)
        return pokemonList.whereType<PokemonModel>().toList();
      } else {
        throw ServerException('Failed to load Pokemon list');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        throw NetworkException('Connection timeout');
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException('No internet connection');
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
      final response = await dio.get(
        '${ApiConstants.pokemonEndpoint}/$idOrName',
      );

      if (response.statusCode == 200) {
        return PokemonModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException('Failed to load Pokemon detail');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        throw NetworkException('Connection timeout');
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException('No internet connection');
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

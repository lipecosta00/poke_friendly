import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/exceptions.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/core/network/network_info.dart';
import 'package:poke_friendly/features/pokemon/data/datasources/pokemon_local_data_source.dart';
import 'package:poke_friendly/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/repositories/pokemon_repository.dart';

/// Concrete implementation of Pokemon Repository
/// Orchestrates remote and local data sources
/// Converts exceptions to failures
/// Converts models to entities (Mapper pattern)
@LazySingleton(as: PokemonRepository)
class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonRemoteDataSource remoteDataSource;
  final PokemonLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  PokemonRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<PokemonEntity>>> getPokemonList({
    required int limit,
    required int offset,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final pokemonModels = await remoteDataSource.getPokemonList(
          limit: limit,
          offset: offset,
        );

        // Cache for offline access
        await localDataSource.cachePokemonList(pokemonModels);

        // Cache individual details too
        for (final model in pokemonModels) {
          await localDataSource.cachePokemonDetail(model);
        }

        // Convert models to entities
        return Right(pokemonModels.map((model) => model.toEntity()).toList());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      } on NotFoundException catch (e) {
        return Left(NotFoundFailure(e.message));
      }
    } else {
      // Offline: return cached data
      try {
        final cachedList = await localDataSource.getCachedPokemonList();
        return Right(cachedList.map((model) => model.toEntity()).toList());
      } on CacheException catch (e) {
        return Left(CacheFailure(e.message));
      }
    }
  }

  @override
  Future<Either<Failure, PokemonEntity>> getPokemonDetail({
    required String idOrName,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final pokemon = await remoteDataSource.getPokemonDetail(
          idOrName: idOrName,
        );
        await localDataSource.cachePokemonDetail(pokemon);
        return Right(pokemon.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      } on NotFoundException catch (e) {
        return Left(NotFoundFailure(e.message));
      }
    } else {
      try {
        final cached = await localDataSource.getCachedPokemonDetail(idOrName);
        return Right(cached.toEntity());
      } on CacheException catch (e) {
        return Left(CacheFailure(e.message));
      }
    }
  }

  @override
  Future<Either<Failure, List<PokemonEntity>>> searchPokemon({
    required String query,
  }) async {
    // PokéAPI doesn't have a search endpoint
    // Strategy: Try exact match first, then filter cached list
    try {
      // Try exact match
      final exactMatch = await getPokemonDetail(idOrName: query.toLowerCase());

      return exactMatch.fold((failure) async {
        // If exact match fails, filter cached list
        try {
          final cached = await localDataSource.getCachedPokemonList();
          final filtered = cached
              .where(
                (p) =>
                    p.name.toLowerCase().contains(query.toLowerCase()) ||
                    p.id.toString().contains(query),
              )
              .map((m) => m.toEntity())
              .toList();

          if (filtered.isEmpty) {
            return const Left(NotFoundFailure('Nenhum Pokémon encontrado'));
          }

          return Right(filtered);
        } on CacheException {
          return const Left(
            CacheFailure('Nenhum dado disponível para busca offline'),
          );
        }
      }, (pokemon) => Right([pokemon]));
    } catch (e) {
      return const Left(ServerFailure('Erro na busca'));
    }
  }

  @override
  Future<Either<Failure, void>> addFavorite({required int pokemonId}) async {
    try {
      await localDataSource.addFavorite(pokemonId);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> removeFavorite({required int pokemonId}) async {
    try {
      await localDataSource.removeFavorite(pokemonId);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<int>>> getFavoriteIds() async {
    try {
      final ids = await localDataSource.getFavoriteIds();
      return Right(ids);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<PokemonEntity>>> getFavorites() async {
    try {
      final favoriteIds = await localDataSource.getFavoriteIds();

      if (favoriteIds.isEmpty) {
        return const Right([]);
      }

      final pokemonList = <PokemonEntity>[];

      for (final id in favoriteIds) {
        try {
          // Try to get from cache first
          final cached = await localDataSource.getCachedPokemonDetail(
            id.toString(),
          );
          pokemonList.add(cached.toEntity());
        } catch (e) {
          // If not cached, try to fetch from API if online
          if (await networkInfo.isConnected) {
            try {
              final pokemon = await remoteDataSource.getPokemonDetail(
                idOrName: id.toString(),
              );
              await localDataSource.cachePokemonDetail(pokemon);
              pokemonList.add(pokemon.toEntity());
            } catch (_) {
              // Skip this Pokemon if fetch fails
              continue;
            }
          }
        }
      }

      return Right(pokemonList);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> isFavorite({required int pokemonId}) async {
    try {
      final isFav = await localDataSource.isFavorite(pokemonId);
      return Right(isFav);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}

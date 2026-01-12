import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/core/usecases/usecase.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/repositories/pokemon_repository.dart';

@lazySingleton
class GetPokemonList
    implements UseCase<List<PokemonEntity>, GetPokemonListParams> {
  final PokemonRepository repository;

  GetPokemonList(this.repository);

  @override
  Future<Either<Failure, List<PokemonEntity>>> call(
    GetPokemonListParams params,
  ) async {
    return await repository.getPokemonList(
      limit: params.limit,
      offset: params.offset,
    );
  }
}

class GetPokemonListParams extends Equatable {
  final int limit;
  final int offset;

  const GetPokemonListParams({required this.limit, required this.offset});

  @override
  List<Object?> get props => [limit, offset];
}

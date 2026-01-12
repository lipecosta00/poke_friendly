import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/core/usecases/usecase.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/repositories/pokemon_repository.dart';

@lazySingleton
class GetPokemonDetail
    implements UseCase<PokemonEntity, GetPokemonDetailParams> {
  final PokemonRepository repository;

  GetPokemonDetail(this.repository);

  @override
  Future<Either<Failure, PokemonEntity>> call(
    GetPokemonDetailParams params,
  ) async {
    return await repository.getPokemonDetail(idOrName: params.idOrName);
  }
}

class GetPokemonDetailParams extends Equatable {
  final String idOrName;

  const GetPokemonDetailParams({required this.idOrName});

  @override
  List<Object?> get props => [idOrName];
}

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/core/usecases/usecase.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/repositories/pokemon_repository.dart';

@lazySingleton
class SearchPokemon
    implements UseCase<List<PokemonEntity>, SearchPokemonParams> {
  final PokemonRepository repository;

  SearchPokemon(this.repository);

  @override
  Future<Either<Failure, List<PokemonEntity>>> call(
    SearchPokemonParams params,
  ) async {
    return await repository.searchPokemon(query: params.query);
  }
}

class SearchPokemonParams extends Equatable {
  final String query;

  const SearchPokemonParams({required this.query});

  @override
  List<Object?> get props => [query];
}

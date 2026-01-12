import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/core/usecases/usecase.dart';
import 'package:poke_friendly/features/pokemon/domain/repositories/pokemon_repository.dart';

@lazySingleton
class CheckFavorite implements UseCase<bool, CheckFavoriteParams> {
  final PokemonRepository repository;

  CheckFavorite(this.repository);

  @override
  Future<Either<Failure, bool>> call(CheckFavoriteParams params) async {
    return await repository.isFavorite(pokemonId: params.pokemonId);
  }
}

class CheckFavoriteParams extends Equatable {
  final int pokemonId;

  const CheckFavoriteParams({required this.pokemonId});

  @override
  List<Object?> get props => [pokemonId];
}

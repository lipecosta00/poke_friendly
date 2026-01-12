import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/core/usecases/usecase.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/repositories/pokemon_repository.dart';

@lazySingleton
class GetFavorites implements UseCase<List<PokemonEntity>, NoParams> {
  final PokemonRepository repository;

  GetFavorites(this.repository);

  @override
  Future<Either<Failure, List<PokemonEntity>>> call(NoParams params) async {
    return await repository.getFavorites();
  }
}

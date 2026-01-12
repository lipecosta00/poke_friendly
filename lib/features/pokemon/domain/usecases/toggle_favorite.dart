import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/core/usecases/usecase.dart';
import 'package:poke_friendly/features/pokemon/domain/repositories/pokemon_repository.dart';

@lazySingleton
class ToggleFavorite implements UseCase<void, ToggleFavoriteParams> {
  final PokemonRepository repository;

  ToggleFavorite(this.repository);

  @override
  Future<Either<Failure, void>> call(ToggleFavoriteParams params) async {
    // Check if Pokemon is already favorited
    final isFavoriteResult = await repository.isFavorite(
      pokemonId: params.pokemonId,
    );

    return isFavoriteResult.fold((failure) => Left(failure), (
      isFavorite,
    ) async {
      if (isFavorite) {
        // Remove from favorites
        return await repository.removeFavorite(pokemonId: params.pokemonId);
      } else {
        // Add to favorites
        return await repository.addFavorite(pokemonId: params.pokemonId);
      }
    });
  }
}

class ToggleFavoriteParams extends Equatable {
  final int pokemonId;

  const ToggleFavoriteParams({required this.pokemonId});

  @override
  List<Object?> get props => [pokemonId];
}

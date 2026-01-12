import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/check_favorite.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/get_pokemon_detail.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/toggle_favorite.dart';

part 'pokemon_detail_event.dart';
part 'pokemon_detail_state.dart';

/// BLoC for managing Pokemon detail screen
@injectable
class PokemonDetailBloc extends Bloc<PokemonDetailEvent, PokemonDetailState> {
  final GetPokemonDetail getPokemonDetail;
  final ToggleFavorite toggleFavorite;
  final CheckFavorite checkFavorite;

  PokemonDetailBloc({
    required this.getPokemonDetail,
    required this.toggleFavorite,
    required this.checkFavorite,
  }) : super(PokemonDetailInitial()) {
    on<LoadPokemonDetailEvent>(_onLoadPokemonDetail);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  Future<void> _onLoadPokemonDetail(
    LoadPokemonDetailEvent event,
    Emitter<PokemonDetailState> emit,
  ) async {
    emit(PokemonDetailLoading());

    final result = await getPokemonDetail(
      GetPokemonDetailParams(idOrName: event.idOrName),
    );

    await result.fold(
      (failure) async => emit(PokemonDetailError(message: failure.message)),
      (pokemon) async {
        // Check if Pokemon is favorited
        final isFavResult = await checkFavorite(
          CheckFavoriteParams(pokemonId: pokemon.id),
        );

        final isFav = isFavResult.fold(
          (failure) => false,
          (isFavorite) => isFavorite,
        );

        emit(PokemonDetailLoaded(pokemon: pokemon, isFavorite: isFav));
      },
    );
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<PokemonDetailState> emit,
  ) async {
    final currentState = state;

    if (currentState is PokemonDetailLoaded) {
      final result = await toggleFavorite(
        ToggleFavoriteParams(pokemonId: currentState.pokemon.id),
      );

      result.fold(
        (failure) {
          // Could emit error state or show snackbar
          // For now, keep current state
        },
        (_) {
          // Toggle favorite status
          emit(currentState.copyWith(isFavorite: !currentState.isFavorite));
        },
      );
    }
  }
}

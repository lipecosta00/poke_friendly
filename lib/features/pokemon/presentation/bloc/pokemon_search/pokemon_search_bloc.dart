import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/utils/constants.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/search_pokemon.dart';
import 'package:rxdart/rxdart.dart';

part 'pokemon_search_event.dart';
part 'pokemon_search_state.dart';

/// BLoC for managing Pokemon search with debounce
@injectable
class PokemonSearchBloc extends Bloc<PokemonSearchEvent, PokemonSearchState> {
  final SearchPokemon searchPokemon;

  PokemonSearchBloc({required this.searchPokemon})
    : super(PokemonSearchInitial()) {
    on<SearchPokemonEvent>(
      _onSearchPokemon,
      transformer: _debounceTransformer(
        Duration(milliseconds: DebounceConstants.searchDebounceMs),
      ),
    );
    on<ClearSearchEvent>(_onClearSearch);
  }

  /// Debounce transformer to prevent API spam
  EventTransformer<T> _debounceTransformer<T>(Duration duration) {
    return (events, mapper) => events.debounceTime(duration).flatMap(mapper);
  }

  Future<void> _onSearchPokemon(
    SearchPokemonEvent event,
    Emitter<PokemonSearchState> emit,
  ) async {
    if (event.query.trim().isEmpty) {
      emit(PokemonSearchInitial());
      return;
    }

    emit(PokemonSearchLoading());

    final result = await searchPokemon(
      SearchPokemonParams(query: event.query.trim()),
    );

    result.fold(
      (failure) => emit(PokemonSearchError(message: failure.message)),
      (results) {
        if (results.isEmpty) {
          emit(const PokemonSearchEmpty());
        } else {
          emit(PokemonSearchLoaded(results: results));
        }
      },
    );
  }

  Future<void> _onClearSearch(
    ClearSearchEvent event,
    Emitter<PokemonSearchState> emit,
  ) async {
    emit(PokemonSearchInitial());
  }
}

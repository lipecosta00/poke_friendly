part of 'pokemon_search_bloc.dart';

/// States for Pokemon Search BLoC
abstract class PokemonSearchState extends Equatable {
  const PokemonSearchState();

  @override
  List<Object> get props => [];
}

/// Initial state (no search performed)
class PokemonSearchInitial extends PokemonSearchState {}

/// Loading state (searching)
class PokemonSearchLoading extends PokemonSearchState {}

/// Loaded state (with search results)
class PokemonSearchLoaded extends PokemonSearchState {
  final List<PokemonEntity> results;

  const PokemonSearchLoaded({required this.results});

  @override
  List<Object> get props => [results];
}

/// Empty state (no results found)
class PokemonSearchEmpty extends PokemonSearchState {
  const PokemonSearchEmpty();
}

/// Error state
class PokemonSearchError extends PokemonSearchState {
  final String message;

  const PokemonSearchError({required this.message});

  @override
  List<Object> get props => [message];
}

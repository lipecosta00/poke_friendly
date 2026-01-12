part of 'pokemon_search_bloc.dart';

/// Events for Pokemon Search BLoC
abstract class PokemonSearchEvent extends Equatable {
  const PokemonSearchEvent();

  @override
  List<Object> get props => [];
}

/// Event to search Pokemon by query
class SearchPokemonEvent extends PokemonSearchEvent {
  final String query;

  const SearchPokemonEvent({required this.query});

  @override
  List<Object> get props => [query];
}

/// Event to clear search
class ClearSearchEvent extends PokemonSearchEvent {}

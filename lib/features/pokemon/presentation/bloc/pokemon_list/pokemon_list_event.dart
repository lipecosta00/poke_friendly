part of 'pokemon_list_bloc.dart';

/// Events for Pokemon List BLoC
abstract class PokemonListEvent extends Equatable {
  const PokemonListEvent();

  @override
  List<Object> get props => [];
}

/// Event to load initial Pokemon list
class LoadPokemonListEvent extends PokemonListEvent {}

/// Event to load more Pokemon (pagination)
class LoadMorePokemonEvent extends PokemonListEvent {}

/// Event to refresh Pokemon list (pull to refresh)
class RefreshPokemonListEvent extends PokemonListEvent {}

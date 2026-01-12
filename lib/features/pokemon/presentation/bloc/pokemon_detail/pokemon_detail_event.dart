part of 'pokemon_detail_bloc.dart';

/// Events for Pokemon Detail BLoC
abstract class PokemonDetailEvent extends Equatable {
  const PokemonDetailEvent();

  @override
  List<Object> get props => [];
}

/// Event to load Pokemon detail
class LoadPokemonDetailEvent extends PokemonDetailEvent {
  final String idOrName;

  const LoadPokemonDetailEvent({required this.idOrName});

  @override
  List<Object> get props => [idOrName];
}

/// Event to toggle favorite status
class ToggleFavoriteEvent extends PokemonDetailEvent {}

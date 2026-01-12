part of 'pokemon_detail_bloc.dart';

/// States for Pokemon Detail BLoC
abstract class PokemonDetailState extends Equatable {
  const PokemonDetailState();

  @override
  List<Object> get props => [];
}

/// Initial state
class PokemonDetailInitial extends PokemonDetailState {}

/// Loading state
class PokemonDetailLoading extends PokemonDetailState {}

/// Loaded state (with Pokemon data)
class PokemonDetailLoaded extends PokemonDetailState {
  final PokemonEntity pokemon;
  final bool isFavorite;

  const PokemonDetailLoaded({required this.pokemon, required this.isFavorite});

  PokemonDetailLoaded copyWith({PokemonEntity? pokemon, bool? isFavorite}) {
    return PokemonDetailLoaded(
      pokemon: pokemon ?? this.pokemon,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object> get props => [pokemon, isFavorite];
}

/// Error state
class PokemonDetailError extends PokemonDetailState {
  final String message;

  const PokemonDetailError({required this.message});

  @override
  List<Object> get props => [message];
}

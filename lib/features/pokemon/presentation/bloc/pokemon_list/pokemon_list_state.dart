part of 'pokemon_list_bloc.dart';

/// States for Pokemon List BLoC
abstract class PokemonListState extends Equatable {
  const PokemonListState();

  @override
  List<Object> get props => [];
}

/// Initial state
class PokemonListInitial extends PokemonListState {}

/// Loading state (initial load)
class PokemonListLoading extends PokemonListState {}

/// Loaded state (with data)
class PokemonListLoaded extends PokemonListState {
  final List<PokemonEntity> pokemonList;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const PokemonListLoaded({
    required this.pokemonList,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  PokemonListLoaded copyWith({
    List<PokemonEntity>? pokemonList,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return PokemonListLoaded(
      pokemonList: pokemonList ?? this.pokemonList,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object> get props => [pokemonList, hasReachedMax, isLoadingMore];
}

/// Error state
class PokemonListError extends PokemonListState {
  final String message;

  const PokemonListError({required this.message});

  @override
  List<Object> get props => [message];
}

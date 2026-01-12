part of 'favorites_bloc.dart';

/// States for Favorites BLoC
abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object> get props => [];
}

/// Initial state
class FavoritesInitial extends FavoritesState {}

/// Loading state
class FavoritesLoading extends FavoritesState {}

/// Loaded state (with favorites list)
class FavoritesLoaded extends FavoritesState {
  final List<PokemonEntity> favorites;

  const FavoritesLoaded({required this.favorites});

  @override
  List<Object> get props => [favorites];
}

/// Empty state (no favorites)
class FavoritesEmpty extends FavoritesState {
  const FavoritesEmpty();
}

/// Error state
class FavoritesError extends FavoritesState {
  final String message;

  const FavoritesError({required this.message});

  @override
  List<Object> get props => [message];
}

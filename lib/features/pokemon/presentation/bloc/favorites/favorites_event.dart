part of 'favorites_bloc.dart';

/// Events for Favorites BLoC
abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object> get props => [];
}

/// Event to load favorites list
class LoadFavoritesEvent extends FavoritesEvent {}

/// Event to refresh favorites list
class RefreshFavoritesEvent extends FavoritesEvent {}

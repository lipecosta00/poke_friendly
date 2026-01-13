import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/usecases/usecase.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/get_favorites.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';

/// BLoC for managing favorites list
@injectable
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {

  FavoritesBloc({required this.getFavorites}) : super(FavoritesInitial()) {
    on<LoadFavoritesEvent>(_onLoadFavorites);
    on<RefreshFavoritesEvent>(_onRefreshFavorites);
  }
  
  final GetFavorites getFavorites;

  Future<void> _onLoadFavorites(
    LoadFavoritesEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(FavoritesLoading());

    final result = await getFavorites(const NoParams());

    result.fold((failure) => emit(FavoritesError(message: failure.message)), (
      favorites,
    ) {
      if (favorites.isEmpty) {
        emit(const FavoritesEmpty());
      } else {
        emit(FavoritesLoaded(favorites: favorites));
      }
    });
  }

  Future<void> _onRefreshFavorites(
    RefreshFavoritesEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    final result = await getFavorites(const NoParams());

    result.fold((failure) => emit(FavoritesError(message: failure.message)), (
      favorites,
    ) {
      if (favorites.isEmpty) {
        emit(const FavoritesEmpty());
      } else {
        emit(FavoritesLoaded(favorites: favorites));
      }
    });
  }
}

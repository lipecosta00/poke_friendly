import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/utils/constants.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/get_pokemon_list.dart';

part 'pokemon_list_event.dart';
part 'pokemon_list_state.dart';

/// BLoC for managing Pokemon list with pagination
@injectable
class PokemonListBloc extends Bloc<PokemonListEvent, PokemonListState> {
  final GetPokemonList getPokemonList;

  int _currentOffset = 0;
  final List<PokemonEntity> _allPokemon = [];

  PokemonListBloc({required this.getPokemonList})
    : super(PokemonListInitial()) {
    on<LoadPokemonListEvent>(_onLoadPokemonList);
    on<LoadMorePokemonEvent>(_onLoadMorePokemon);
    on<RefreshPokemonListEvent>(_onRefreshPokemonList);
  }

  Future<void> _onLoadPokemonList(
    LoadPokemonListEvent event,
    Emitter<PokemonListState> emit,
  ) async {
    emit(PokemonListLoading());

    _currentOffset = 0;
    _allPokemon.clear();

    final result = await getPokemonList(
      GetPokemonListParams(
        limit: PaginationConstants.pageSize,
        offset: _currentOffset,
      ),
    );

    result.fold((failure) => emit(PokemonListError(message: failure.message)), (
      pokemonList,
    ) {
      _allPokemon.addAll(pokemonList);
      _currentOffset += PaginationConstants.pageSize;

      emit(
        PokemonListLoaded(
          pokemonList: List.from(_allPokemon),
          hasReachedMax: pokemonList.length < PaginationConstants.pageSize,
        ),
      );
    });
  }

  Future<void> _onLoadMorePokemon(
    LoadMorePokemonEvent event,
    Emitter<PokemonListState> emit,
  ) async {
    final currentState = state;

    if (currentState is PokemonListLoaded && !currentState.hasReachedMax) {
      emit(currentState.copyWith(isLoadingMore: true));

      final result = await getPokemonList(
        GetPokemonListParams(
          limit: PaginationConstants.pageSize,
          offset: _currentOffset,
        ),
      );

      result.fold(
        (failure) {
          // Keep current state but stop loading
          emit(currentState.copyWith(isLoadingMore: false));
        },
        (pokemonList) {
          _allPokemon.addAll(pokemonList);
          _currentOffset += PaginationConstants.pageSize;

          emit(
            PokemonListLoaded(
              pokemonList: List.from(_allPokemon),
              hasReachedMax: pokemonList.length < PaginationConstants.pageSize,
              isLoadingMore: false,
            ),
          );
        },
      );
    }
  }

  Future<void> _onRefreshPokemonList(
    RefreshPokemonListEvent event,
    Emitter<PokemonListState> emit,
  ) async {
    // Reset and reload
    _currentOffset = 0;
    _allPokemon.clear();

    final result = await getPokemonList(
      GetPokemonListParams(
        limit: PaginationConstants.pageSize,
        offset: _currentOffset,
      ),
    );

    result.fold((failure) => emit(PokemonListError(message: failure.message)), (
      pokemonList,
    ) {
      _allPokemon.addAll(pokemonList);
      _currentOffset += PaginationConstants.pageSize;

      emit(
        PokemonListLoaded(
          pokemonList: List.from(_allPokemon),
          hasReachedMax: pokemonList.length < PaginationConstants.pageSize,
        ),
      );
    });
  }
}

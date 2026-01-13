import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/get_pokemon_list.dart';
import 'package:poke_friendly/features/pokemon/presentation/bloc/pokemon_list/pokemon_list_bloc.dart';

import '../../../../fixtures/pokemon_fixture.dart';

class MockGetPokemonList extends Mock implements GetPokemonList {}

void main() {
  late PokemonListBloc bloc;
  late MockGetPokemonList mockGetPokemonList;

  setUp(() {
    mockGetPokemonList = MockGetPokemonList();
    bloc = PokemonListBloc(getPokemonList: mockGetPokemonList);
  });

  setUpAll(() {
    registerFallbackValue(const GetPokemonListParams(limit: 10, offset: 0));
  });

  group('PokemonListBloc', () {
    final testPokemonList = PokemonFixture.pokemonList;

    test('initial state should be PokemonListInitial', () {
      expect(bloc.state, equals(PokemonListInitial()));
    });

    blocTest<PokemonListBloc, PokemonListState>(
      'should emit [Loading, Loaded] when LoadPokemonListEvent is added',
      build: () {
        when(() => mockGetPokemonList(any()))
            .thenAnswer((_) async => Right(testPokemonList));
        return bloc;
      },
      act: (bloc) => bloc.add(LoadPokemonListEvent()),
      expect: () => [
        PokemonListLoading(),
        PokemonListLoaded(
          pokemonList: testPokemonList,
          hasReachedMax: false,
          isLoadingMore: false,
        ),
      ],
      verify: (_) {
        verify(() => mockGetPokemonList(any())).called(1);
      },
    );

    blocTest<PokemonListBloc, PokemonListState>(
      'should emit [Loading, Error] when getting data fails',
      build: () {
        when(() => mockGetPokemonList(any())).thenAnswer(
          (_) async => const Left(ServerFailure('Server error')),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(LoadPokemonListEvent()),
      expect: () => [
        PokemonListLoading(),
        const PokemonListError(message: 'Server error'),
      ],
    );

    blocTest<PokemonListBloc, PokemonListState>(
      'should emit correct state when LoadMorePokemonEvent is added',
      build: () {
        when(() => mockGetPokemonList(any()))
            .thenAnswer((_) async => Right(testPokemonList));
        return bloc;
      },
      seed: () => PokemonListLoaded(
        pokemonList: testPokemonList,
        hasReachedMax: false,
        isLoadingMore: false,
      ),
      act: (bloc) => bloc.add(LoadMorePokemonEvent()),
      expect: () => [
        PokemonListLoaded(
          pokemonList: testPokemonList,
          hasReachedMax: false,
          isLoadingMore: true,
        ),
        PokemonListLoaded(
          pokemonList: [...testPokemonList, ...testPokemonList],
          hasReachedMax: false,
          isLoadingMore: false,
        ),
      ],
    );

    blocTest<PokemonListBloc, PokemonListState>(
      'should set hasReachedMax to true when less than 10 items are returned',
      build: () {
        when(() => mockGetPokemonList(any()))
            .thenAnswer((_) async => Right([testPokemonList.first]));
        return bloc;
      },
      act: (bloc) => bloc.add(LoadPokemonListEvent()),
      expect: () => [
        PokemonListLoading(),
        PokemonListLoaded(
          pokemonList: [testPokemonList.first],
          hasReachedMax: true,
          isLoadingMore: false,
        ),
      ],
    );

    blocTest<PokemonListBloc, PokemonListState>(
      'should emit new list when RefreshPokemonListEvent is added',
      build: () {
        when(() => mockGetPokemonList(any()))
            .thenAnswer((_) async => Right(testPokemonList));
        return bloc;
      },
      seed: () => PokemonListLoaded(
        pokemonList: testPokemonList,
        hasReachedMax: false,
        isLoadingMore: false,
      ),
      act: (bloc) => bloc.add(RefreshPokemonListEvent()),
      expect: () => [
        PokemonListLoading(),
        PokemonListLoaded(
          pokemonList: testPokemonList,
          hasReachedMax: false,
          isLoadingMore: false,
        ),
      ],
    );

    blocTest<PokemonListBloc, PokemonListState>(
      'should not load more when hasReachedMax is true',
      build: () => bloc,
      seed: () => PokemonListLoaded(
        pokemonList: testPokemonList,
        hasReachedMax: true,
        isLoadingMore: false,
      ),
      act: (bloc) => bloc.add(LoadMorePokemonEvent()),
      expect: () => [],
      verify: (_) {
        verifyNever(() => mockGetPokemonList(any()));
      },
    );

    blocTest<PokemonListBloc, PokemonListState>(
      'should handle NetworkFailure with appropriate message',
      build: () {
        when(() => mockGetPokemonList(any())).thenAnswer(
          (_) async => const Left(NetworkFailure('No internet connection')),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(LoadPokemonListEvent()),
      expect: () => [
        PokemonListLoading(),
        const PokemonListError(message: 'No internet connection'),
      ],
    );
  });
}

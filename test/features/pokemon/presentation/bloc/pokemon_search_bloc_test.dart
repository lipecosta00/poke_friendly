import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/search_pokemon.dart';
import 'package:poke_friendly/features/pokemon/presentation/bloc/pokemon_search/pokemon_search_bloc.dart';

import '../../../../fixtures/pokemon_fixture.dart';

class MockSearchPokemon extends Mock implements SearchPokemon {}

void main() {
  late PokemonSearchBloc bloc;
  late MockSearchPokemon mockSearchPokemon;

  setUp(() {
    mockSearchPokemon = MockSearchPokemon();
    bloc = PokemonSearchBloc(searchPokemon: mockSearchPokemon);
  });

  setUpAll(() {
    registerFallbackValue(const SearchPokemonParams(query: ''));
  });

  group('PokemonSearchBloc', () {
    final testPokemonList = PokemonFixture.pokemonList;
    const testQuery = 'pikachu';

    test('initial state should be PokemonSearchInitial', () {
      expect(bloc.state, equals(PokemonSearchInitial()));
    });

    blocTest<PokemonSearchBloc, PokemonSearchState>(
      'should emit [Loading, Loaded] when SearchPokemonEvent is added',
      build: () {
        when(() => mockSearchPokemon(any()))
            .thenAnswer((_) async => Right(testPokemonList));
        return bloc;
      },
      act: (bloc) => bloc.add(const SearchPokemonEvent(query: testQuery)),
      wait: const Duration(milliseconds: 600), // Wait for debounce
      expect: () => [
        PokemonSearchLoading(),
        PokemonSearchLoaded(results: testPokemonList),
      ],
      verify: (_) {
        verify(() => mockSearchPokemon(any())).called(1);
      },
    );

    blocTest<PokemonSearchBloc, PokemonSearchState>(
      'should emit [Loading, Empty] when search returns empty list',
      build: () {
        when(() => mockSearchPokemon(any()))
            .thenAnswer((_) async => const Right([]));
        return bloc;
      },
      act: (bloc) => bloc.add(const SearchPokemonEvent(query: testQuery)),
      wait: const Duration(milliseconds: 600),
      expect: () => [
        PokemonSearchLoading(),
        PokemonSearchEmpty(),
      ],
    );

    blocTest<PokemonSearchBloc, PokemonSearchState>(
      'should emit [Loading, Error] when search fails',
      build: () {
        when(() => mockSearchPokemon(any())).thenAnswer(
          (_) async => const Left(ServerFailure('Search failed')),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(const SearchPokemonEvent(query: testQuery)),
      wait: const Duration(milliseconds: 600),
      expect: () => [
        PokemonSearchLoading(),
        const PokemonSearchError(message: 'Search failed'),
      ],
    );

    blocTest<PokemonSearchBloc, PokemonSearchState>(
      'should emit Initial when ClearSearchEvent is added',
      build: () => bloc,
      seed: () => PokemonSearchLoaded(results: testPokemonList),
      act: (bloc) => bloc.add(ClearSearchEvent()),
      expect: () => [
        PokemonSearchInitial(),
      ],
    );

    blocTest<PokemonSearchBloc, PokemonSearchState>(
      'should not search when query is empty',
      build: () => bloc,
      act: (bloc) => bloc.add(const SearchPokemonEvent(query: '')),
      wait: const Duration(milliseconds: 600),
      expect: () => [
        PokemonSearchInitial(),
      ],
      verify: (_) {
        verifyNever(() => mockSearchPokemon(any()));
      },
    );

    blocTest<PokemonSearchBloc, PokemonSearchState>(
      'should debounce multiple rapid search events',
      build: () {
        when(() => mockSearchPokemon(any()))
            .thenAnswer((_) async => Right(testPokemonList));
        return bloc;
      },
      act: (bloc) async {
        bloc.add(const SearchPokemonEvent(query: 'p'));
        await Future<void>.delayed(const Duration(milliseconds: 100));
        bloc.add(const SearchPokemonEvent(query: 'pi'));
        await Future<void>.delayed(const Duration(milliseconds: 100));
        bloc.add(const SearchPokemonEvent(query: 'pik'));
      },
      wait: const Duration(milliseconds: 800),
      expect: () => [
        PokemonSearchLoading(),
        PokemonSearchLoaded(results: testPokemonList),
      ],
      verify: (_) {
        // Should only call once due to debounce
        verify(() => mockSearchPokemon(any())).called(1);
      },
    );

    blocTest<PokemonSearchBloc, PokemonSearchState>(
      'should handle NotFoundFailure',
      build: () {
        when(() => mockSearchPokemon(any())).thenAnswer(
          (_) async => const Left(NotFoundFailure('Pokemon not found')),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(const SearchPokemonEvent(query: 'unknown')),
      wait: const Duration(milliseconds: 600),
      expect: () => [
        PokemonSearchLoading(),
        const PokemonSearchError(message: 'Pokemon not found'),
      ],
    );
  });
}

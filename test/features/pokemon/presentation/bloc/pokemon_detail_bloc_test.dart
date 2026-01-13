import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/check_favorite.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/get_pokemon_detail.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/toggle_favorite.dart';
import 'package:poke_friendly/features/pokemon/presentation/bloc/pokemon_detail/pokemon_detail_bloc.dart';

import '../../../../fixtures/pokemon_fixture.dart';

class MockGetPokemonDetail extends Mock implements GetPokemonDetail {}

class MockToggleFavorite extends Mock implements ToggleFavorite {}

class MockCheckFavorite extends Mock implements CheckFavorite {}

void main() {
  late PokemonDetailBloc bloc;
  late MockGetPokemonDetail mockGetPokemonDetail;
  late MockToggleFavorite mockToggleFavorite;
  late MockCheckFavorite mockCheckFavorite;

  setUp(() {
    mockGetPokemonDetail = MockGetPokemonDetail();
    mockToggleFavorite = MockToggleFavorite();
    mockCheckFavorite = MockCheckFavorite();
    bloc = PokemonDetailBloc(
      getPokemonDetail: mockGetPokemonDetail,
      toggleFavorite: mockToggleFavorite,
      checkFavorite: mockCheckFavorite,
    );
  });

  setUpAll(() {
    registerFallbackValue(const GetPokemonDetailParams(idOrName: '1'));
    registerFallbackValue(const ToggleFavoriteParams(pokemonId: 1));
    registerFallbackValue(const CheckFavoriteParams(pokemonId: 1));
  });

  group('PokemonDetailBloc', () {
    final testPokemon = PokemonFixture.pikachu;
    const testIdOrName = '25';

    test('initial state should be PokemonDetailInitial', () {
      expect(bloc.state, equals(PokemonDetailInitial()));
    });

    blocTest<PokemonDetailBloc, PokemonDetailState>(
      'should emit [Loading, Loaded] when LoadPokemonDetailEvent is added',
      build: () {
        when(() => mockGetPokemonDetail(any()))
            .thenAnswer((_) async => Right(testPokemon));
        when(() => mockCheckFavorite(any()))
            .thenAnswer((_) async => const Right(false));
        return bloc;
      },
      act: (bloc) => bloc.add(
        const LoadPokemonDetailEvent(idOrName: testIdOrName),
      ),
      expect: () => [
        PokemonDetailLoading(),
        PokemonDetailLoaded(pokemon: testPokemon, isFavorite: false),
      ],
      verify: (_) {
        verify(() => mockGetPokemonDetail(any())).called(1);
        verify(() => mockCheckFavorite(any())).called(1);
      },
    );

    blocTest<PokemonDetailBloc, PokemonDetailState>(
      'should load with isFavorite true when Pokemon is favorited',
      build: () {
        when(() => mockGetPokemonDetail(any()))
            .thenAnswer((_) async => Right(testPokemon));
        when(() => mockCheckFavorite(any()))
            .thenAnswer((_) async => const Right(true));
        return bloc;
      },
      act: (bloc) => bloc.add(
        const LoadPokemonDetailEvent(idOrName: testIdOrName),
      ),
      expect: () => [
        PokemonDetailLoading(),
        PokemonDetailLoaded(pokemon: testPokemon, isFavorite: true),
      ],
    );

    blocTest<PokemonDetailBloc, PokemonDetailState>(
      'should emit [Loading, Error] when loading fails',
      build: () {
        when(() => mockGetPokemonDetail(any())).thenAnswer(
          (_) async => const Left(NotFoundFailure('Pokemon not found')),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(
        const LoadPokemonDetailEvent(idOrName: testIdOrName),
      ),
      expect: () => [
        PokemonDetailLoading(),
        const PokemonDetailError(message: 'Pokemon not found'),
      ],
    );

    blocTest<PokemonDetailBloc, PokemonDetailState>(
      'should toggle favorite status when ToggleFavoriteEvent is added',
      build: () {
        when(() => mockToggleFavorite(any()))
            .thenAnswer((_) async => const Right(null));
        return bloc;
      },
      seed: () => PokemonDetailLoaded(pokemon: testPokemon, isFavorite: false),
      act: (bloc) => bloc.add(ToggleFavoriteEvent()),
      expect: () => [
        PokemonDetailLoaded(pokemon: testPokemon, isFavorite: true),
      ],
      verify: (_) {
        verify(() => mockToggleFavorite(any())).called(1);
      },
    );

    blocTest<PokemonDetailBloc, PokemonDetailState>(
      'should toggle from true to false',
      build: () {
        when(() => mockToggleFavorite(any()))
            .thenAnswer((_) async => const Right(null));
        return bloc;
      },
      seed: () => PokemonDetailLoaded(pokemon: testPokemon, isFavorite: true),
      act: (bloc) => bloc.add(ToggleFavoriteEvent()),
      expect: () => [
        PokemonDetailLoaded(pokemon: testPokemon, isFavorite: false),
      ],
    );

    blocTest<PokemonDetailBloc, PokemonDetailState>(
      'should not toggle favorite when state is not Loaded',
      build: () => bloc,
      seed: () => PokemonDetailLoading(),
      act: (bloc) => bloc.add(ToggleFavoriteEvent()),
      expect: () => [],
      verify: (_) {
        verifyNever(() => mockToggleFavorite(any()));
      },
    );

    blocTest<PokemonDetailBloc, PokemonDetailState>(
      'should handle NetworkFailure',
      build: () {
        when(() => mockGetPokemonDetail(any())).thenAnswer(
          (_) async => const Left(NetworkFailure('No internet connection')),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(
        const LoadPokemonDetailEvent(idOrName: testIdOrName),
      ),
      expect: () => [
        PokemonDetailLoading(),
        const PokemonDetailError(message: 'No internet connection'),
      ],
    );
  });
}

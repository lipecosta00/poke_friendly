import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/get_pokemon_detail.dart';

import '../../../../fixtures/pokemon_fixture.dart';

class MockPokemonRepository extends Mock implements PokemonRepository {}

void main() {
  late GetPokemonDetail usecase;
  late MockPokemonRepository mockRepository;

  setUp(() {
    mockRepository = MockPokemonRepository();
    usecase = GetPokemonDetail(mockRepository);
  });

  group('GetPokemonDetail', () {
    const testPokemonId = '25';
    final testPokemon = PokemonFixture.pikachu;

    test(
      'should return Pokemon detail from repository when id is provided',
      () async {
        // arrange
        when(
          () => mockRepository.getPokemonDetail(idOrName: any(named: 'idOrName')),
        ).thenAnswer((_) async => Right(testPokemon));

        // act
        final result = await usecase(
          const GetPokemonDetailParams(idOrName: testPokemonId),
        );

        // assert
        expect(result, Right(testPokemon));
        verify(
          () => mockRepository.getPokemonDetail(idOrName: testPokemonId),
        ).called(1);
        verifyNoMoreInteractions(mockRepository);
      },
    );

    test(
      'should return Pokemon detail when name is provided',
      () async {
        // arrange
        const testPokemonName = 'pikachu';
        when(
          () => mockRepository.getPokemonDetail(idOrName: any(named: 'idOrName')),
        ).thenAnswer((_) async => Right(testPokemon));

        // act
        final result = await usecase(
          const GetPokemonDetailParams(idOrName: testPokemonName),
        );

        // assert
        expect(result, Right(testPokemon));
        verify(
          () => mockRepository.getPokemonDetail(idOrName: testPokemonName),
        ).called(1);
      },
    );

    test(
      'should return NotFoundFailure when Pokemon does not exist',
      () async {
        // arrange
        const failure = NotFoundFailure('Pokemon not found');
        when(
          () => mockRepository.getPokemonDetail(idOrName: any(named: 'idOrName')),
        ).thenAnswer((_) async => const Left(failure));

        // act
        final result = await usecase(
          const GetPokemonDetailParams(idOrName: '99999'),
        );

        // assert
        expect(result, const Left(failure));
      },
    );

    test(
      'should return NetworkFailure when there is no internet',
      () async {
        // arrange
        const failure = NetworkFailure('No internet connection');
        when(
          () => mockRepository.getPokemonDetail(idOrName: any(named: 'idOrName')),
        ).thenAnswer((_) async => const Left(failure));

        // act
        final result = await usecase(
          const GetPokemonDetailParams(idOrName: testPokemonId),
        );

        // assert
        expect(result, const Left(failure));
      },
    );
  });
}

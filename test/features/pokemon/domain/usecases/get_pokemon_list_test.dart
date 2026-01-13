import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:poke_friendly/features/pokemon/domain/usecases/get_pokemon_list.dart';

import '../../../../fixtures/pokemon_fixture.dart';

class MockPokemonRepository extends Mock implements PokemonRepository {}

void main() {
  late GetPokemonList usecase;
  late MockPokemonRepository mockRepository;

  setUp(() {
    mockRepository = MockPokemonRepository();
    usecase = GetPokemonList(mockRepository);
  });

  group('GetPokemonList', () {
    const testLimit = 10;
    const testOffset = 0;
    final testPokemonList = PokemonFixture.pokemonList;

    test(
      'should return list of Pokemon from repository',
      () async {
        // arrange
        when(
          () => mockRepository.getPokemonList(
            limit: any(named: 'limit'),
            offset: any(named: 'offset'),
          ),
        ).thenAnswer((_) async => Right(testPokemonList));

        // act
        final result = await usecase(
          const GetPokemonListParams(limit: testLimit, offset: testOffset),
        );

        // assert
        expect(result, Right(testPokemonList));
        verify(
          () => mockRepository.getPokemonList(
            limit: testLimit,
            offset: testOffset,
          ),
        ).called(1);
        verifyNoMoreInteractions(mockRepository);
      },
    );

    test(
      'should return ServerFailure when repository throws ServerFailure',
      () async {
        // arrange
        const failure = ServerFailure('Server error');
        when(
          () => mockRepository.getPokemonList(
            limit: any(named: 'limit'),
            offset: any(named: 'offset'),
          ),
        ).thenAnswer((_) async => const Left(failure));

        // act
        final result = await usecase(
          const GetPokemonListParams(limit: testLimit, offset: testOffset),
        );

        // assert
        expect(result, const Left(failure));
        verify(
          () => mockRepository.getPokemonList(
            limit: testLimit,
            offset: testOffset,
          ),
        ).called(1);
      },
    );

    test(
      'should return NetworkFailure when there is no internet connection',
      () async {
        // arrange
        const failure = NetworkFailure('No internet connection');
        when(
          () => mockRepository.getPokemonList(
            limit: any(named: 'limit'),
            offset: any(named: 'offset'),
          ),
        ).thenAnswer((_) async => const Left(failure));

        // act
        final result = await usecase(
          const GetPokemonListParams(limit: testLimit, offset: testOffset),
        );

        // assert
        expect(result, const Left(failure));
      },
    );

    test(
      'should use correct parameters when calling repository',
      () async {
        // arrange
        const customLimit = 20;
        const customOffset = 40;
        when(
          () => mockRepository.getPokemonList(
            limit: any(named: 'limit'),
            offset: any(named: 'offset'),
          ),
        ).thenAnswer((_) async => Right(testPokemonList));

        // act
        await usecase(
          const GetPokemonListParams(limit: customLimit, offset: customOffset),
        );

        // assert
        verify(
          () => mockRepository.getPokemonList(
            limit: customLimit,
            offset: customOffset,
          ),
        ).called(1);
      },
    );
  });
}

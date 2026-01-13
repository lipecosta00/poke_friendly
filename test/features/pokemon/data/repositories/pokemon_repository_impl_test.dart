import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poke_friendly/core/error/exceptions.dart';
import 'package:poke_friendly/core/error/failures.dart';
import 'package:poke_friendly/core/network/network_info.dart';
import 'package:poke_friendly/features/pokemon/data/datasources/pokemon_local_data_source.dart';
import 'package:poke_friendly/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_model.dart';
import 'package:poke_friendly/features/pokemon/data/repositories/pokemon_repository_impl.dart';

class MockRemoteDataSource extends Mock implements PokemonRemoteDataSource {}

class MockLocalDataSource extends Mock implements PokemonLocalDataSource {}

class MockNetworkInfo extends Mock implements NetworkInfo {}

class FakePokemonModel extends Fake implements PokemonModel {}

void main() {
  late PokemonRepositoryImpl repository;
  late MockRemoteDataSource mockRemoteDataSource;
  late MockLocalDataSource mockLocalDataSource;
  late MockNetworkInfo mockNetworkInfo;

  setUp(() {
    mockRemoteDataSource = MockRemoteDataSource();
    mockLocalDataSource = MockLocalDataSource();
    mockNetworkInfo = MockNetworkInfo();
    repository = PokemonRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
      networkInfo: mockNetworkInfo,
    );
  });

  setUpAll(() {
    registerFallbackValue(FakePokemonModel());
  });

  group('getPokemonList', () {
    const testLimit = 10;
    const testOffset = 0;
    final testModelsList = <PokemonModel>[];

    test(
      'should check if device is online',
      () async {
        // arrange
        when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => true);
        when(
          () => mockRemoteDataSource.getPokemonList(
            limit: any(named: 'limit'),
            offset: any(named: 'offset'),
          ),
        ).thenAnswer((_) async => testModelsList);
        when(() => mockLocalDataSource.cachePokemonList(any()))
            .thenAnswer((_) async => Future<void>.value());
        when(() => mockLocalDataSource.cachePokemonDetail(any()))
            .thenAnswer((_) async => Future<void>.value());

        // act
        await repository.getPokemonList(limit: testLimit, offset: testOffset);

        // assert
        verify(() => mockNetworkInfo.isConnected);
      },
    );

    group('device is online', () {
      setUp(() {
        when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      });

      test(
        'should return remote data when call to remote source is successful',
        () async {
          // arrange
          when(
            () => mockRemoteDataSource.getPokemonList(
              limit: any(named: 'limit'),
              offset: any(named: 'offset'),
            ),
          ).thenAnswer((_) async => testModelsList);
          when(() => mockLocalDataSource.cachePokemonList(any()))
              .thenAnswer((_) async => Future<void>.value());
          when(() => mockLocalDataSource.cachePokemonDetail(any()))
              .thenAnswer((_) async => Future<void>.value());

          // act
          final result = await repository.getPokemonList(
            limit: testLimit,
            offset: testOffset,
          );

          // assert
          verify(
            () => mockRemoteDataSource.getPokemonList(
              limit: testLimit,
              offset: testOffset,
            ),
          );
          expect(result, isA<Right<Failure, dynamic>>());
        },
      );

      test(
        'should cache data locally when call to remote source is successful',
        () async {
          // arrange
          when(
            () => mockRemoteDataSource.getPokemonList(
              limit: any(named: 'limit'),
              offset: any(named: 'offset'),
            ),
          ).thenAnswer((_) async => testModelsList);
          when(() => mockLocalDataSource.cachePokemonList(any()))
              .thenAnswer((_) async => Future<void>.value());
          when(() => mockLocalDataSource.cachePokemonDetail(any()))
              .thenAnswer((_) async => Future<void>.value());

          // act
          await repository.getPokemonList(limit: testLimit, offset: testOffset);

          // assert
          verify(
            () => mockRemoteDataSource.getPokemonList(
              limit: testLimit,
              offset: testOffset,
            ),
          );
          verify(() => mockLocalDataSource.cachePokemonList(testModelsList));
        },
      );

      test(
        'should return ServerFailure when remote call throws ServerException',
        () async {
          // arrange
          when(
            () => mockRemoteDataSource.getPokemonList(
              limit: any(named: 'limit'),
              offset: any(named: 'offset'),
            ),
          ).thenThrow(ServerException('Server error'));

          // act
          final result = await repository.getPokemonList(
            limit: testLimit,
            offset: testOffset,
          );

          // assert
          expect(result, equals(const Left(ServerFailure('Server error'))));
        },
      );

      test(
        'should return NetworkFailure when remote call throws NetworkException',
        () async {
          // arrange
          when(
            () => mockRemoteDataSource.getPokemonList(
              limit: any(named: 'limit'),
              offset: any(named: 'offset'),
            ),
          ).thenThrow(NetworkException('No connection'));

          // act
          final result = await repository.getPokemonList(
            limit: testLimit,
            offset: testOffset,
          );

          // assert
          expect(
            result,
            equals(const Left(NetworkFailure('No connection'))),
          );
        },
      );
    });

    group('device is offline', () {
      setUp(() {
        when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      });

      test(
        'should return cached data when device is offline',
        () async {
          // arrange
          when(() => mockLocalDataSource.getCachedPokemonList())
              .thenAnswer((_) async => testModelsList);

          // act
          final result = await repository.getPokemonList(
            limit: testLimit,
            offset: testOffset,
          );

          // assert
          verifyZeroInteractions(mockRemoteDataSource);
          verify(() => mockLocalDataSource.getCachedPokemonList());
          expect(result, isA<Right<Failure, dynamic>>());
        },
      );

      test(
        'should return CacheFailure when no cached data is available',
        () async {
          // arrange
          when(() => mockLocalDataSource.getCachedPokemonList())
              .thenThrow(CacheException('No cache'));

          // act
          final result = await repository.getPokemonList(
            limit: testLimit,
            offset: testOffset,
          );

          // assert
          expect(result, equals(const Left(CacheFailure('No cache'))));
        },
      );
    });
  });

  group('getPokemonDetail', () {
    const testIdOrName = '25';

    test(
      'should return NotFoundFailure when NotFoundException is thrown',
      () async {
        // arrange
        when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => true);
        when(
          () => mockRemoteDataSource.getPokemonDetail(
            idOrName: any(named: 'idOrName'),
          ),
        ).thenThrow(NotFoundException('Pokemon not found'));

        // act
        final result = await repository.getPokemonDetail(
          idOrName: testIdOrName,
        );

        // assert
        expect(
          result,
          equals(const Left(NotFoundFailure('Pokemon not found'))),
        );
      },
    );
  });
}

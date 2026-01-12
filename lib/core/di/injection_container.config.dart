// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/pokemon/data/datasources/pokemon_local_data_source.dart'
    as _i231;
import '../../features/pokemon/data/datasources/pokemon_local_data_source_impl.dart'
    as _i331;
import '../../features/pokemon/data/datasources/pokemon_remote_data_source.dart'
    as _i793;
import '../../features/pokemon/data/datasources/pokemon_remote_data_source_impl.dart'
    as _i510;
import '../../features/pokemon/data/repositories/pokemon_repository_impl.dart'
    as _i587;
import '../../features/pokemon/domain/repositories/pokemon_repository.dart'
    as _i837;
import '../../features/pokemon/domain/usecases/check_favorite.dart' as _i58;
import '../../features/pokemon/domain/usecases/get_favorites.dart' as _i415;
import '../../features/pokemon/domain/usecases/get_pokemon_detail.dart'
    as _i752;
import '../../features/pokemon/domain/usecases/get_pokemon_list.dart' as _i445;
import '../../features/pokemon/domain/usecases/search_pokemon.dart' as _i746;
import '../../features/pokemon/domain/usecases/toggle_favorite.dart' as _i486;
import '../network/network_info.dart' as _i932;
import '../network/network_info_impl.dart' as _i865;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i231.PokemonLocalDataSource>(
      () => _i331.PokemonLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i793.PokemonRemoteDataSource>(
      () => _i510.PokemonRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i932.NetworkInfo>(
      () => _i865.NetworkInfoImpl(gh<_i895.Connectivity>()),
    );
    gh.lazySingleton<_i837.PokemonRepository>(
      () => _i587.PokemonRepositoryImpl(
        remoteDataSource: gh<_i793.PokemonRemoteDataSource>(),
        localDataSource: gh<_i231.PokemonLocalDataSource>(),
        networkInfo: gh<_i932.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i58.CheckFavorite>(
      () => _i58.CheckFavorite(gh<_i837.PokemonRepository>()),
    );
    gh.lazySingleton<_i415.GetFavorites>(
      () => _i415.GetFavorites(gh<_i837.PokemonRepository>()),
    );
    gh.lazySingleton<_i752.GetPokemonDetail>(
      () => _i752.GetPokemonDetail(gh<_i837.PokemonRepository>()),
    );
    gh.lazySingleton<_i445.GetPokemonList>(
      () => _i445.GetPokemonList(gh<_i837.PokemonRepository>()),
    );
    gh.lazySingleton<_i746.SearchPokemon>(
      () => _i746.SearchPokemon(gh<_i837.PokemonRepository>()),
    );
    gh.lazySingleton<_i486.ToggleFavorite>(
      () => _i486.ToggleFavorite(gh<_i837.PokemonRepository>()),
    );
    return this;
  }
}

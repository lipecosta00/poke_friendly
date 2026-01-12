import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/error/exceptions.dart';
import 'package:poke_friendly/core/utils/constants.dart';
import 'package:poke_friendly/features/pokemon/data/datasources/pokemon_local_data_source.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_model.dart';

@LazySingleton(as: PokemonLocalDataSource)
class PokemonLocalDataSourceImpl implements PokemonLocalDataSource {
  @override
  Future<List<PokemonModel>> getCachedPokemonList() async {
    try {
      final box = await Hive.openBox<dynamic>(CacheConstants.pokemonListBox);
      final cached = box.get(CacheConstants.pokemonListKey);

      if (cached == null) {
        throw CacheException('No cached Pokemon list');
      }

      final pokemonList = (cached as List)
          .map(
            (json) =>
                PokemonModel.fromJson(Map<String, dynamic>.from(json as Map)),
          )
          .toList();

      return pokemonList;
    } catch (e) {
      throw CacheException('Failed to load cached list: $e');
    }
  }

  @override
  Future<void> cachePokemonList(List<PokemonModel> pokemonList) async {
    try {
      final box = await Hive.openBox<dynamic>(CacheConstants.pokemonListBox);
      final jsonList = pokemonList.map((p) => p.toJson()).toList();
      await box.put(CacheConstants.pokemonListKey, jsonList);
    } catch (e) {
      throw CacheException('Failed to cache Pokemon list: $e');
    }
  }

  @override
  Future<PokemonModel> getCachedPokemonDetail(String idOrName) async {
    try {
      final box = await Hive.openBox<dynamic>(CacheConstants.pokemonDetailBox);
      final cached = box.get(idOrName);

      if (cached == null) {
        throw CacheException('No cached Pokemon detail for: $idOrName');
      }

      return PokemonModel.fromJson(Map<String, dynamic>.from(cached as Map));
    } catch (e) {
      throw CacheException('Failed to load cached detail: $e');
    }
  }

  @override
  Future<void> cachePokemonDetail(PokemonModel pokemon) async {
    try {
      final box = await Hive.openBox<dynamic>(CacheConstants.pokemonDetailBox);
      final json = pokemon.toJson();

      // Cache by both ID and name for flexible lookup
      await box.put(pokemon.id.toString(), json);
      await box.put(pokemon.name, json);
    } catch (e) {
      throw CacheException('Failed to cache Pokemon detail: $e');
    }
  }

  @override
  Future<void> addFavorite(int pokemonId) async {
    try {
      final box = await Hive.openBox<dynamic>(CacheConstants.favoritesBox);
      final favorites = List<int>.from(
        (box.get(CacheConstants.favoritesKey) as List?) ?? [],
      );

      if (!favorites.contains(pokemonId)) {
        favorites.add(pokemonId);
        await box.put(CacheConstants.favoritesKey, favorites);
      }
    } catch (e) {
      throw CacheException('Failed to add favorite: $e');
    }
  }

  @override
  Future<void> removeFavorite(int pokemonId) async {
    try {
      final box = await Hive.openBox<dynamic>(CacheConstants.favoritesBox);
      final favorites = List<int>.from(
        (box.get(CacheConstants.favoritesKey) as List?) ?? [],
      );

      favorites.remove(pokemonId);
      await box.put(CacheConstants.favoritesKey, favorites);
    } catch (e) {
      throw CacheException('Failed to remove favorite: $e');
    }
  }

  @override
  Future<List<int>> getFavoriteIds() async {
    try {
      final box = await Hive.openBox<dynamic>(CacheConstants.favoritesBox);
      final favorites = List<int>.from(
        (box.get(CacheConstants.favoritesKey) as List?) ?? [],
      );
      return favorites;
    } catch (e) {
      throw CacheException('Failed to load favorites: $e');
    }
  }

  @override
  Future<bool> isFavorite(int pokemonId) async {
    try {
      final favorites = await getFavoriteIds();
      return favorites.contains(pokemonId);
    } catch (e) {
      return false;
    }
  }
}

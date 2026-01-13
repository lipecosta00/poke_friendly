import 'dart:convert';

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
      final box = await Hive.openBox<String>(CacheConstants.pokemonListBox);
      final cached = box.get(CacheConstants.pokemonListKey);

      if (cached == null) {
        throw CacheException('No cached Pokemon list');
      }

      // Decode JSON string back to list
      final jsonList = jsonDecode(cached) as List;
      final pokemonList = jsonList
          .map((json) => PokemonModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return pokemonList;
    } catch (e) {
      throw CacheException('Failed to load cached list: $e');
    }
  }

  @override
  Future<void> cachePokemonList(List<PokemonModel> pokemonList) async {
    try {
      final box = await Hive.openBox<String>(CacheConstants.pokemonListBox);
      final jsonList = pokemonList.map((p) => p.toJson()).toList();
      // Convert to JSON string for safe storage
      final jsonString = jsonEncode(jsonList);
      await box.put(CacheConstants.pokemonListKey, jsonString);
    } catch (e) {
      throw CacheException('Failed to cache Pokemon list: $e');
    }
  }

  @override
  Future<PokemonModel> getCachedPokemonDetail(String idOrName) async {
    try {
      final box = await Hive.openBox<String>(CacheConstants.pokemonDetailBox);
      final cached = box.get(idOrName);

      if (cached == null) {
        throw CacheException('No cached Pokemon detail for: $idOrName');
      }

      // Decode JSON string
      final json = jsonDecode(cached) as Map<String, dynamic>;
      return PokemonModel.fromJson(json);
    } catch (e) {
      throw CacheException('Failed to load cached detail: $e');
    }
  }

  @override
  Future<void> cachePokemonDetail(PokemonModel pokemon) async {
    try {
      final box = await Hive.openBox<String>(CacheConstants.pokemonDetailBox);
      final json = pokemon.toJson();
      final jsonString = jsonEncode(json);

      // Cache by both ID and name for flexible lookup
      await box.put(pokemon.id.toString(), jsonString);
      await box.put(pokemon.name, jsonString);
    } catch (e) {
      throw CacheException('Failed to cache Pokemon detail: $e');
    }
  }

  @override
  Future<void> addFavorite(int pokemonId) async {
    try {
      final box = await Hive.openBox<String>(CacheConstants.favoritesBox);
      final favoritesJson = box.get(CacheConstants.favoritesKey);
      final favorites = favoritesJson != null
          ? List<int>.from(jsonDecode(favoritesJson) as List)
          : <int>[];

      if (!favorites.contains(pokemonId)) {
        favorites.add(pokemonId);
        await box.put(CacheConstants.favoritesKey, jsonEncode(favorites));
      }
    } catch (e) {
      throw CacheException('Failed to add favorite: $e');
    }
  }

  @override
  Future<void> removeFavorite(int pokemonId) async {
    try {
      final box = await Hive.openBox<String>(CacheConstants.favoritesBox);
      final favoritesJson = box.get(CacheConstants.favoritesKey);
      final favorites = favoritesJson != null
          ? List<int>.from(jsonDecode(favoritesJson) as List)
          : <int>[];

      favorites.remove(pokemonId);
      await box.put(CacheConstants.favoritesKey, jsonEncode(favorites));
    } catch (e) {
      throw CacheException('Failed to remove favorite: $e');
    }
  }

  @override
  Future<List<int>> getFavoriteIds() async {
    try {
      final box = await Hive.openBox<String>(CacheConstants.favoritesBox);
      final favoritesJson = box.get(CacheConstants.favoritesKey);
      final favorites = favoritesJson != null
          ? List<int>.from(jsonDecode(favoritesJson) as List)
          : <int>[];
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

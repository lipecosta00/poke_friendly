import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_ability_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_stat_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_type_entity.dart';

/// Test fixtures for Pokemon entities
class PokemonFixture {
  static PokemonEntity get pikachu => const PokemonEntity(
        id: 25,
        name: 'pikachu',
        height: 4,
        weight: 60,
        imageUrl: 'https://example.com/pikachu.png',
        types: [
          PokemonTypeEntity(name: 'electric'),
        ],
        stats: [
          PokemonStatEntity(name: 'hp', value: 35),
          PokemonStatEntity(name: 'attack', value: 55),
          PokemonStatEntity(name: 'defense', value: 40),
        ],
        abilities: [
          PokemonAbilityEntity(name: 'static'),
          PokemonAbilityEntity(name: 'lightning-rod'),
        ],
      );

  static PokemonEntity get charizard => const PokemonEntity(
        id: 6,
        name: 'charizard',
        height: 17,
        weight: 905,
        imageUrl: 'https://example.com/charizard.png',
        types: [
          PokemonTypeEntity(name: 'fire'),
          PokemonTypeEntity(name: 'flying'),
        ],
        stats: [
          PokemonStatEntity(name: 'hp', value: 78),
          PokemonStatEntity(name: 'attack', value: 84),
          PokemonStatEntity(name: 'defense', value: 78),
        ],
        abilities: [
          PokemonAbilityEntity(name: 'blaze'),
          PokemonAbilityEntity(name: 'solar-power'),
        ],
      );

  static PokemonEntity get bulbasaur => const PokemonEntity(
        id: 1,
        name: 'bulbasaur',
        height: 7,
        weight: 69,
        imageUrl: 'https://example.com/bulbasaur.png',
        types: [
          PokemonTypeEntity(name: 'grass'),
          PokemonTypeEntity(name: 'poison'),
        ],
        stats: [
          PokemonStatEntity(name: 'hp', value: 45),
          PokemonStatEntity(name: 'attack', value: 49),
          PokemonStatEntity(name: 'defense', value: 49),
        ],
        abilities: [
          PokemonAbilityEntity(name: 'overgrow'),
          PokemonAbilityEntity(name: 'chlorophyll'),
        ],
      );

  static List<PokemonEntity> get pokemonList => [
        bulbasaur,
        charizard,
        pikachu,
      ];
}

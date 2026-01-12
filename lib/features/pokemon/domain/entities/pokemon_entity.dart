import 'package:equatable/equatable.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_ability_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_stat_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_type_entity.dart';

/// Core Pokemon entity - Pure Dart, no external dependencies
/// This is the heart of the domain layer
class PokemonEntity extends Equatable {
  final int id;
  final String name;
  final int height;
  final int weight;
  final String imageUrl;
  final List<PokemonTypeEntity> types;
  final List<PokemonStatEntity> stats;
  final List<PokemonAbilityEntity> abilities;

  const PokemonEntity({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.imageUrl,
    required this.types,
    required this.stats,
    required this.abilities,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    height,
    weight,
    imageUrl,
    types,
    stats,
    abilities,
  ];
}

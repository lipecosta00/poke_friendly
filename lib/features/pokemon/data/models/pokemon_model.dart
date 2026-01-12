import 'package:json_annotation/json_annotation.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_ability_model.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_sprites_model.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_stat_model.dart';
import 'package:poke_friendly/features/pokemon/data/models/pokemon_type_model.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';

part 'pokemon_model.g.dart';

/// Pokemon model for JSON serialization from PokéAPI
@JsonSerializable(explicitToJson: true)
class PokemonModel {
  final int id;
  final String name;
  final int height;
  final int weight;
  final PokemonSpritesModel sprites;
  final List<PokemonTypeSlotModel> types;
  final List<PokemonStatSlotModel> stats;
  final List<PokemonAbilitySlotModel> abilities;

  PokemonModel({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.sprites,
    required this.types,
    required this.stats,
    required this.abilities,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonModelToJson(this);

  /// Mapper: Model -> Entity
  /// This protects domain layer from API changes
  PokemonEntity toEntity() {
    // Get best quality image available
    String imageUrl = '';
    if (sprites.other?.officialArtwork?.frontDefault != null) {
      imageUrl = sprites.other!.officialArtwork!.frontDefault!;
    } else if (sprites.frontDefault != null) {
      imageUrl = sprites.frontDefault!;
    }

    return PokemonEntity(
      id: id,
      name: name,
      height: height,
      weight: weight,
      imageUrl: imageUrl,
      types: types.map((t) => t.type.toEntity()).toList(),
      stats: stats.map((s) => s.toEntity()).toList(),
      abilities: abilities.map((a) => a.ability.toEntity()).toList(),
    );
  }

  /// Create model from entity (for caching)
  factory PokemonModel.fromEntity(PokemonEntity entity) {
    // This would be more complex in a real app
    // For now, we'll store the JSON from API directly
    throw UnimplementedError('Use JSON from API for caching');
  }
}

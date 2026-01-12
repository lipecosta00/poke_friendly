import 'package:json_annotation/json_annotation.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_ability_entity.dart';

part 'pokemon_ability_model.g.dart';

@JsonSerializable()
class PokemonAbilitySlotModel {
  @JsonKey(name: 'is_hidden')
  final bool isHidden;
  final int slot;
  final PokemonAbilityDetailModel ability;

  PokemonAbilitySlotModel({
    required this.isHidden,
    required this.slot,
    required this.ability,
  });

  factory PokemonAbilitySlotModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonAbilitySlotModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonAbilitySlotModelToJson(this);
}

@JsonSerializable()
class PokemonAbilityDetailModel {
  final String name;

  PokemonAbilityDetailModel({required this.name});

  factory PokemonAbilityDetailModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonAbilityDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonAbilityDetailModelToJson(this);

  /// Mapper: Model -> Entity
  PokemonAbilityEntity toEntity() {
    return PokemonAbilityEntity(name: name);
  }
}

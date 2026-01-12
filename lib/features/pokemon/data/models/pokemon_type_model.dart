import 'package:json_annotation/json_annotation.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_type_entity.dart';

part 'pokemon_type_model.g.dart';

@JsonSerializable()
class PokemonTypeSlotModel {
  final int slot;
  final PokemonTypeDetailModel type;

  PokemonTypeSlotModel({required this.slot, required this.type});

  factory PokemonTypeSlotModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeSlotModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonTypeSlotModelToJson(this);
}

@JsonSerializable()
class PokemonTypeDetailModel {
  final String name;

  PokemonTypeDetailModel({required this.name});

  factory PokemonTypeDetailModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonTypeDetailModelToJson(this);

  /// Mapper: Model -> Entity
  PokemonTypeEntity toEntity() {
    return PokemonTypeEntity(name: name);
  }
}

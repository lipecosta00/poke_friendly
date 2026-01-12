import 'package:json_annotation/json_annotation.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_stat_entity.dart';

part 'pokemon_stat_model.g.dart';

@JsonSerializable()
class PokemonStatSlotModel {
  @JsonKey(name: 'base_stat')
  final int baseStat;
  final int effort;
  final PokemonStatDetailModel stat;

  PokemonStatSlotModel({
    required this.baseStat,
    required this.effort,
    required this.stat,
  });

  factory PokemonStatSlotModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatSlotModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonStatSlotModelToJson(this);

  /// Mapper: Model -> Entity
  PokemonStatEntity toEntity() {
    return PokemonStatEntity(name: stat.name, value: baseStat);
  }
}

@JsonSerializable()
class PokemonStatDetailModel {
  final String name;

  PokemonStatDetailModel({required this.name});

  factory PokemonStatDetailModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonStatDetailModelToJson(this);
}

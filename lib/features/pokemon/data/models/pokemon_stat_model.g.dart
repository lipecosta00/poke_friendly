// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_stat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonStatSlotModel _$PokemonStatSlotModelFromJson(
  Map<String, dynamic> json,
) => PokemonStatSlotModel(
  baseStat: (json['base_stat'] as num).toInt(),
  effort: (json['effort'] as num).toInt(),
  stat: PokemonStatDetailModel.fromJson(json['stat'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PokemonStatSlotModelToJson(
  PokemonStatSlotModel instance,
) => <String, dynamic>{
  'base_stat': instance.baseStat,
  'effort': instance.effort,
  'stat': instance.stat,
};

PokemonStatDetailModel _$PokemonStatDetailModelFromJson(
  Map<String, dynamic> json,
) => PokemonStatDetailModel(name: json['name'] as String);

Map<String, dynamic> _$PokemonStatDetailModelToJson(
  PokemonStatDetailModel instance,
) => <String, dynamic>{'name': instance.name};

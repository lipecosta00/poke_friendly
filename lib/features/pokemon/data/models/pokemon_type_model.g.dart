// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_type_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonTypeSlotModel _$PokemonTypeSlotModelFromJson(
  Map<String, dynamic> json,
) => PokemonTypeSlotModel(
  slot: (json['slot'] as num).toInt(),
  type: PokemonTypeDetailModel.fromJson(json['type'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PokemonTypeSlotModelToJson(
  PokemonTypeSlotModel instance,
) => <String, dynamic>{'slot': instance.slot, 'type': instance.type};

PokemonTypeDetailModel _$PokemonTypeDetailModelFromJson(
  Map<String, dynamic> json,
) => PokemonTypeDetailModel(name: json['name'] as String);

Map<String, dynamic> _$PokemonTypeDetailModelToJson(
  PokemonTypeDetailModel instance,
) => <String, dynamic>{'name': instance.name};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_ability_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonAbilitySlotModel _$PokemonAbilitySlotModelFromJson(
        Map<String, dynamic> json) =>
    PokemonAbilitySlotModel(
      isHidden: json['is_hidden'] as bool,
      slot: (json['slot'] as num).toInt(),
      ability: PokemonAbilityDetailModel.fromJson(
          json['ability'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonAbilitySlotModelToJson(
        PokemonAbilitySlotModel instance) =>
    <String, dynamic>{
      'is_hidden': instance.isHidden,
      'slot': instance.slot,
      'ability': instance.ability,
    };

PokemonAbilityDetailModel _$PokemonAbilityDetailModelFromJson(
        Map<String, dynamic> json) =>
    PokemonAbilityDetailModel(
      name: json['name'] as String,
    );

Map<String, dynamic> _$PokemonAbilityDetailModelToJson(
        PokemonAbilityDetailModel instance) =>
    <String, dynamic>{
      'name': instance.name,
    };

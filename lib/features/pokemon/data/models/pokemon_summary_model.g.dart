// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonSummaryModel _$PokemonSummaryModelFromJson(Map<String, dynamic> json) =>
    PokemonSummaryModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      types: (json['types'] as List<dynamic>)
          .map((e) => PokemonTypeWrapper.fromJson(e as Map<String, dynamic>))
          .toList(),
      sprites: PokemonSpritesSimple.fromJson(
          json['sprites'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonSummaryModelToJson(
        PokemonSummaryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'types': instance.types,
      'sprites': instance.sprites,
    };

PokemonTypeWrapper _$PokemonTypeWrapperFromJson(Map<String, dynamic> json) =>
    PokemonTypeWrapper(
      slot: (json['slot'] as num).toInt(),
      type: PokemonTypeReference.fromJson(json['type'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonTypeWrapperToJson(PokemonTypeWrapper instance) =>
    <String, dynamic>{
      'slot': instance.slot,
      'type': instance.type,
    };

PokemonTypeReference _$PokemonTypeReferenceFromJson(
        Map<String, dynamic> json) =>
    PokemonTypeReference(
      name: json['name'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$PokemonTypeReferenceToJson(
        PokemonTypeReference instance) =>
    <String, dynamic>{
      'name': instance.name,
      'url': instance.url,
    };

PokemonSpritesSimple _$PokemonSpritesSimpleFromJson(
        Map<String, dynamic> json) =>
    PokemonSpritesSimple(
      frontDefault: json['front_default'] as String?,
      other: json['other'] == null
          ? null
          : PokemonOtherSprites.fromJson(json['other'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonSpritesSimpleToJson(
        PokemonSpritesSimple instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
      'other': instance.other,
    };

PokemonOtherSprites _$PokemonOtherSpritesFromJson(Map<String, dynamic> json) =>
    PokemonOtherSprites(
      officialArtwork: json['official-artwork'] == null
          ? null
          : PokemonOfficialArtwork.fromJson(
              json['official-artwork'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonOtherSpritesToJson(
        PokemonOtherSprites instance) =>
    <String, dynamic>{
      'official-artwork': instance.officialArtwork,
    };

PokemonOfficialArtwork _$PokemonOfficialArtworkFromJson(
        Map<String, dynamic> json) =>
    PokemonOfficialArtwork(
      frontDefault: json['front_default'] as String?,
    );

Map<String, dynamic> _$PokemonOfficialArtworkToJson(
        PokemonOfficialArtwork instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
    };

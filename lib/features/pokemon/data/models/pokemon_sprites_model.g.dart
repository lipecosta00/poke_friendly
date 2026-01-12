// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_sprites_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonSpritesModel _$PokemonSpritesModelFromJson(Map<String, dynamic> json) =>
    PokemonSpritesModel(
      frontDefault: json['front_default'] as String?,
      frontShiny: json['front_shiny'] as String?,
      backDefault: json['back_default'] as String?,
      other: json['other'] == null
          ? null
          : PokemonSpritesOtherModel.fromJson(
              json['other'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PokemonSpritesModelToJson(
  PokemonSpritesModel instance,
) => <String, dynamic>{
  'front_default': instance.frontDefault,
  'front_shiny': instance.frontShiny,
  'back_default': instance.backDefault,
  'other': instance.other,
};

PokemonSpritesOtherModel _$PokemonSpritesOtherModelFromJson(
  Map<String, dynamic> json,
) => PokemonSpritesOtherModel(
  officialArtwork: json['official-artwork'] == null
      ? null
      : PokemonOfficialArtworkModel.fromJson(
          json['official-artwork'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$PokemonSpritesOtherModelToJson(
  PokemonSpritesOtherModel instance,
) => <String, dynamic>{'official-artwork': instance.officialArtwork};

PokemonOfficialArtworkModel _$PokemonOfficialArtworkModelFromJson(
  Map<String, dynamic> json,
) =>
    PokemonOfficialArtworkModel(frontDefault: json['front_default'] as String?);

Map<String, dynamic> _$PokemonOfficialArtworkModelToJson(
  PokemonOfficialArtworkModel instance,
) => <String, dynamic>{'front_default': instance.frontDefault};

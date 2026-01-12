import 'package:json_annotation/json_annotation.dart';

part 'pokemon_sprites_model.g.dart';

@JsonSerializable()
class PokemonSpritesModel {
  @JsonKey(name: 'front_default')
  final String? frontDefault;

  @JsonKey(name: 'front_shiny')
  final String? frontShiny;

  @JsonKey(name: 'back_default')
  final String? backDefault;

  final PokemonSpritesOtherModel? other;

  PokemonSpritesModel({
    this.frontDefault,
    this.frontShiny,
    this.backDefault,
    this.other,
  });

  factory PokemonSpritesModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonSpritesModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonSpritesModelToJson(this);
}

@JsonSerializable()
class PokemonSpritesOtherModel {
  @JsonKey(name: 'official-artwork')
  final PokemonOfficialArtworkModel? officialArtwork;

  PokemonSpritesOtherModel({this.officialArtwork});

  factory PokemonSpritesOtherModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonSpritesOtherModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonSpritesOtherModelToJson(this);
}

@JsonSerializable()
class PokemonOfficialArtworkModel {
  @JsonKey(name: 'front_default')
  final String? frontDefault;

  PokemonOfficialArtworkModel({this.frontDefault});

  factory PokemonOfficialArtworkModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonOfficialArtworkModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonOfficialArtworkModelToJson(this);
}

import 'package:json_annotation/json_annotation.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_entity.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_type_entity.dart';

part 'pokemon_summary_model.g.dart';

/// Lightweight model for Pokemon list items
/// Contains only essential data for list display
@JsonSerializable()
class PokemonSummaryModel {
  final int id;
  final String name;
  final List<PokemonTypeWrapper> types;
  final PokemonSpritesSimple sprites;

  PokemonSummaryModel({
    required this.id,
    required this.name,
    required this.types,
    required this.sprites,
  });

  factory PokemonSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonSummaryModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonSummaryModelToJson(this);

  /// Convert to entity for domain layer
  PokemonEntity toEntity() {
    String imageUrl = '';
    if (sprites.other?.officialArtwork?.frontDefault != null) {
      imageUrl = sprites.other!.officialArtwork!.frontDefault!;
    } else if (sprites.frontDefault != null) {
      imageUrl = sprites.frontDefault!;
    }

    return PokemonEntity(
      id: id,
      name: name,
      height: 0, // Not needed for list
      weight: 0, // Not needed for list
      imageUrl: imageUrl,
      types: types.map((t) => t.type.toEntity()).toList(),
      stats: [], // Not needed for list
      abilities: [], // Not needed for list
    );
  }
}

@JsonSerializable()
class PokemonTypeWrapper {
  final int slot;
  final PokemonTypeReference type;

  PokemonTypeWrapper({
    required this.slot,
    required this.type,
  });

  factory PokemonTypeWrapper.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeWrapperFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonTypeWrapperToJson(this);
}

@JsonSerializable()
class PokemonTypeReference {
  final String name;
  final String url;

  PokemonTypeReference({
    required this.name,
    required this.url,
  });

  factory PokemonTypeReference.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeReferenceFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonTypeReferenceToJson(this);

  PokemonTypeEntity toEntity() {
    return PokemonTypeEntity(name: name);
  }
}

@JsonSerializable()
class PokemonSpritesSimple {
  @JsonKey(name: 'front_default')
  final String? frontDefault;

  final PokemonOtherSprites? other;

  PokemonSpritesSimple({
    this.frontDefault,
    this.other,
  });

  factory PokemonSpritesSimple.fromJson(Map<String, dynamic> json) =>
      _$PokemonSpritesSimpleFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonSpritesSimpleToJson(this);
}

@JsonSerializable()
class PokemonOtherSprites {
  @JsonKey(name: 'official-artwork')
  final PokemonOfficialArtwork? officialArtwork;

  PokemonOtherSprites({this.officialArtwork});

  factory PokemonOtherSprites.fromJson(Map<String, dynamic> json) =>
      _$PokemonOtherSpritesFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonOtherSpritesToJson(this);
}

@JsonSerializable()
class PokemonOfficialArtwork {
  @JsonKey(name: 'front_default')
  final String? frontDefault;

  PokemonOfficialArtwork({this.frontDefault});

  factory PokemonOfficialArtwork.fromJson(Map<String, dynamic> json) =>
      _$PokemonOfficialArtworkFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonOfficialArtworkToJson(this);
}

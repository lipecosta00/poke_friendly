import 'package:json_annotation/json_annotation.dart';

part 'pokemon_list_response_model.g.dart';

/// Response model for Pokemon list endpoint
@JsonSerializable()
class PokemonListResponseModel {
  final int count;
  final String? next;
  final String? previous;
  final List<PokemonListItemModel> results;

  PokemonListResponseModel({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory PokemonListResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonListResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonListResponseModelToJson(this);
}

/// Individual Pokemon item in list response
@JsonSerializable()
class PokemonListItemModel {
  final String name;
  final String url;

  PokemonListItemModel({required this.name, required this.url});

  factory PokemonListItemModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonListItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonListItemModelToJson(this);
}

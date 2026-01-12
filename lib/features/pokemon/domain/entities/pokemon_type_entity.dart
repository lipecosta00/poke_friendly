import 'package:equatable/equatable.dart';

/// Pokemon type entity (Fire, Water, Grass, etc.)
class PokemonTypeEntity extends Equatable {
  final String name;

  const PokemonTypeEntity({required this.name});

  @override
  List<Object?> get props => [name];
}

import 'package:equatable/equatable.dart';

/// Pokemon ability entity (Overgrow, Blaze, etc.)
class PokemonAbilityEntity extends Equatable {
  final String name;

  const PokemonAbilityEntity({required this.name});

  @override
  List<Object?> get props => [name];
}

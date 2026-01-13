import 'package:flutter/material.dart';
import 'package:poke_friendly/core/theme/app_colors.dart';
import 'package:poke_friendly/core/utils/extensions.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_type_entity.dart';

/// Widget to display Pokemon type badge with appropriate color
class PokemonTypeChip extends StatelessWidget {
  final PokemonTypeEntity type;

  const PokemonTypeChip({
    required this.type,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppColors.getTypeColor(type.name);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        type.name.capitalize(),
        style: TextStyle(
          color: color.contrastColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

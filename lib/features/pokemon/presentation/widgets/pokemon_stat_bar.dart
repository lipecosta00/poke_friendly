import 'package:flutter/material.dart';
import 'package:poke_friendly/core/theme/app_colors.dart';
import 'package:poke_friendly/core/utils/extensions.dart';
import 'package:poke_friendly/features/pokemon/domain/entities/pokemon_stat_entity.dart';

/// Widget to display Pokemon stat as a progress bar
class PokemonStatBar extends StatelessWidget {
  final PokemonStatEntity stat;
  final int maxValue;

  const PokemonStatBar({
    required this.stat,
    this.maxValue = 255,
    super.key,
  });

  Color _getStatColor(String statName) {
    switch (statName.toLowerCase()) {
      case 'hp':
        return AppColors.hpColor;
      case 'attack':
        return AppColors.attackColor;
      case 'defense':
        return AppColors.defenseColor;
      case 'special-attack':
        return AppColors.specialAttackColor;
      case 'special-defense':
        return AppColors.specialDefenseColor;
      case 'speed':
        return AppColors.speedColor;
      default:
        return AppColors.primary;
    }
  }

  String _formatStatName(String name) {
    return name
        .replaceAll('-', ' ')
        .split(' ')
        .map((word) => word.capitalize())
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final percentage = (stat.value / maxValue).clamp(0.0, 1.0);
    final color = _getStatColor(stat.name);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              _formatStatName(stat.name),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 40,
            child: Text(
              stat.value.toString(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.right,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: percentage,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

/// Application color palette
class AppColors {
  AppColors._();

  // Primary colors
  static const Color primary = Color(0xFFDC0A2D); // Pokemon Red
  static const Color secondary = Color(0xFF3B4CCA); // Pokemon Blue
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Colors.white;

  // Text colors
  static const Color textPrimary = Color(0xFF1D1D1D);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textLight = Color(0xFF999999);

  // Pokemon type colors (official Pokemon colors)
  static const Map<String, Color> typeColors = {
    'normal': Color(0xFFA8A878),
    'fire': Color(0xFFEE8130),
    'water': Color(0xFF6390F0),
    'electric': Color(0xFFF7D02C),
    'grass': Color(0xFF7AC74C),
    'ice': Color(0xFF96D9D6),
    'fighting': Color(0xFFC22E28),
    'poison': Color(0xFFA33EA1),
    'ground': Color(0xFFE2BF65),
    'flying': Color(0xFFA98FF3),
    'psychic': Color(0xFFF95587),
    'bug': Color(0xFFA6B91A),
    'rock': Color(0xFFB6A136),
    'ghost': Color(0xFF735797),
    'dragon': Color(0xFF6F35FC),
    'dark': Color(0xFF705746),
    'steel': Color(0xFFB7B7CE),
    'fairy': Color(0xFFD685AD),
  };

  /// Get color for Pokemon type
  static Color getTypeColor(String type) {
    return typeColors[type.toLowerCase()] ??
        const Color(0xFFA8A878); // Default to normal
  }

  // Stat colors
  static const Color hpColor = Color(0xFFFF5959);
  static const Color attackColor = Color(0xFFF5AC78);
  static const Color defenseColor = Color(0xFFFAE078);
  static const Color specialAttackColor = Color(0xFF9DB7F5);
  static const Color specialDefenseColor = Color(0xFFA7DB8D);
  static const Color speedColor = Color(0xFFFA92B2);
}

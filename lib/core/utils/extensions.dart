import 'package:flutter/material.dart';

/// String extensions for text formatting
extension StringExtensions on String {
  /// Capitalizes first letter of string
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Capitalizes first letter of each word
  String capitalizeWords() {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize()).join(' ');
  }

  /// Formats Pokemon ID with leading zeros
  String toPokemonId() {
    return padLeft(3, '0');
  }
}

/// Int extensions for formatting
extension IntExtensions on int {
  /// Formats Pokemon ID with leading zeros (#001, #025, #150)
  String toPokemonId() {
    return '#${toString().padLeft(3, '0')}';
  }
}

/// Color extensions for Pokemon types
extension ColorExtensions on Color {
  /// Returns contrast color (black or white) for text on this background
  Color get contrastColor {
    final luminance = computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}

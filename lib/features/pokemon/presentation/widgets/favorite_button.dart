import 'package:flutter/material.dart';

/// Button widget for favoriting/unfavoriting Pokemon
class FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onPressed;

  const FavoriteButton({
    required this.isFavorite,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: isFavorite ? Colors.red : null,
      ),
      iconSize: 28,
      tooltip: isFavorite ? 'Remover dos favoritos' : 'Adicionar aos favoritos',
    );
  }
}

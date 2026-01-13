import 'package:go_router/go_router.dart';
import 'package:poke_friendly/features/pokemon/presentation/pages/favorites_page.dart';
import 'package:poke_friendly/features/pokemon/presentation/pages/pokemon_detail_page.dart';
import 'package:poke_friendly/features/pokemon/presentation/pages/pokemon_list_page.dart';
import 'package:poke_friendly/features/pokemon/presentation/pages/pokemon_search_page.dart';

/// Application routing configuration using go_router
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // Home - Pokemon List
    GoRoute(
      path: '/',
      builder: (context, state) => const PokemonListPage(),
    ),

    // Pokemon Detail
    GoRoute(
      path: '/pokemon/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return PokemonDetailPage(pokemonId: id);
      },
    ),

    // Search
    GoRoute(
      path: '/search',
      builder: (context, state) => const PokemonSearchPage(),
    ),

    // Favorites
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesPage(),
    ),
  ],
);

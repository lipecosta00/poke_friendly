/// API related constants
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://pokeapi.co/api/v2';
  static const String pokemonEndpoint = '/pokemon';
  static const int defaultLimit = 20;
  static const int connectionTimeout = 10000; // 10 seconds
  static const int receiveTimeout = 10000; // 10 seconds
}

/// Cache related constants
class CacheConstants {
  CacheConstants._();

  static const String pokemonListBox = 'pokemon_list_box';
  static const String pokemonDetailBox = 'pokemon_detail_box';
  static const String favoritesBox = 'favorites_box';
  static const String pokemonListKey = 'pokemon_list';
  static const String favoritesKey = 'favorites';
}

/// Pagination constants
class PaginationConstants {
  PaginationConstants._();

  static const int pageSize = 20;
  static const double scrollThreshold = 0.9; // Trigger pagination at 90% scroll
}

/// Debounce constants
class DebounceConstants {
  DebounceConstants._();

  static const int searchDebounceMs = 500; // 500ms debounce for search
}

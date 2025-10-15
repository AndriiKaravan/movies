import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesNotifier extends StateNotifier<Set<int>> {
  static const String _favoritesKey = 'favorites';

  FavoritesNotifier() : super({}) {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoritesKey)?.map(int.parse).toSet() ?? {};
    state = favorites;
  }

  Future<void> toggleFavorite(int movieId) async {
    final prefs = await SharedPreferences.getInstance();
    final newFavorites = Set<int>.from(state);

    if (newFavorites.contains(movieId)) {
      newFavorites.remove(movieId);
    } else {
      newFavorites.add(movieId);
    }

    state = newFavorites;

    await prefs.setStringList(
      _favoritesKey,
      newFavorites.map((id) => id.toString()).toList(),
    );
  }

  bool isFavorite(int movieId) => state.contains(movieId);
}

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, Set<int>>((ref) {
  return FavoritesNotifier();
});

final isFavoriteProvider = Provider.family<bool, int>((ref, movieId) {
  final favorites = ref.watch(favoritesProvider);
  return favorites.contains(movieId);
});
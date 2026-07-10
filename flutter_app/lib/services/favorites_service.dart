import 'package:shared_preferences/shared_preferences.dart';

/// Gère la persistance locale des produits favoris avec SharedPreferences.
class FavoritesService {
  static const _key = 'favorite_produit_ids';

  /// Renvoie l'ensemble des identifiants de produits marqués favoris.
  static Future<Set<int>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_key) ?? [];
    return stored.map(int.parse).toSet();
  }

  /// Bascule l'état favori d'un produit et renvoie le nouvel état (true = ajouté).
  static Future<bool> toggleFavorite(int produitId) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = await getFavoriteIds();

    final isNowFavorite = !ids.contains(produitId);
    if (isNowFavorite) {
      ids.add(produitId);
    } else {
      ids.remove(produitId);
    }

    await prefs.setStringList(_key, ids.map((id) => id.toString()).toList());
    return isNowFavorite;
  }
}

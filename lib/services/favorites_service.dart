import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {

  static const String key =
      "favorite_diseases";

  static Future<List<String>>
      getFavorites() async {

    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getStringList(key) ?? [];
  }

  static Future<void> toggleFavorite(
      String disease) async {

    final prefs =
        await SharedPreferences.getInstance();

    List<String> favorites =
        prefs.getStringList(key) ?? [];

    if (favorites.contains(disease)) {

      favorites.remove(disease);

    } else {

      favorites.add(disease);
    }

    await prefs.setStringList(
      key,
      favorites,
    );
  }

  static Future<bool> isFavorite(
      String disease) async {

    final prefs =
        await SharedPreferences.getInstance();

    List<String> favorites =
        prefs.getStringList(key) ?? [];

    return favorites.contains(disease);
  }
}
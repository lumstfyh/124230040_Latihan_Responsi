import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/amiibo_model.dart';

class FavoriteManager {
  static const _key = 'favorites';

  static Future<List<Amiibo>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    return list.map((e) => Amiibo.fromJson(jsonDecode(e))).toList();
  }

  static Future<void> toggleFavorite(Amiibo amiibo) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];

    final encoded = jsonEncode(amiibo.toJson());
    if (list.contains(encoded)) {
      list.remove(encoded);
    } else {
      list.add(encoded);
    }

    prefs.setStringList(_key, list);
  }
}

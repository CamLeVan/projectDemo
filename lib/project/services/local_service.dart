import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalService {
  final String _cacheKey = 'products_cache';

  Future<void> cacheData(List<dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cacheKey, json.encode(data));
  }

  Future<List<dynamic>?> getCachedData() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey(_cacheKey)) return null;

    final dataString = prefs.getString(_cacheKey);
    return json.decode(dataString!) as List<dynamic>;
  }
}

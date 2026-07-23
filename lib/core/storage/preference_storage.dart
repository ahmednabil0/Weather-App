import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class PreferenceStorage {
  static const String _cachedWeatherKey = 'cached_weather';
  static const String _lastCachedCityKey = 'last_cached_city';

  late final SharedPreferences _preferences;

  Future<void> initialize() async {
    _preferences = await SharedPreferences.getInstance();
  }

  Future<bool> saveString(String key, String value) {
    return _preferences.setString(key, value);
  }

  String? getString(String key) {
    return _preferences.getString(key);
  }

  Future<bool> remove(String key) {
    return _preferences.remove(key);
  }

  Future<bool> saveCachedWeather(String city, Map<String, dynamic> payload) async {
    final cacheKey = city.trim().toLowerCase();
    final currentCache = _getRawCachedWeatherMap() ?? <String, dynamic>{};
    currentCache[cacheKey] = payload;
    final saved = await saveString(_cachedWeatherKey, jsonEncode(currentCache));
    await saveString(_lastCachedCityKey, cacheKey);
    return saved;
  }

  Map<String, dynamic>? getCachedWeather(String city) {
    final cacheKey = city.trim().toLowerCase();
    final currentCache = _getRawCachedWeatherMap();
    final cachedWeather = currentCache?[cacheKey];
    if (cachedWeather is Map<String, dynamic>) {
      return cachedWeather;
    }
    if (cachedWeather is Map) {
      return Map<String, dynamic>.from(cachedWeather);
    }
    return null;
  }

  Map<String, dynamic>? getLastCachedWeather() {
    final lastCity = getString(_lastCachedCityKey);
    final currentCache = _getRawCachedWeatherMap();
    if (lastCity == null || currentCache == null) {
      return null;
    }

    final lastWeatherRaw = currentCache[lastCity];
    if (lastWeatherRaw is Map<String, dynamic>) {
      return lastWeatherRaw;
    }
    if (lastWeatherRaw is Map) {
      return Map<String, dynamic>.from(lastWeatherRaw);
    }

    if (currentCache.isNotEmpty) {
      final firstEntry = currentCache.values.first;
      if (firstEntry is Map<String, dynamic>) {
        return firstEntry;
      }
      if (firstEntry is Map) {
        return Map<String, dynamic>.from(firstEntry);
      }
    }

    if (currentCache.isNotEmpty) {
      final firstEntry = currentCache.values.first;
      return firstEntry is Map<String, dynamic> ? firstEntry : null;
    }

    return null;
  }

  Map<String, dynamic>? _getRawCachedWeatherMap() {
    final cachedJson = getString(_cachedWeatherKey);
    if (cachedJson == null) {
      return null;
    }

    final decoded = jsonDecode(cachedJson);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    if (decoded is Map) {
      return Map<String, dynamic>.from(decoded);
    }
    return null;
  }
}


import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static bool hasKey(String key) => _prefs.containsKey(key);

  static dynamic read(String key) => _prefs.get(key);

  static String? getString(String key) => _prefs.getString(key);
  static Future<bool> saveString(String key, String value) =>
      _prefs.setString(key, value);

  static bool? getBool(String key) => _prefs.getBool(key);
  static Future<bool> saveBool(String key, bool value) =>
      _prefs.setBool(key, value);

  static int? getInt(String key) => _prefs.getInt(key);
  static Future<bool> saveInt(String key, int value) =>
      _prefs.setInt(key, value);

  static double? getDouble(String key) => _prefs.getDouble(key);
  static Future<bool> saveDouble(String key, double value) =>
      _prefs.setDouble(key, value);

  static List<String>? getStringList(String key) => _prefs.getStringList(key);
  static Future<bool> saveStringList(String key, List<String> value) =>
      _prefs.setStringList(key, value);

  static Future<bool> remove(String key) => _prefs.remove(key);
  static Future<bool> clear() => _prefs.clear();
}

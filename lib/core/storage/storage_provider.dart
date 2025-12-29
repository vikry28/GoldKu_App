import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'storage_provider.g.dart';

@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
}

@Riverpod(keepAlive: true)
class LocalStorage extends _$LocalStorage {
  @override
  SharedPreferences build() {
    return ref.watch(sharedPreferencesProvider);
  }

  // Generic Save
  Future<bool> save(String key, dynamic value) async {
    final prefs = state;
    if (value is String) return await prefs.setString(key, value);
    if (value is int) return await prefs.setInt(key, value);
    if (value is bool) return await prefs.setBool(key, value);
    if (value is double) return await prefs.setDouble(key, value);
    if (value is List<String>) return await prefs.setStringList(key, value);
    return false;
  }

  // Generic Read
  dynamic read(String key) {
    return state.get(key);
  }

  // Remove
  Future<bool> remove(String key) async {
    return await state.remove(key);
  }

  // Clear
  Future<bool> clear() async {
    return await state.clear();
  }
}

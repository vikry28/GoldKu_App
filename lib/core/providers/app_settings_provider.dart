import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../storage/local_storage.dart';
import '../constants/app_constants.dart';

part 'app_settings_provider.g.dart';

@riverpod
class AppSettings extends _$AppSettings {
  @override
  AppSettingsState build() {
    final langCode =
        LocalStorage.getString(AppConstants.storageKeyLanguage) ?? 'id';
    final isDark = LocalStorage.getBool(AppConstants.storageKeyTheme) ?? false;

    return AppSettingsState(
      locale: Locale(langCode),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
    );
  }

  Future<void> setLocale(Locale locale) async {
    state = state.copyWith(locale: locale);
    await LocalStorage.saveString(
      AppConstants.storageKeyLanguage,
      locale.languageCode,
    );
  }

  Future<void> toggleTheme() async {
    final nextTheme = state.themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    state = state.copyWith(themeMode: nextTheme);
    await LocalStorage.saveBool(
      AppConstants.storageKeyTheme,
      nextTheme == ThemeMode.dark,
    );
  }
}

class AppSettingsState {
  final Locale locale;
  final ThemeMode themeMode;

  AppSettingsState({required this.locale, required this.themeMode});

  AppSettingsState copyWith({Locale? locale, ThemeMode? themeMode}) {
    return AppSettingsState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}

import 'package:material_ui/material_ui.dart';
import '../../data/models/user_model.dart';

class AccountState {
  final UserModel? user;
  final bool isLoading;
  final String? error;

  final Locale locale;
  final ThemeMode themeMode;
  final String currency;

  final bool isBiometricEnabled;
  final bool isTwoFactorEnabled;
  final int cardThemeIndex;
  final String? deviceName;

  AccountState({
    this.user,
    this.isLoading = false,
    this.error,
    required this.locale,
    required this.themeMode,
    this.currency = 'IDR',
    this.isBiometricEnabled = false,
    this.isTwoFactorEnabled = false,
    this.cardThemeIndex = 0,
    this.deviceName,
  });

  AccountState copyWith({
    UserModel? user,
    bool? isLoading,
    String? error,
    Locale? locale,
    ThemeMode? themeMode,
    String? currency,
    bool? isBiometricEnabled,
    bool? isTwoFactorEnabled,
    int? cardThemeIndex,
    String? deviceName,
  }) {
    return AccountState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
      currency: currency ?? this.currency,
      isBiometricEnabled: isBiometricEnabled ?? this.isBiometricEnabled,
      isTwoFactorEnabled: isTwoFactorEnabled ?? this.isTwoFactorEnabled,
      cardThemeIndex: cardThemeIndex ?? this.cardThemeIndex,
      deviceName: deviceName ?? this.deviceName,
    );
  }
}

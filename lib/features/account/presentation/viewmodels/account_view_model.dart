import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/storage/local_storage.dart';
import '../../../../core/constants/app_constants.dart';
import '../../data/services/biometric_service.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../data/models/user_model.dart';
import 'account_di.dart';
import '../state/account_state.dart';

part 'account_view_model.g.dart';

@riverpod
class AccountViewModel extends _$AccountViewModel {
  @override
  AccountState build() {
    final langCode =
        LocalStorage.getString(AppConstants.storageKeyLanguage) ?? 'en';
    final isDark = LocalStorage.getBool(AppConstants.storageKeyTheme) ?? false;
    final currency =
        LocalStorage.getString(AppConstants.storageKeyCurrency) ?? 'IDR';
    final isBiometricEnabled =
        LocalStorage.getBool(AppConstants.storageKeyBiometric) ?? false;
    final cardThemeIndex =
        LocalStorage.getInt(AppConstants.storageKeyCardTheme) ?? 0;

    // Initialize state
    final initialState = AccountState(
      locale: Locale(langCode),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      currency: currency,
      isBiometricEnabled: isBiometricEnabled,
      cardThemeIndex: cardThemeIndex,
    );

    // Listen to Auth changes to fetch user profile when logged in
    ref.listen(authViewModelProvider, (previous, next) {
      next.whenData((user) {
        if (user != null) {
          // If we have a user now, fetch profile
          fetchUserProfile(user.id);
        } else {
          // If user logged out, clear profile
          state = state.copyWith(user: null);
        }
      });
    });

    // Check if user is already logged in on initial build
    final authState = ref.read(authViewModelProvider);
    if (authState.hasValue && authState.value != null) {
      // Schedule fetch for next frame
      Future.microtask(() => fetchUserProfile(authState.value!.id));
    }

    return initialState;
  }

  Future<void> fetchUserProfile(String uid) async {
    // Only set loading if we don't have data yet
    if (state.user == null) {
      state = state.copyWith(isLoading: true);
    }

    try {
      var user = await ref.read(accountRepositoryProvider).getUserProfile(uid);

      // Fallback if Firestore document doesn't exist yet
      if (user == null) {
        final authUser = ref.read(authViewModelProvider).asData?.value;
        if (authUser != null && authUser.id == uid) {
          // Create temporary model from Auth data
          user = UserModel(
            id: uid,
            email: authUser.email,
            name: authUser.name,
            photoUrl: authUser.photoUrl,
            phoneNumber: authUser.phoneNumber,
          );
        }
      }

      state = state.copyWith(user: user, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> updateProfile(UserModel user) async {
    state = state.copyWith(isLoading: true);
    try {
      await ref.read(accountRepositoryProvider).updateUserProfile(user);
      state = state.copyWith(user: user, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> setLocale(Locale locale) async {
    final currency = locale.languageCode == 'id' ? 'IDR' : 'USD';
    state = state.copyWith(locale: locale, currency: currency);
    await LocalStorage.saveString(
      AppConstants.storageKeyLanguage,
      locale.languageCode,
    );
    await LocalStorage.saveString(AppConstants.storageKeyCurrency, currency);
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

  Future<void> setCurrency(String currency) async {
    state = state.copyWith(currency: currency);
    await LocalStorage.saveString(AppConstants.storageKeyCurrency, currency);
  }

  Future<void> toggleBiometric() async {
    try {
      final auth = BiometricService();
      final canCheck = await auth.canCheckBiometrics();

      if (!canCheck) {
        state = state.copyWith(
          error: 'Biometrics not available on this device',
        );
        return;
      }

      final authenticated = await auth.authenticate(
        reason: state.isBiometricEnabled
            ? 'Confirm to disable biometrics'
            : 'Confirm to enable biometrics',
      );

      if (authenticated) {
        final newValue = !state.isBiometricEnabled;
        state = state.copyWith(isBiometricEnabled: newValue);
        await LocalStorage.saveBool(AppConstants.storageKeyBiometric, newValue);
      }
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> updateProfilePhoto(String sourcePath) async {
    if (state.user == null) return;

    state = state.copyWith(isLoading: true);
    try {
      // Upload to Firebase Storage
      final downloadUrl = await ref
          .read(accountRepositoryProvider)
          .uploadProfilePhoto(state.user!.id, sourcePath);

      // Update user profile with new photo URL
      final updatedUser = state.user!.copyWith(photoUrl: downloadUrl);
      await updateProfile(updatedUser);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> removeProfilePhoto() async {
    if (state.user == null) return;

    state = state.copyWith(isLoading: true);
    try {
      final updatedUser = state.user!.copyWith(photoUrl: null);
      await updateProfile(updatedUser);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> setCardTheme(int index) async {
    state = state.copyWith(cardThemeIndex: index);
    await LocalStorage.saveInt(AppConstants.storageKeyCardTheme, index);
  }
}

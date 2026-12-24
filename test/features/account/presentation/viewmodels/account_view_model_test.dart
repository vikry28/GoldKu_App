import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_view_model.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_di.dart';
import 'package:goldku_app/features/account/data/models/user_model.dart';
import 'package:goldku_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:goldku_app/features/auth/domain/entities/user_entity.dart';
import 'package:goldku_app/core/storage/local_storage.dart';
import 'package:goldku_app/core/constants/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../helpers/test_mocks.dart';

void main() {
  late MockGetUserProfileUseCase mockGetUserProfileUseCase;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({
      AppConstants.storageKeyLanguage: 'id',
      AppConstants.storageKeyTheme: true,
      AppConstants.storageKeyCurrency: 'IDR',
    });
    await LocalStorage.init();
  });

  setUp(() {
    mockGetUserProfileUseCase = MockGetUserProfileUseCase();
    registerFallbackValue(const Locale('en'));
  });

  ProviderContainer createContainer({UserEntity? user}) {
    return ProviderContainer(
      overrides: [
        authViewModelProvider.overrideWith(() => FakeAuthViewModel(user)),
        getUserProfileUseCaseProvider.overrideWithValue(
          mockGetUserProfileUseCase,
        ),
      ],
    );
  }

  group('AccountViewModel', () {
    test('initial state should load from LocalStorage', () async {
      final container = createContainer();
      final state = container.read(accountViewModelProvider);

      expect(state.locale.languageCode, 'id');
      expect(state.themeMode, ThemeMode.dark);
      expect(state.currency, 'IDR');
    });

    test('fetchUserProfile should update state on success', () async {
      final userModel = UserModel(
        id: '123',
        email: 'test@example.com',
        name: 'Test Name',
      );
      when(
        () => mockGetUserProfileUseCase.execute('123'),
      ).thenAnswer((_) async => userModel);

      final container = createContainer();
      final notifier = container.read(accountViewModelProvider.notifier);

      await notifier.fetchUserProfile('123');

      expect(container.read(accountViewModelProvider).user, userModel);
      expect(container.read(accountViewModelProvider).isLoading, false);
    });

    test('setLocale should update state and save to storage', () async {
      final container = createContainer();
      final notifier = container.read(accountViewModelProvider.notifier);

      await notifier.setLocale(const Locale('en'));

      expect(
        container.read(accountViewModelProvider).locale.languageCode,
        'en',
      );
      expect(container.read(accountViewModelProvider).currency, 'USD');
      expect(LocalStorage.getString(AppConstants.storageKeyLanguage), 'en');
    });

    test('toggleTheme should update state and save to storage', () async {
      final container = createContainer();
      final notifier = container.read(accountViewModelProvider.notifier);

      final initialMode = container.read(accountViewModelProvider).themeMode;
      await notifier.toggleTheme();

      final expectedMode = initialMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
      expect(container.read(accountViewModelProvider).themeMode, expectedMode);
    });
  });
}

class FakeAuthViewModel extends AuthViewModel {
  final UserEntity? _user;
  FakeAuthViewModel(this._user);

  @override
  Stream<UserEntity?> build() => Stream.value(_user);
}

import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/app.dart';
import 'package:goldku_app/core/storage/local_storage.dart';
import 'package:goldku_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:goldku_app/features/auth/domain/entities/user_entity.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_view_model.dart';
import 'package:goldku_app/features/account/presentation/state/account_state.dart';
import 'package:goldku_app/core/router/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Initialize LocalStorage for testing
    SharedPreferences.setMockInitialValues({});
    await LocalStorage.init();

    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authViewModelProvider.overrideWith(() => FakeAuthViewModel()),
          accountViewModelProvider.overrideWith(() => FakeAccountViewModel()),
          // Override router to avoid FirebaseAnalytics
          appRouterProvider.overrideWithValue(
            GoRouter(
              initialLocation: '/',
              routes: [
                GoRoute(
                  path: '/',
                  builder: (context, state) =>
                      const Scaffold(body: Text('Home')),
                ),
              ],
            ),
          ),
        ],
        child: const MyApp(),
      ),
    );

    // Basic check that the app starts
    expect(find.byType(MyApp), findsOneWidget);
  });
}

class FakeAuthViewModel extends AuthViewModel {
  @override
  Stream<UserEntity?> build() => Stream.value(null);
}

class FakeAccountViewModel extends AccountViewModel {
  @override
  AccountState build() {
    return AccountState(
      locale: const Locale('en'),
      themeMode: ThemeMode.light,
      currency: 'USD',
    );
  }
}

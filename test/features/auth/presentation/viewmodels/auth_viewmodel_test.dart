import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/features/auth/domain/entities/user_entity.dart';
import 'package:goldku_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:goldku_app/features/auth/data/repositories/firebase_auth_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rxdart/rxdart.dart';
import 'package:goldku_app/core/providers/firebase_providers.dart';
import '../../../../helpers/test_mocks.dart';

class FallbackUserEntity extends Fake implements UserEntity {}

void main() {
  setUpAll(() {
    registerFallbackValue(FallbackUserEntity());
  });

  late MockAuthRepository mockAuthRepository;
  late MockFirebaseMessaging mockFirebaseMessaging;
  late BehaviorSubject<UserEntity?> authStateController;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockFirebaseMessaging = MockFirebaseMessaging();
    authStateController = BehaviorSubject<UserEntity?>();

    when(
      () => mockAuthRepository.authStateChanges,
    ).thenAnswer((_) => authStateController.stream);
    when(
      () => mockFirebaseMessaging.getToken(),
    ).thenAnswer((_) async => 'test-token');

    when(
      () => mockAuthRepository.updateFcmToken(any()),
    ).thenAnswer((_) async => {});
    when(
      () => mockAuthRepository.getUserProfile(any()),
    ).thenAnswer((_) async => null);
    when(
      () => mockAuthRepository.saveUserData(
        any(),
        name: any(named: 'name'),
        outlet: any(named: 'outlet'),
      ),
    ).thenAnswer((_) async => {});
  });

  tearDown(() {
    authStateController.close();
  });

  ProviderContainer createContainer() {
    return ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(mockAuthRepository),
        firebaseMessagingProvider.overrideWithValue(mockFirebaseMessaging),
      ],
    );
  }

  group('AuthViewModel', () {
    test('initial state should emit null when stream emits null', () async {
      final container = createContainer();
      authStateController.add(null);

      UserEntity? result;
      bool setsResult = false;
      final sub = container.listen(authViewModelProvider, (prev, next) {
        if (!next.isLoading) {
          result = next.value;
          setsResult = true;
        }
      });

      // Wait a bit for stream to propagate
      await Future.delayed(const Duration(milliseconds: 100));

      expect(setsResult, true);
      expect(result, null);
      sub.close();
      container.dispose();
    });

    test('signInWithEmail should update state on success', () async {
      final user = UserEntity(
        id: '1',
        email: 'test@test.com',
        name: 'Test Member',
      );

      final container = createContainer();
      authStateController.add(null);

      when(
        () => mockAuthRepository.signInWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async {
        authStateController.add(user);
        return user;
      });

      when(
        () => mockAuthRepository.getUserProfile('1'),
      ).thenAnswer((_) async => user);

      final notifier = container.read(authViewModelProvider.notifier);
      await notifier.signInWithEmail('test@test.com', 'password');

      await Future.delayed(const Duration(milliseconds: 100));
      final state = container.read(authViewModelProvider).value;
      expect(state, user);

      container.dispose();
    });

    test('signOut should update state with null', () async {
      final container = createContainer();
      authStateController.add(null);

      when(() => mockAuthRepository.signOut()).thenAnswer((_) async {
        authStateController.add(null);
      });

      final notifier = container.read(authViewModelProvider.notifier);
      await notifier.signOut();

      await Future.delayed(const Duration(milliseconds: 100));
      final state = container.read(authViewModelProvider).value;
      expect(state, null);

      container.dispose();
    });
    group('AuthViewModel Registration and Reset', () {
      test('signUpWithEmail should update state on success', () async {
        final user = UserEntity(
          id: '2',
          email: 'new@test.com',
          name: 'New User',
        );

        final container = createContainer();
        authStateController.add(null);

        when(
          () => mockAuthRepository.signUpWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
            name: any(named: 'name'),
          ),
        ).thenAnswer((_) async {
          authStateController.add(user);
          return user;
        });

        when(
          () => mockAuthRepository.getUserProfile('2'),
        ).thenAnswer((_) async => user);

        final notifier = container.read(authViewModelProvider.notifier);
        await notifier.signUpWithEmail(
          'test@example.com',
          'password123',
          'Test User',
          'GoldKu Central (Jakarta)',
        );

        await Future.delayed(const Duration(milliseconds: 100));
        final finalState = container.read(authViewModelProvider).value;
        expect(finalState, user);
        container.dispose();
      });

      test('sendPasswordResetEmail should call repository', () async {
        final container = createContainer();
        when(
          () => mockAuthRepository.sendPasswordResetEmail(any()),
        ).thenAnswer((_) async => {});

        final notifier = container.read(authViewModelProvider.notifier);
        await notifier.sendPasswordResetEmail('test@test.com');

        verify(
          () => mockAuthRepository.sendPasswordResetEmail('test@test.com'),
        ).called(1);
        container.dispose();
      });
    });
  });
}

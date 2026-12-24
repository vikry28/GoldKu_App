import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/features/education/presentation/viewmodels/education_action_viewmodel.dart';
import 'package:goldku_app/features/education/presentation/viewmodels/education_di.dart';
import 'package:goldku_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:goldku_app/features/auth/domain/entities/user_entity.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../helpers/test_mocks.dart';

void main() {
  late MockWatchIsLikedUseCase mockWatchIsLikedUseCase;
  late MockWatchIsSavedUseCase mockWatchIsSavedUseCase;
  late MockToggleLikeUseCase mockToggleLikeUseCase;
  late MockToggleSaveUseCase mockToggleSaveUseCase;

  const testArticleId = 'test-article-123';
  final testUser = UserEntity(
    id: 'user-123',
    email: 'test@example.com',
    name: 'Test User',
  );

  setUp(() {
    mockWatchIsLikedUseCase = MockWatchIsLikedUseCase();
    mockWatchIsSavedUseCase = MockWatchIsSavedUseCase();
    mockToggleLikeUseCase = MockToggleLikeUseCase();
    mockToggleSaveUseCase = MockToggleSaveUseCase();
  });

  ProviderContainer createContainer({UserEntity? user}) {
    return ProviderContainer(
      overrides: [
        authViewModelProvider.overrideWith(() => FakeAuthViewModel(user)),
        watchIsLikedUseCaseProvider.overrideWithValue(mockWatchIsLikedUseCase),
        watchIsSavedUseCaseProvider.overrideWithValue(mockWatchIsSavedUseCase),
        toggleLikeUseCaseProvider.overrideWithValue(mockToggleLikeUseCase),
        toggleSaveUseCaseProvider.overrideWithValue(mockToggleSaveUseCase),
      ],
    );
  }

  group('EducationActionViewModel', () {
    test('build should return liked and saved status', () async {
      when(
        () => mockWatchIsLikedUseCase.execute(testArticleId, testUser.id),
      ).thenAnswer((_) => Stream.value(true));
      when(
        () => mockWatchIsSavedUseCase.execute(testArticleId, testUser.id),
      ).thenAnswer((_) => Stream.value(false));

      final container = createContainer(user: testUser);

      final subscription = container.listen(
        educationActionViewModelProvider(testArticleId),
        (previous, next) {},
      );

      await Future.delayed(const Duration(milliseconds: 500));

      final state = container.read(
        educationActionViewModelProvider(testArticleId),
      );

      expect(state.value?['liked'], true);
      expect(state.value?['saved'], false);

      subscription.close();
    });

    test('toggleLike should call UseCase if user is logged in', () async {
      when(
        () => mockWatchIsLikedUseCase.execute(testArticleId, testUser.id),
      ).thenAnswer((_) => Stream.value(false));
      when(
        () => mockWatchIsSavedUseCase.execute(testArticleId, testUser.id),
      ).thenAnswer((_) => Stream.value(false));
      when(
        () => mockToggleLikeUseCase.execute(testArticleId, testUser.id),
      ).thenAnswer((_) async => {});

      final container = createContainer(user: testUser);

      container.listen(authViewModelProvider, (p, n) {});
      container.read(educationActionViewModelProvider(testArticleId));
      await Future.delayed(const Duration(milliseconds: 500));

      final notifier = container.read(
        educationActionViewModelProvider(testArticleId).notifier,
      );

      await notifier.toggleLike();

      verify(
        () => mockToggleLikeUseCase.execute(testArticleId, testUser.id),
      ).called(1);
    });

    test('toggleSave should call UseCase if user is logged in', () async {
      when(
        () => mockWatchIsLikedUseCase.execute(testArticleId, testUser.id),
      ).thenAnswer((_) => Stream.value(false));
      when(
        () => mockWatchIsSavedUseCase.execute(testArticleId, testUser.id),
      ).thenAnswer((_) => Stream.value(false));
      when(
        () => mockToggleSaveUseCase.execute(testArticleId, testUser.id),
      ).thenAnswer((_) async => {});

      final container = createContainer(user: testUser);

      container.listen(authViewModelProvider, (p, n) {});
      container.read(educationActionViewModelProvider(testArticleId));
      await Future.delayed(const Duration(milliseconds: 500));

      final notifier = container.read(
        educationActionViewModelProvider(testArticleId).notifier,
      );

      await notifier.toggleSave();

      verify(
        () => mockToggleSaveUseCase.execute(testArticleId, testUser.id),
      ).called(1);
    });
  });
}

class FakeAuthViewModel extends AuthViewModel {
  final UserEntity? _user;
  FakeAuthViewModel(this._user);

  @override
  Stream<UserEntity?> build() async* {
    yield _user;
  }
}

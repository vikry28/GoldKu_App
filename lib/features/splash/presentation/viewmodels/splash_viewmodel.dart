import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/usecases/check_onboarding_status_usecase.dart';

part 'splash_viewmodel.g.dart';

@riverpod
class SplashViewModel extends _$SplashViewModel {
  @override
  FutureOr<void> build() {
    // Initial state logic if needed
  }

  bool checkOnboardingStatus() {
    final useCase = ref.read(checkOnboardingStatusUseCaseProvider);
    return useCase();
  }
}

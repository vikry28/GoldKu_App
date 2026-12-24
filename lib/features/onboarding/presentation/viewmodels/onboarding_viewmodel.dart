import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/usecases/complete_onboarding_usecase.dart';

part 'onboarding_viewmodel.g.dart';

@riverpod
class OnboardingViewModel extends _$OnboardingViewModel {
  @override
  FutureOr<void> build() {
    // Initial state
  }

  Future<void> completeOnboarding() async {
    state = const AsyncValue.loading();
    try {
      final useCase = ref.read(completeOnboardingUseCaseProvider);
      await useCase();
      if (ref.mounted) {
        state = const AsyncValue.data(null);
      }
    } catch (e, st) {
      if (ref.mounted) {
        state = AsyncValue.error(e, st);
      }
    }
  }
}

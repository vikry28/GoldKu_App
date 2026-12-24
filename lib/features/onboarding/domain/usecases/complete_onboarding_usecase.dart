import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../repositories/onboarding_repository.dart';
import '../../data/repositories/onboarding_repository_impl.dart';

part 'complete_onboarding_usecase.g.dart';

class CompleteOnboardingUseCase {
  final OnboardingRepository _repository;

  CompleteOnboardingUseCase(this._repository);

  Future<void> call() async {
    await _repository.completeOnboarding();
  }
}

@riverpod
CompleteOnboardingUseCase completeOnboardingUseCase(Ref ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return CompleteOnboardingUseCase(repository);
}

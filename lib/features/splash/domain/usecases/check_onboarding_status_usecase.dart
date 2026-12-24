import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../repositories/splash_repository.dart';
import '../../data/repositories/splash_repository_impl.dart';

part 'check_onboarding_status_usecase.g.dart';

class CheckOnboardingStatusUseCase {
  final SplashRepository _repository;

  CheckOnboardingStatusUseCase(this._repository);

  bool call() {
    return _repository.getOnboardingStatus();
  }
}

@riverpod
CheckOnboardingStatusUseCase checkOnboardingStatusUseCase(Ref ref) {
  final repository = ref.watch(splashRepositoryProvider);
  return CheckOnboardingStatusUseCase(repository);
}

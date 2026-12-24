import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/storage/local_storage.dart';
import '../../domain/repositories/onboarding_repository.dart';

part 'onboarding_repository_impl.g.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  @override
  Future<void> completeOnboarding() async {
    await LocalStorage.saveBool('onboarding_completed', true);
  }
}

@riverpod
OnboardingRepository onboardingRepository(Ref ref) {
  return OnboardingRepositoryImpl();
}

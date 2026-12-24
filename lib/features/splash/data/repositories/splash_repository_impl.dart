import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/storage/local_storage.dart';
import '../../domain/repositories/splash_repository.dart';

part 'splash_repository_impl.g.dart';

class SplashRepositoryImpl implements SplashRepository {
  @override
  bool getOnboardingStatus() {
    return LocalStorage.getBool('onboarding_completed') ?? false;
  }
}

@riverpod
SplashRepository splashRepository(Ref ref) {
  return SplashRepositoryImpl();
}

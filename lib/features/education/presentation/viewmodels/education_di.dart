import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repositories/education_repository.dart';
import '../../domain/usecases/education_usecases.dart';
import '../../data/repositories/firebase_education_repository.dart';

part 'education_di.g.dart';

@riverpod
EducationRepository educationRepository(Ref ref) {
  return FirebaseEducationRepository();
}

@riverpod
WatchArticlesUseCase watchArticlesUseCase(Ref ref) {
  final repository = ref.watch(educationRepositoryProvider);
  return WatchArticlesUseCase(repository);
}

@riverpod
ToggleLikeUseCase toggleLikeUseCase(Ref ref) {
  final repository = ref.watch(educationRepositoryProvider);
  return ToggleLikeUseCase(repository);
}

@riverpod
ToggleSaveUseCase toggleSaveUseCase(Ref ref) {
  final repository = ref.watch(educationRepositoryProvider);
  return ToggleSaveUseCase(repository);
}

@riverpod
WatchIsLikedUseCase watchIsLikedUseCase(Ref ref) {
  final repository = ref.watch(educationRepositoryProvider);
  return WatchIsLikedUseCase(repository);
}

@riverpod
WatchIsSavedUseCase watchIsSavedUseCase(Ref ref) {
  final repository = ref.watch(educationRepositoryProvider);
  return WatchIsSavedUseCase(repository);
}

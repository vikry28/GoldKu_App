import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import 'education_viewmodel.dart';

part 'education_action_viewmodel.g.dart';

@riverpod
Stream<bool> watchIsLiked(Ref ref, String articleId) {
  final user = ref.watch(authViewModelProvider).value;
  if (user == null) return Stream.value(false);
  return ref
      .watch(educationRepositoryProvider)
      .watchIsLiked(articleId, user.id);
}

@riverpod
Stream<bool> watchIsSaved(Ref ref, String articleId) {
  final user = ref.watch(authViewModelProvider).value;
  if (user == null) return Stream.value(false);
  return ref
      .watch(educationRepositoryProvider)
      .watchIsSaved(articleId, user.id);
}

@riverpod
class EducationActionViewModel extends _$EducationActionViewModel {
  @override
  AsyncValue<Map<String, bool>> build(String articleId) {
    final isLiked = ref.watch(watchIsLikedProvider(articleId)).value ?? false;
    final isSaved = ref.watch(watchIsSavedProvider(articleId)).value ?? false;

    return AsyncValue.data({'liked': isLiked, 'saved': isSaved});
  }

  Future<void> toggleLike() async {
    final user = ref.read(authViewModelProvider).value;
    if (user == null) return;

    final repository = ref.read(educationRepositoryProvider);
    await repository.toggleLike(articleId, user.id);
  }

  Future<void> toggleSave() async {
    final user = ref.read(authViewModelProvider).value;
    if (user == null) return;

    final repository = ref.read(educationRepositoryProvider);
    await repository.toggleSave(articleId, user.id);
  }
}

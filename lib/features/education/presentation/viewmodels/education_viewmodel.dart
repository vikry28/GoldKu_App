import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/education_article.dart';
import '../../domain/repositories/education_repository.dart';
import '../../data/repositories/firebase_education_repository.dart';
import '../state/education_state.dart';

part 'education_viewmodel.g.dart';

@riverpod
EducationRepository educationRepository(Ref ref) {
  return FirebaseEducationRepository();
}

@riverpod
class EducationViewModel extends _$EducationViewModel {
  EducationRepository get _repository => ref.read(educationRepositoryProvider);

  @override
  Future<EducationState> build() async {
    // repository accessed via getter when needed

    // Load initial data
    final featured = await _repository.getFeaturedArticles();
    final allArticles = await _repository.getArticles();

    return EducationState(
      featuredArticles: featured,
      articles: allArticles,
      selectedCategory: EducationCategory.all,
      isLoading: false,
    );
  }

  Future<void> filterByCategory(EducationCategory category) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      // Keep featured as is, only update article list
      final currentFeatured = state.value?.featuredArticles ?? [];

      final newArticles = await _repository.getArticlesByCategory(category);

      return EducationState(
        featuredArticles: currentFeatured,
        articles: newArticles,
        selectedCategory: category,
        isLoading: false,
      );
    });
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    // Re-run build logic basically
    ref.invalidateSelf();
    await future;
  }
}

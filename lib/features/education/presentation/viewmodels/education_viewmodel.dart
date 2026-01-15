import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/education_article.dart';
import '../../domain/repositories/education_repository.dart';
import '../../data/repositories/firebase_education_repository.dart';
import '../../data/datasources/education_dummy_data.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../state/education_state.dart';

part 'education_viewmodel.g.dart';

@riverpod
EducationRepository educationRepository(Ref ref) {
  return FirebaseEducationRepository();
}

@riverpod
class EducationCategoryNotifier extends _$EducationCategoryNotifier {
  @override
  EducationCategory build() => EducationCategory.all;
  void set(EducationCategory category) => state = category;
}

@riverpod
class EducationSearchNotifier extends _$EducationSearchNotifier {
  @override
  String build() => '';
  void set(String query) => state = query;
}

@riverpod
Stream<List<EducationArticle>> educationArticlesStream(Ref ref) {
  return ref.watch(educationRepositoryProvider).watchArticles();
}

@riverpod
class EducationViewModel extends _$EducationViewModel {
  @override
  EducationState build() {
    final category = ref.watch(educationCategoryProvider);
    final query = ref.watch(educationSearchProvider);
    final articlesAsync = ref.watch(educationArticlesStreamProvider);
    final locale = ref.watch(accountViewModelProvider).locale;

    return articlesAsync.when(
      data: (articles) {
        var allArticles = articles;

        // Use dummy data if database is empty
        if (allArticles.isEmpty) {
          final lang = locale.languageCode;
          allArticles = EducationDummyData.getArticles(lang);
        }

        final featured = allArticles.where((a) => a.isFeatured).toList();
        final filteredList = _applyFilters(allArticles, category, query);

        return EducationState(
          featuredArticles: featured,
          articles: filteredList,
          selectedCategory: category,
          isLoading: false,
          searchQuery: query,
        );
      },
      loading: () => EducationState(
        selectedCategory: category,
        isLoading: true,
        searchQuery: query,
      ),
      error: (e, st) => EducationState(
        selectedCategory: category,
        isLoading: false,
        searchQuery: query,
      ),
    );
  }

  List<EducationArticle> _applyFilters(
    List<EducationArticle> list,
    EducationCategory category,
    String query,
  ) {
    var filtered = list;
    if (category != EducationCategory.all) {
      filtered = filtered.where((a) => a.category == category).toList();
    }
    if (query.isNotEmpty) {
      final q = query.toLowerCase();
      filtered = filtered
          .where(
            (a) =>
                a.title.toLowerCase().contains(q) ||
                a.description.toLowerCase().contains(q),
          )
          .toList();
    }
    return filtered;
  }

  void filterByCategory(EducationCategory category) {
    ref.read(educationCategoryProvider.notifier).set(category);
  }

  void setSearchQuery(String query) {
    ref.read(educationSearchProvider.notifier).set(query);
  }

  Future<void> refresh() async {
    ref.invalidate(educationArticlesStreamProvider);
  }
}

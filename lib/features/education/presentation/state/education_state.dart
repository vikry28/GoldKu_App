import '../../domain/entities/education_article.dart';

class EducationState {
  final List<EducationArticle> featuredArticles;
  final List<EducationArticle> articles;
  final EducationCategory selectedCategory;
  final bool isLoading;
  final String searchQuery;

  EducationState({
    this.featuredArticles = const [],
    this.articles = const [],
    this.selectedCategory = EducationCategory.all,
    this.isLoading = true,
    this.searchQuery = '',
  });

  EducationState copyWith({
    List<EducationArticle>? featuredArticles,
    List<EducationArticle>? articles,
    EducationCategory? selectedCategory,
    bool? isLoading,
    String? searchQuery,
  }) {
    return EducationState(
      featuredArticles: featuredArticles ?? this.featuredArticles,
      articles: articles ?? this.articles,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      isLoading: isLoading ?? this.isLoading,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

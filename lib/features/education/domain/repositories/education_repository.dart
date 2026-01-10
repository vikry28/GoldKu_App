import '../entities/education_article.dart';

abstract class EducationRepository {
  Future<List<EducationArticle>> getArticles();
  Future<List<EducationArticle>> getFeaturedArticles();
  Future<List<EducationArticle>> getArticlesByCategory(
    EducationCategory category,
  );
}

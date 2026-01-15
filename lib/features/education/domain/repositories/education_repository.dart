import '../entities/education_article.dart';

abstract class EducationRepository {
  Future<List<EducationArticle>> getArticles();
  Future<List<EducationArticle>> getFeaturedArticles();
  Future<List<EducationArticle>> getArticlesByCategory(
    EducationCategory category,
  );
  Stream<List<EducationArticle>> watchArticles();

  Future<void> toggleLike(String articleId, String userId);
  Future<void> toggleSave(String articleId, String userId);
  Stream<bool> watchIsLiked(String articleId, String userId);
  Stream<bool> watchIsSaved(String articleId, String userId);
}

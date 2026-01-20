import '../repositories/education_repository.dart';
import '../entities/education_article.dart';

class WatchArticlesUseCase {
  final EducationRepository repository;
  WatchArticlesUseCase(this.repository);

  Stream<List<EducationArticle>> execute() {
    return repository.watchArticles();
  }
}

class ToggleLikeUseCase {
  final EducationRepository repository;
  ToggleLikeUseCase(this.repository);

  Future<void> execute(String articleId, String userId) {
    return repository.toggleLike(articleId, userId);
  }
}

class ToggleSaveUseCase {
  final EducationRepository repository;
  ToggleSaveUseCase(this.repository);

  Future<void> execute(String articleId, String userId) {
    return repository.toggleSave(articleId, userId);
  }
}

class WatchIsLikedUseCase {
  final EducationRepository repository;
  WatchIsLikedUseCase(this.repository);

  Stream<bool> execute(String articleId, String userId) {
    return repository.watchIsLiked(articleId, userId);
  }
}

class WatchIsSavedUseCase {
  final EducationRepository repository;
  WatchIsSavedUseCase(this.repository);

  Stream<bool> execute(String articleId, String userId) {
    return repository.watchIsSaved(articleId, userId);
  }
}

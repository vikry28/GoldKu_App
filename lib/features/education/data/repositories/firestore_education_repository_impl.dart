import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/education_article.dart';
import '../../domain/repositories/education_repository.dart';
import '../models/education_article_model.dart';

class FirestoreEducationRepositoryImpl implements EducationRepository {
  final FirebaseFirestore _firestore;

  FirestoreEducationRepositoryImpl(this._firestore);

  @override
  Future<List<EducationArticle>> getArticles() async {
    final snapshot = await _firestore
        .collection('education_articles')
        .orderBy('publishedAt', descending: true)
        .get();
    return snapshot.docs
        .map((doc) => EducationArticleModel.fromJson(doc.data(), doc.id))
        .toList();
  }

  @override
  Future<List<EducationArticle>> getArticlesByCategory(
    EducationCategory category,
  ) async {
    if (category == EducationCategory.all) return getArticles();

    final snapshot = await _firestore
        .collection('education_articles')
        .where('category', isEqualTo: category.name)
        .orderBy('publishedAt', descending: true)
        .get();
    return snapshot.docs
        .map((doc) => EducationArticleModel.fromJson(doc.data(), doc.id))
        .toList();
  }

  @override
  Future<List<EducationArticle>> getFeaturedArticles() async {
    final snapshot = await _firestore
        .collection('education_articles')
        .where('isFeatured', isEqualTo: true)
        .orderBy('publishedAt', descending: true)
        .get();
    return snapshot.docs
        .map((doc) => EducationArticleModel.fromJson(doc.data(), doc.id))
        .toList();
  }
}

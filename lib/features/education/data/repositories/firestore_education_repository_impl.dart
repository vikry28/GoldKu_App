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

  @override
  Stream<List<EducationArticle>> watchArticles() {
    return _firestore
        .collection('education_articles')
        .orderBy('publishedAt', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => EducationArticleModel.fromJson(doc.data(), doc.id))
              .toList(),
        );
  }

  @override
  Future<void> toggleLike(String articleId, String userId) async {
    final ref = _firestore
        .collection('users')
        .doc(userId)
        .collection('education_actions')
        .doc(articleId);

    final doc = await ref.get();
    if (doc.exists) {
      final isLiked = doc.data()?['isLiked'] ?? false;
      await ref.set({'isLiked': !isLiked}, SetOptions(merge: true));
    } else {
      await ref.set({'isLiked': true}, SetOptions(merge: true));
    }
  }

  @override
  Future<void> toggleSave(String articleId, String userId) async {
    final ref = _firestore
        .collection('users')
        .doc(userId)
        .collection('education_actions')
        .doc(articleId);

    final doc = await ref.get();
    if (doc.exists) {
      final isSaved = doc.data()?['isSaved'] ?? false;
      await ref.set({'isSaved': !isSaved}, SetOptions(merge: true));
    } else {
      await ref.set({'isSaved': true}, SetOptions(merge: true));
    }
  }

  @override
  Stream<bool> watchIsLiked(String articleId, String userId) {
    if (userId.isEmpty) return Stream.value(false);
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('education_actions')
        .doc(articleId)
        .snapshots()
        .map((doc) => doc.data()?['isLiked'] ?? false);
  }

  @override
  Stream<bool> watchIsSaved(String articleId, String userId) {
    if (userId.isEmpty) return Stream.value(false);
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('education_actions')
        .doc(articleId)
        .snapshots()
        .map((doc) => doc.data()?['isSaved'] ?? false);
  }
}

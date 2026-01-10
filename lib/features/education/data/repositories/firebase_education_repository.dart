import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/education_article.dart';
import '../../domain/repositories/education_repository.dart';

class FirebaseEducationRepository implements EducationRepository {
  final FirebaseFirestore _firestore;

  FirebaseEducationRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  EducationCategory _parseCategory(String? s) {
    switch (s) {
      case 'basics':
        return EducationCategory.basics;
      case 'analysis':
        return EducationCategory.analysis;
      case 'strategies':
        return EducationCategory.strategies;
      case 'news':
        return EducationCategory.news;
      case 'tips':
        return EducationCategory.tips;
      default:
        return EducationCategory.all;
    }
  }

  EducationArticle _fromDoc(QueryDocumentSnapshot<Map<String, dynamic>> d) {
    final data = d.data();
    return EducationArticle(
      id: d.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      content: data['content'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      author: data['author'] ?? '',
      authorRole: data['authorRole'] ?? 'Financial Advisor',
      publishedAt:
          (data['publishedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      readingTimeMinutes: (data['readingTimeMinutes'] as num?)?.toInt() ?? 0,
      readersCount: (data['readersCount'] as num?)?.toInt() ?? 0,
      category: _parseCategory(data['category'] as String?),
      isFeatured: data['isFeatured'] ?? false,
      rank: (data['rank'] as num?)?.toInt(),
    );
  }

  @override
  Future<List<EducationArticle>> getArticles() async {
    final snap = await _firestore
        .collection('education')
        .orderBy('publishedAt', descending: true)
        .get();
    return snap.docs.map((d) => _fromDoc(d)).toList();
  }

  @override
  Future<List<EducationArticle>> getArticlesByCategory(
    EducationCategory category,
  ) async {
    if (category == EducationCategory.all) return getArticles();
    final snap = await _firestore
        .collection('education')
        .where('category', isEqualTo: category.toString().split('.').last)
        .orderBy('publishedAt', descending: true)
        .get();
    return snap.docs.map((d) => _fromDoc(d)).toList();
  }

  @override
  Future<List<EducationArticle>> getFeaturedArticles() async {
    final snap = await _firestore
        .collection('education')
        .where('isFeatured', isEqualTo: true)
        .orderBy('publishedAt', descending: true)
        .get();
    return snap.docs.map((d) => _fromDoc(d)).toList();
  }
}

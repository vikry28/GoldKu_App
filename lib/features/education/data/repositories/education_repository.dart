import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/education_article.dart';

class EducationRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<EducationArticle>> getArticles() async {
    final snapshot = await _firestore
        .collection('education')
        .orderBy('publishedAt', descending: true)
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return EducationArticle(
        id: doc.id,
        title: data['title'] ?? '',
        content: data['content'] ?? '',
        imageUrl: data['imageUrl'] ?? 'https://via.placeholder.com/400x200',
        category: data['category'] ?? 'General',
        publishedAt:
            (data['publishedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      );
    }).toList();
  }
}

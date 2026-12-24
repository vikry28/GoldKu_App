import '../../domain/entities/education_article.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EducationArticleModel extends EducationArticle {
  const EducationArticleModel({
    required super.id,
    required super.title,
    required super.description,
    required super.content,
    required super.imageUrl,
    required super.author,
    required super.authorRole,
    required super.publishedAt,
    required super.readingTimeMinutes,
    required super.readersCount,
    required super.category,
    super.isFeatured,
    super.rank,
  });

  factory EducationArticleModel.fromJson(Map<String, dynamic> json, String id) {
    return EducationArticleModel(
      id: id,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      content: json['content'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      author: json['author'] as String? ?? 'Admin',
      authorRole: json['authorRole'] as String? ?? 'Financial Advisor',
      publishedAt:
          (json['publishedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      readingTimeMinutes: (json['readingTimeMinutes'] as num?)?.toInt() ?? 5,
      readersCount: (json['readersCount'] as num?)?.toInt() ?? 0,
      category: _parseCategory(json['category'] as String?),
      isFeatured: json['isFeatured'] as bool? ?? false,
      rank: (json['rank'] as num?)?.toInt(),
    );
  }

  static EducationCategory _parseCategory(String? category) {
    switch (category) {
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
        return EducationCategory.basics;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'content': content,
      'imageUrl': imageUrl,
      'author': author,
      'authorRole': authorRole,
      'publishedAt': publishedAt,
      'readingTimeMinutes': readingTimeMinutes,
      'readersCount': readersCount,
      'category': category.name,
      'isFeatured': isFeatured,
      'rank': rank,
    };
  }
}

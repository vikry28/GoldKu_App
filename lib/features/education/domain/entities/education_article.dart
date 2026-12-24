enum EducationCategory { all, basics, analysis, strategies, news, tips }

class EducationArticle {
  final String id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String author;
  final String authorRole;
  final DateTime publishedAt;
  final int readingTimeMinutes;
  final int readersCount;
  final EducationCategory category;
  final bool isFeatured;
  final int? rank;

  const EducationArticle({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.author,
    required this.authorRole,
    required this.publishedAt,
    required this.readingTimeMinutes,
    required this.readersCount,
    required this.category,
    this.isFeatured = false,
    this.rank,
  });
}

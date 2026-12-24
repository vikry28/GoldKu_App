import '../../domain/entities/education_article.dart';
import '../../domain/repositories/education_repository.dart';

class MockEducationRepositoryImpl implements EducationRepository {
  final List<EducationArticle> _articles = [
    EducationArticle(
      id: '1',
      title: 'Panduan Emas Lengkap 2024',
      description: 'Kuasai fundamental, manajemen risiko, dan strategi...',
      content: '''
Investasi emas telah lama menjadi pilihan favorit bagi mereka yang ingin mengamankan kekayaan jangka panjang. Namun, bagi pemula, memahami kapan waktu yang tepat untuk membeli dan menjual bisa menjadi tantangan tersendiri.

Emas sering disebut sebagai aset safe haven karena nilainya yang cenderung stabil bahkan di tengah ketidakpastian ekonomi global. Tapi, bagaimana cara memulainya dengan benar tanpa resiko berlebih? Berikut adalah strategi yang telah kami rangkum.

1. Tentukan Tujuan Investasi
Sebelum membeli gram pertama Anda, tanyakan pada diri sendiri: apakah ini untuk tabungan pensiun, dana darurat, atau sekedar diversifikasi? Mengetahui tujuan akan membantu Anda menentukan jangka waktu investasi. Emas sebaiknya disimpan untuk jangka menengah hingga panjang, minimal 3-5 tahun.

"Kunci sukses investasi emas adalah konsistensi, bukan spekulasi harga harian."

2. Pantau Harga Secara Berkala
Meskipun investasi emas bersifat jangka panjang, memantau pergerakan harga tetap penting untuk mendapatkan momentum beli yang baik. Gunakan fitur notifikasi harga di aplikasi GoldKu untuk mendapatkan update real-time.
''',
      imageUrl:
          'https://images.unsplash.com/photo-1610375461490-679958064d7c?q=80&w=2938&auto=format&fit=crop',
      author: 'Budi Santoso',
      authorRole: 'Financial Advisor',
      publishedAt: DateTime.now().subtract(const Duration(days: 2)),
      readingTimeMinutes: 5,
      readersCount: 12500,
      category: EducationCategory.basics,
      isFeatured: true,
      rank: 1,
    ),
    EducationArticle(
      id: '2',
      title: 'Mengapa Harga Emas Cenderung Naik Saat Inflasi?',
      description:
          'An in-depth look at how gold prices react to global inflation rates.',
      content: 'Full content here...',
      imageUrl:
          'https://images.unsplash.com/photo-1590247813693-5541d1c609fd?q=80&w=2709&auto=format&fit=crop',
      author: 'Sarah Jenkins',
      authorRole: 'Market Analyst',
      publishedAt: DateTime.now().subtract(const Duration(days: 1)),
      readingTimeMinutes: 5,
      readersCount: 12500,
      category: EducationCategory.analysis,
      isFeatured: false,
      rank: 1,
    ),
    EducationArticle(
      id: '3',
      title: '5 Kesalahan Umum Investor Emas Pemula',
      description: 'Maximize your returns by avoiding these common pitfalls.',
      content: 'Full content here...',
      imageUrl:
          'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?q=80&w=2940&auto=format&fit=crop',
      author: 'Mike Ross',
      authorRole: 'Senior Investor',
      publishedAt: DateTime.now().subtract(const Duration(hours: 5)),
      readingTimeMinutes: 3,
      readersCount: 8200,
      category: EducationCategory.tips,
      isFeatured: false,
      rank: 2,
    ),
    EducationArticle(
      id: '4',
      title: 'Strategi Dollar Cost Averaging (DCA) Emas',
      description: 'Central banks are buying gold at record rates.',
      content: 'Full content here...',
      imageUrl:
          'https://images.unsplash.com/photo-1639322537228-ad71c713b0c5?q=80&w=2832&auto=format&fit=crop',
      author: 'Financial Times',
      authorRole: 'Institutional Support',
      publishedAt: DateTime.now().subtract(const Duration(days: 5)),
      readingTimeMinutes: 8,
      readersCount: 10100,
      category: EducationCategory.strategies,
      isFeatured: false,
      rank: 3,
    ),
    EducationArticle(
      id: '5',
      title: 'Digital Gold vs Physical Gold',
      description: 'Pros and cons of holding digital gold assets.',
      content: 'Full content here...',
      imageUrl:
          'https://images.unsplash.com/photo-1621504450168-38f6d55df275?q=80&w=2833&auto=format&fit=crop',
      author: 'Jenny Kim',
      authorRole: 'Product Manager',
      publishedAt: DateTime.now().subtract(const Duration(days: 10)),
      readingTimeMinutes: 7,
      readersCount: 5400,
      category: EducationCategory.basics,
      isFeatured: false,
    ),
  ];

  final Map<String, Map<String, bool>> _interactions = {};

  @override
  Future<List<EducationArticle>> getArticles() async {
    await Future.delayed(const Duration(seconds: 1));
    return _articles;
  }

  @override
  Future<List<EducationArticle>> getArticlesByCategory(
    EducationCategory category,
  ) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (category == EducationCategory.all) return _articles;
    return _articles.where((article) => article.category == category).toList();
  }

  @override
  Future<List<EducationArticle>> getFeaturedArticles() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _articles.where((article) => article.isFeatured).toList();
  }

  @override
  Stream<List<EducationArticle>> watchArticles() {
    return Stream.value(_articles);
  }

  @override
  Future<void> toggleLike(String articleId, String userId) async {
    _interactions[articleId] ??= {'liked': false, 'saved': false};
    _interactions[articleId]!['liked'] =
        !(_interactions[articleId]!['liked'] ?? false);
  }

  @override
  Future<void> toggleSave(String articleId, String userId) async {
    _interactions[articleId] ??= {'liked': false, 'saved': false};
    _interactions[articleId]!['saved'] =
        !(_interactions[articleId]!['saved'] ?? false);
  }

  @override
  Stream<bool> watchIsLiked(String articleId, String userId) {
    return Stream.periodic(const Duration(seconds: 1), (_) {
      return _interactions[articleId]?['liked'] ?? false;
    }).asBroadcastStream();
  }

  @override
  Stream<bool> watchIsSaved(String articleId, String userId) {
    return Stream.periodic(const Duration(seconds: 1), (_) {
      return _interactions[articleId]?['saved'] ?? false;
    }).asBroadcastStream();
  }
}

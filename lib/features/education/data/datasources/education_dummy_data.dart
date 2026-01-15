import '../../domain/entities/education_article.dart';

class EducationDummyData {
  static List<EducationArticle> getArticles(String langCode) {
    if (langCode == 'id') {
      return [
        EducationArticle(
          id: 'dummy1',
          title: 'Cara Memulai Investasi Emas untuk Pemula',
          description:
              'Panduan lengkap langkah demi langkah untuk investasi emas yang aman.',
          content:
              'Investasi emas telah lama menjadi pilihan favorit bagi banyak orang karena sifatnya yang relatif stabil dan tahan terhadap inflasi. Bagi pemula, langkah pertama adalah memahami jenis emas apa yang ingin dibeli, apakah emas fisik atau emas digital. GoldKu menawarkan kemudahan dalam membeli emas digital yang bisa dicairkan menjadi fisik...',
          imageUrl:
              'https://akcdn.detik.net.id/visual/2020/03/10/d2e2d312-4e80-4470-befc-746e0090080b_169.jpeg?w=900&q=80',
          author: 'Andi Pratama',
          authorRole: 'Pakar Keuangan',
          publishedAt: DateTime.now().subtract(const Duration(days: 1)),
          readingTimeMinutes: 5,
          readersCount: 1250,
          category: EducationCategory.basics,
          isFeatured: true,
        ),
        EducationArticle(
          id: 'dummy2',
          title: 'Analisis Harga Emas 2026: Apakah Sekarang Waktunya Beli?',
          description:
              'Simak analisis pasar terbaru mengenai pergerakan harga emas tahun ini.',
          content:
              'Pasar emas global menunjukkan tren yang menarik di awal tahun 2026. Dengan ketidakpastian ekonomi di beberapa wilayah, permintaan akan aset safe-haven meningkat. Analis memprediksi bahwa harga emas akan terus mengalami kenaikan tipis namun stabil...',
          imageUrl:
              'https://akcdn.detik.net.id/visual/2025/10/29/emas-1761693812967.jpeg?w=900&q=80',
          author: 'Siti Aminah',
          authorRole: 'Analis Komoditas',
          publishedAt: DateTime.now().subtract(const Duration(days: 3)),
          readingTimeMinutes: 8,
          readersCount: 840,
          category: EducationCategory.analysis,
        ),
        EducationArticle(
          id: 'dummy3',
          title: 'Strategi Dollar Cost Averaging dalam Menabung Emas',
          description:
              'Bagaimana konsistensi bisa membawa keuntungan besar dalam jangka panjang.',
          content:
              'Dollar Cost Averaging (DCA) adalah strategi di mana Anda menginvestasikan jumlah uang yang sama secara rutin, tanpa mempedulikan harga aset. Dalam menabung emas, strategi ini sangat efektif untuk mengurangi dampak volatilitas harga...',
          imageUrl:
              'https://akcdn.detik.net.id/visual/2025/10/29/emas-1761693812967.jpeg?w=900&q=80',
          author: 'Budi Santoso',
          authorRole: 'Perencana Keuangan',
          publishedAt: DateTime.now().subtract(const Duration(days: 5)),
          readingTimeMinutes: 6,
          readersCount: 2100,
          category: EducationCategory.strategies,
        ),
        EducationArticle(
          id: 'dummy4',
          title: 'Tips Menyimpan Emas Fisik dengan Aman',
          description:
              'Jangan sembarang simpan! Inilah cara menjaga aset emas Anda tetap terlindungi.',
          content:
              'Jika Anda lebih suka memegang emas fisik, keamanan adalah prioritas utama. Menggunakan Safe Deposit Box (SDB) di bank adalah salah satu cara paling aman, namun jika ingin menyimpan di rumah, pastikan Anda memiliki brankas yang tahan api dan tersembunyi...',
          imageUrl:
              'https://akcdn.detik.net.id/visual/2025/10/29/emas-1761693812967.jpeg?w=900&q=80',
          author: 'Rina Wijaya',
          authorRole: 'Security Expert',
          publishedAt: DateTime.now().subtract(const Duration(days: 7)),
          readingTimeMinutes: 4,
          readersCount: 1540,
          category: EducationCategory.tips,
        ),
      ];
    } else {
      return [
        EducationArticle(
          id: 'dummy1',
          title: 'How to Start Gold Investment for Beginners',
          description:
              'A complete step-by-step guide to safe and profitable gold investment.',
          content:
              'Gold investment has long been a favorite choice for many due to its relatively stable nature and inflation-proof qualities. For beginners, the first step is to understand what type of gold you want to buy, whether physical or digital gold. GoldKu offers ease in buying digital gold that can be converted to physical...',
          imageUrl:
              'https://akcdn.detik.net.id/visual/2025/10/29/emas-1761693812967.jpeg?w=900&q=80',
          author: 'John Doe',
          authorRole: 'Financial Expert',
          publishedAt: DateTime.now().subtract(const Duration(days: 1)),
          readingTimeMinutes: 5,
          readersCount: 1250,
          category: EducationCategory.basics,
          isFeatured: true,
        ),
        EducationArticle(
          id: 'dummy2',
          title: 'Gold Price Analysis 2026: Is It Time to Buy?',
          description:
              'Check out the latest market analysis on gold price movements this year.',
          content:
              'The global gold market shows interesting trends in early 2026. With economic uncertainty in some regions, demand for safe-haven assets is increasing. Analysts predict that gold prices will continue to experience slight but stable increases...',
          imageUrl:
              'https://akcdn.detik.net.id/visual/2025/10/29/emas-1761693812967.jpeg?w=900&q=80',
          author: 'Sarah Smith',
          authorRole: 'Commodity Analyst',
          publishedAt: DateTime.now().subtract(const Duration(days: 3)),
          readingTimeMinutes: 8,
          readersCount: 840,
          category: EducationCategory.analysis,
        ),
        EducationArticle(
          id: 'dummy3',
          title: 'Dollar Cost Averaging Strategy in Gold Saving',
          description:
              'How consistency can bring great long-term benefits in gold investment.',
          content:
              'Dollar Cost Averaging (DCA) is a strategy where you invest the same amount of money regularly, regardless of the asset price. In gold saving, this strategy is very effective in reducing the impact of price volatility...',
          imageUrl:
              'https://akcdn.detik.net.id/visual/2025/10/29/emas-1761693812967.jpeg?w=900&q=80',
          author: 'Michael Brown',
          authorRole: 'Financial Planner',
          publishedAt: DateTime.now().subtract(const Duration(days: 5)),
          readingTimeMinutes: 6,
          readersCount: 2100,
          category: EducationCategory.strategies,
        ),
        EducationArticle(
          id: 'dummy4',
          title: 'Tips for Safely Storing Physical Gold',
          description:
              'Dont just store it anywhere! Here is how to keep your gold assets protected.',
          content:
              'If you prefer to hold physical gold, security is a top priority. Using a Safe Deposit Box (SDB) at a bank is one of the safest ways, but if you want to store it at home, make sure you have a fireproof and hidden safe...',
          imageUrl:
              'https://akcdn.detik.net.id/visual/2025/10/29/emas-1761693812967.jpeg?w=900&q=80',
          author: 'Robert Wilson',
          authorRole: 'Security Expert',
          publishedAt: DateTime.now().subtract(const Duration(days: 7)),
          readingTimeMinutes: 4,
          readersCount: 1540,
          category: EducationCategory.tips,
        ),
      ];
    }
  }
}

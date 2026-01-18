import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/ai_insight.dart';

part 'gold_ai_service.g.dart';

@riverpod
GoldAiService goldAiService(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://127.0.0.1:8000',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
  );
  return GoldAiService(dio);
}

class GoldAiService {
  final Dio _dio;
  GoldAiService(this._dio);

  Future<AiInsight> analyzeMarket({
    required double currentPrice,
    required double avgBuyPrice,
    required double totalGrams,
  }) async {
    try {
      final response = await _dio.post(
        '/analyze',
        data: {
          'current_price': currentPrice,
          'avg_buy_price': avgBuyPrice,
          'total_grams': totalGrams,
        },
      );

      final data = response.data;
      return AiInsight(
        recommendation: data['recommendation'],
        confidenceScore: (data['confidence_score'] as num).toDouble(),
        reasoning: data['reasoning'],
        trendAnalysis: data['trend_analysis'],
        predictionPrice: (data['prediction_price'] as num).toDouble(),
      );
    } catch (e) {
      // Fallback to mock if backend is down
      return AiInsight(
        recommendation: 'Hold',
        confidenceScore: 0.5,
        reasoning: 'Layanan AI sedang tidak tersedia. Gunakan insting Anda.',
        trendAnalysis: 'Neutral',
        predictionPrice: currentPrice,
      );
    }
  }

  Future<void> trainAI({
    required List<double> prices,
    required List<DateTime> dates,
  }) async {
    try {
      await _dio.post(
        '/train',
        data: {
          'prices': prices,
          'dates': dates.map((d) => d.toIso8601String()).toList(),
        },
      );
    } catch (e) {
      // Ignore training errors for now
    }
  }
}

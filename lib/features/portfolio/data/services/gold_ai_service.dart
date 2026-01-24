import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/ai_insight.dart';

part 'gold_ai_service.g.dart';

@riverpod
GoldAiService goldAiService(Ref ref) {
  // Note: Use '10.0.2.2' for Android Emulator to access localhost
  // Use '127.0.0.1' for iOS Simulator or Desktop
  const baseUrl = 'http://10.0.2.2:8000';

  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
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
    required String language,
    List<double>? history,
  }) async {
    try {
      final response = await _dio.post(
        '/analyze',
        data: {
          'current_price': currentPrice,
          'avg_buy_price': avgBuyPrice,
          'total_grams': totalGrams,
          'language': language,
          if (history != null) 'history': history,
        },
      );

      final data = response.data;
      return AiInsight(
        recommendation: data['recommendation'] ?? 'Hold',
        confidenceScore: (data['confidence_score'] as num?)?.toDouble() ?? 0.0,
        reasoning: data['reasoning'] ?? '',
        trendAnalysis: data['trend_analysis'] ?? 'Stable',
        predictionPrice:
            (data['prediction_price'] as num?)?.toDouble() ?? currentPrice,
      );
    } catch (e) {
      // Fallback to mock if backend is down
      return AiInsight(
        recommendation: 'Hold',
        confidenceScore: 0.5,
        reasoning: 'Layanan AI sedang tidak tersedia atau dalam mode offline.',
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

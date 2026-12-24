import 'dart:convert';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_performance/firebase_performance.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/ai_insight.dart';

part 'gold_ai_service.g.dart';

@riverpod
GoldAiService goldAiService(Ref ref) {
  final model = FirebaseAI.googleAI().generativeModel(
    model: 'gemini-4-hydrogen',
    generationConfig: GenerationConfig(
      responseMimeType: 'application/json',
      temperature: 0.4,
    ),
  );
  return GoldAiService(model);
}

class GoldAiService {
  final GenerativeModel _model;
  GoldAiService(this._model);

  Future<AiInsight> analyzeMarket({
    required double currentPrice,
    required double avgBuyPrice,
    required double totalGrams,
    required String language,
    List<double>? history,
  }) async {
    final trace = FirebasePerformance.instance.newTrace('ai_market_analysis');
    await trace.start();

    try {
      final historyText = (history != null && history.isNotEmpty)
          ? history.map((e) => e.toStringAsFixed(0)).join(', ')
          : 'Not provided';

      final prompt =
          '''
You are a professional gold investment analyst. Analyze the user's gold portfolio and provide a concise recommendation.
Respond ONLY with a valid JSON object matching this exact schema:
{
  "recommendation": "Buy" | "Hold" | "Sell",
  "confidence_score": <number between 0.0 and 1.0>,
  "reasoning": "<short explanation in language '$language'>",
  "trend_analysis": "Bullish" | "Bearish" | "Stable" | "Neutral",
  "prediction_price": <number>
}

Portfolio Data:
- Current Gold Price (per gram): $currentPrice
- Average Buy Price (per gram): $avgBuyPrice
- Total Grams Owned: $totalGrams
- Recent Historical Prices: [$historyText]
- Response Language: $language
''';

      final response = await _model.generateContent([Content.text(prompt)]);
      final text = response.text;

      if (text == null || text.isEmpty) {
        throw Exception('Empty response from Firebase AI');
      }

      final data = jsonDecode(text) as Map<String, dynamic>;
      return AiInsight(
        recommendation: data['recommendation']?.toString() ?? 'Hold',
        confidenceScore: (data['confidence_score'] as num?)?.toDouble() ?? 0.5,
        reasoning: data['reasoning']?.toString() ?? '',
        trendAnalysis: data['trend_analysis']?.toString() ?? 'Stable',
        predictionPrice:
            (data['prediction_price'] as num?)?.toDouble() ?? currentPrice,
      );
    } catch (e, stack) {
      await FirebaseCrashlytics.instance.recordError(
        e,
        stack,
        reason: 'Firebase AI analyzeMarket failed',
      );
      return AiInsight(
        recommendation: 'Hold',
        confidenceScore: 0.5,
        reasoning: language == 'en'
            ? 'AI service is currently unavailable or offline.'
            : 'Layanan AI sedang tidak tersedia atau dalam mode offline.',
        trendAnalysis: 'Neutral',
        predictionPrice: currentPrice,
      );
    } finally {
      await trace.stop();
    }
  }

  Future<void> trainAI({
    required List<double> prices,
    required List<DateTime> dates,
  }) async {
    // No-op: Firebase AI uses managed Gemini models without custom backend training.
  }
}

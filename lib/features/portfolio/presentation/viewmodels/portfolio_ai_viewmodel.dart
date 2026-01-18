import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/ai_insight.dart';
import '../../data/services/gold_ai_service.dart';

part 'portfolio_ai_viewmodel.g.dart';

@Riverpod(keepAlive: true)
class PortfolioAiViewModel extends _$PortfolioAiViewModel {
  @override
  FutureOr<AiInsight> build({
    required double currentPrice,
    required double avgBuyPrice,
    required double totalGrams,
  }) async {
    final service = ref.watch(goldAiServiceProvider);

    return service.analyzeMarket(
      currentPrice: currentPrice,
      avgBuyPrice: avgBuyPrice,
      totalGrams: totalGrams,
    );
  }

  /// Optional: Method to trigger training manually or from UI
  Future<void> train(List<double> prices, List<DateTime> dates) async {
    final service = ref.read(goldAiServiceProvider);
    await service.trainAI(prices: prices, dates: dates);
  }
}

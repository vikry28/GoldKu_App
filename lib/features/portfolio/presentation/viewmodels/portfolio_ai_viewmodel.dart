import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/ai_insight.dart';
import '../../data/services/gold_ai_service.dart';

part 'portfolio_ai_viewmodel.g.dart';

@riverpod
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
}

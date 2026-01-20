import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/ai_insight.dart';
import '../../data/services/gold_ai_service.dart';
import '../../../dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import '../../../account/domain/entities/notification_entity.dart';
import '../../../account/presentation/viewmodels/account_di.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../../../core/localization/l10n/app_localizations.dart';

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

    // Get historical prices from Dashboard to provide better AI context
    final dashboardState = ref.read(dashboardViewModelProvider).asData?.value;
    final history = dashboardState?.investment.historicalPrices;

    final insight = await service.analyzeMarket(
      currentPrice: currentPrice,
      avgBuyPrice: avgBuyPrice,
      totalGrams: totalGrams,
      history: history,
    );

    // Add Notification for AI Recommendation
    final user = ref.read(authViewModelProvider).asData?.value;
    if (user != null) {
      final localeCode = ref.read(accountViewModelProvider).locale.languageCode;
      final appL10n = await AppLocalizations.delegate.load(Locale(localeCode));

      ref
          .read(addNotificationUseCaseProvider)
          .execute(
            user.id,
            title: appL10n.notifAiInsightTitle,
            body: insight.recommendation,
            type: NotificationType.education,
            data: {'type': 'ai_insight'},
          );
    }

    return insight;
  }

  /// Optional: Method to trigger training manually or from UI
  Future<void> train(List<double> prices, List<DateTime> dates) async {
    final service = ref.read(goldAiServiceProvider);
    await service.trainAI(prices: prices, dates: dates);
  }
}

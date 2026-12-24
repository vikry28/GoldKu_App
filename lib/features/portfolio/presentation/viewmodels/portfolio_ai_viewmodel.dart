import 'package:material_ui/material_ui.dart';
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
    final dashboardState = ref.watch(dashboardViewModelProvider).asData?.value;
    final history = dashboardState?.investment.historicalPrices;

    final accountState = ref.watch(accountViewModelProvider);
    final language = accountState.locale.languageCode;

    final insight = await service.analyzeMarket(
      currentPrice: currentPrice,
      avgBuyPrice: avgBuyPrice,
      totalGrams: totalGrams,
      language: language,
      history: history,
    );

    // Add Notification for AI Recommendation
    final user = ref.watch(authViewModelProvider).asData?.value;
    if (user != null) {
      final localeCode = ref.read(accountViewModelProvider).locale.languageCode;
      AppLocalizations? appL10n;
      try {
        appL10n = await AppLocalizations.delegate.load(Locale(localeCode));
      } catch (_) {}

      final title = appL10n?.notifAiInsightTitle ?? 'AI Market Insight';

      ref
          .read(addNotificationUseCaseProvider)
          .execute(
            user.id,
            title: title,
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

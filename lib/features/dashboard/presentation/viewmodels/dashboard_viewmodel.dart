import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:goldku_app/core/utils/logger.dart';
import 'package:goldku_app/core/utils/currency_formatter.dart';
import 'package:goldku_app/core/providers/currency_provider.dart';
import 'package:goldku_app/core/providers/price_provider.dart';
import 'package:goldku_app/features/dashboard/domain/entities/gold_investment.dart';
import 'package:goldku_app/features/dashboard/presentation/state/dashboard_state.dart';
import 'package:goldku_app/features/dashboard/presentation/viewmodels/dashboard_di.dart';
import 'package:goldku_app/features/account/domain/entities/notification_entity.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_di.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_view_model.dart';
import 'package:goldku_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../../../core/localization/l10n/app_localizations.dart';

part 'dashboard_viewmodel.g.dart';

@Riverpod(keepAlive: true)
class DashboardViewModel extends _$DashboardViewModel {
  double? _lastNotifiedPrice;
  DateTime? _lastDailyNotifyDate;

  @override
  Stream<DashboardState> build() async* {
    AppLogger.info('Building DashboardViewModel (Real-time Combined)...');

    final authState = ref.watch(authViewModelProvider);
    final user = authState.asData?.value;

    if (user == null) {
      yield DashboardState(investment: GoldInvestment.empty());
      return;
    }

    final accountState = ref.watch(accountViewModelProvider);
    final locale = accountState.locale.languageCode;
    final currency = accountState.currency;

    // Watch real-time prices & rates
    final xauUsdAsync = ref.watch(liveGoldPriceProvider);
    final usdToTarget = ref.watch(currencyProvider);

    final useCase = ref.watch(getGoldInvestmentUseCaseProvider);

    // Combine Firestore stream with Live Price updates
    yield* useCase.execute(locale, user.id, currency).map((investment) {
      if (xauUsdAsync.hasValue) {
        final liveXauUsd = xauUsdAsync.value!;
        final goldPricePerGram = (liveXauUsd / 31.1035) * usdToTarget;

        AppLogger.info(
          'DashboardViewModel: Live XAU/USD: \$$liveXauUsd, Target Price: $goldPricePerGram ($currency)',
        );

        // Calculate scaling ratio ONLY for historical chart data synchronization
        // investment.currentGoldPrice is the base price from repo (usually hardcoded fallback or snapshot)
        final double basePrice = investment.currentGoldPrice;
        final double scalingRatio =
            (basePrice > 0 && (goldPricePerGram - basePrice).abs() > 1)
            ? goldPricePerGram / basePrice
            : 1.0;

        if (scalingRatio != 1.0) {
          AppLogger.info('Scaling chart data by ratio: $scalingRatio');
        }

        // Sync chart data with live price if they are far apart
        final updatedChartDataMap = <String, List<GoldPoint>>{};
        investment.chartDataMap.forEach((key, points) {
          updatedChartDataMap[key] = scalingRatio == 1.0
              ? points
              : points
                    .map(
                      (p) => GoldPoint(
                        price: p.price * scalingRatio,
                        date: p.date,
                      ),
                    )
                    .toList();
        });

        final updatedHistoricalPrices = scalingRatio == 1.0
            ? investment.historicalPrices
            : investment.historicalPrices.map((p) => p * scalingRatio).toList();

        final updatedGrowthHistory = scalingRatio == 1.0
            ? investment.growthHistory
            : investment.growthHistory
                  .map(
                    (p) =>
                        GoldPoint(price: p.price * scalingRatio, date: p.date),
                  )
                  .toList();

        // Notification: Price Volatility Alert
        if (_lastNotifiedPrice != null) {
          final diffPercent =
              ((goldPricePerGram - _lastNotifiedPrice!) / _lastNotifiedPrice!) *
              100;
          if (diffPercent.abs() >= 1.0) {
            // 1% movement
            _lastNotifiedPrice = goldPricePerGram;
            _triggerPriceAlert(
              user.id,
              goldPricePerGram,
              diffPercent,
              currency,
            );
          }
        } else {
          _lastNotifiedPrice = goldPricePerGram;
        }

        // Notification: Daily Update
        final now = DateTime.now();
        if (_lastDailyNotifyDate == null ||
            _lastDailyNotifyDate!.day != now.day) {
          _lastDailyNotifyDate = now;
          _triggerDailyUpdate(user.id, goldPricePerGram, currency);
        }

        return DashboardState(
          investment: investment.copyWith(
            currentGoldPrice: goldPricePerGram,
            buyPrice: goldPricePerGram * 1.015,
            sellPrice: goldPricePerGram * 0.985,
            currentInvestmentValue:
                (investment.totalGoldGram * (goldPricePerGram * 0.985)),
            totalProfitLoss:
                (((goldPricePerGram * 0.985) - investment.averageBuyPrice) *
                investment.totalGoldGram),
            chartDataMap: updatedChartDataMap,
            historicalPrices: updatedHistoricalPrices,
            growthHistory: updatedGrowthHistory,
          ),
        );
      }
      return DashboardState(investment: investment);
    });
  }

  void _triggerPriceAlert(
    String userId,
    double price,
    double diffPercent,
    String currency,
  ) async {
    final emoji = diffPercent > 0 ? "🚀" : "📉";

    final localeCode = ref.read(accountViewModelProvider).locale.languageCode;
    final appL10n = await AppLocalizations.delegate.load(Locale(localeCode));

    final direction = diffPercent > 0
        ? (localeCode == 'id' ? 'naik' : 'rising')
        : (localeCode == 'id' ? 'turun' : 'falling');

    ref
        .read(addNotificationUseCaseProvider)
        .execute(
          userId,
          title: appL10n.notifPriceAlertTitle(emoji),
          body: appL10n.notifPriceAlertBody(
            direction,
            diffPercent.abs().toStringAsFixed(1),
            CurrencyFormatter.format(
              price,
              locale: localeCode,
              currencyCode: currency,
            ),
          ),
          type: NotificationType.priceAlert,
        );
  }

  void _triggerDailyUpdate(String userId, double price, String currency) async {
    final localeCode = ref.read(accountViewModelProvider).locale.languageCode;
    final appL10n = await AppLocalizations.delegate.load(Locale(localeCode));

    ref
        .read(addNotificationUseCaseProvider)
        .execute(
          userId,
          title: appL10n.notifDailyUpdateTitle,
          body: appL10n.notifDailyUpdateBody(
            CurrencyFormatter.format(
              price,
              locale: localeCode,
              currencyCode: currency,
            ),
          ),
          type: NotificationType.priceAlert,
        );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}

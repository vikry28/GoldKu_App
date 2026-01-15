import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:goldku_app/core/utils/logger.dart';
import 'package:goldku_app/core/providers/currency_provider.dart';
import 'package:goldku_app/core/providers/price_provider.dart';
import 'package:goldku_app/features/dashboard/domain/entities/gold_investment.dart';
import 'package:goldku_app/features/dashboard/presentation/state/dashboard_state.dart';
import 'package:goldku_app/features/dashboard/presentation/viewmodels/dashboard_di.dart';
import 'package:goldku_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_view_model.dart';

part 'dashboard_viewmodel.g.dart';

@Riverpod(keepAlive: true)
class DashboardViewModel extends _$DashboardViewModel {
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
          ),
        );
      }
      return DashboardState(investment: investment);
    });
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}

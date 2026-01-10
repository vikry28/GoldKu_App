import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../features/dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import '../../../../features/dashboard/domain/entities/gold_investment.dart';
import '../state/portfolio_state.dart';
import '../state/transaction_state.dart';

part 'portfolio_viewmodel.g.dart';

@riverpod
class PortfolioViewModel extends _$PortfolioViewModel {
  @override
  PortfolioState build() {
    // Listen to dashboard updates to sync investment data
    // This ensures we get real-time price calculation updates
    ref.listen(dashboardViewModelProvider, (previous, next) {
      next.whenData((dashboardState) {
        // Only update investment data, preserving current filter
        state = state.copyWith(
          investment: dashboardState.investment,
          isLoading: false,
        );
      });
    });

    // Initial state
    GoldInvestment initialInvestment = GoldInvestment.empty();

    // Try to get current value if available
    final dashboardAsync = ref.read(dashboardViewModelProvider);
    if (dashboardAsync.hasValue) {
      initialInvestment = dashboardAsync.value!.investment;
    }

    return PortfolioState(
      investment: initialInvestment,
      filter: TransactionFilter.all,
      isLoading: dashboardAsync.isLoading,
    );
  }

  void setFilter(TransactionFilter filter) {
    state = state.copyWith(filter: filter);
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true);
    // Refreshing dashboard will trigger the listener above
    await ref.read(dashboardViewModelProvider.notifier).refresh();
    // Loading state will be cleared by the listener when data arrives
  }
}

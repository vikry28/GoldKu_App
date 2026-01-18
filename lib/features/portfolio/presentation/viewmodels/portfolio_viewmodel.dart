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
    // Initial state
    GoldInvestment initialInvestment = GoldInvestment.empty();
    bool initialLoading = false;

    // Try to get current value if available
    final dashboardAsync = ref.watch(dashboardViewModelProvider);
    dashboardAsync.whenData((dashboardState) {
      initialInvestment = dashboardState.investment;
    });
    initialLoading = dashboardAsync.isLoading;

    return PortfolioState(
      investment: initialInvestment,
      filter: TransactionFilter.all,
      isLoading: initialLoading,
    );
  }

  void setFilter(TransactionFilter filter) {
    state = state.copyWith(filter: filter);
  }

  Future<void> refresh() async {
    await ref.read(dashboardViewModelProvider.notifier).refresh();
  }
}

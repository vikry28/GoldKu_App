import '../../../dashboard/domain/entities/gold_investment.dart';
import '../state/transaction_state.dart';

class PortfolioState {
  final GoldInvestment investment;
  final TransactionFilter filter;
  final bool isLoading;
  final String? error;

  PortfolioState({
    required this.investment,
    this.filter = TransactionFilter.all,
    this.isLoading = false,
    this.error,
  });

  factory PortfolioState.initial() =>
      PortfolioState(investment: GoldInvestment.empty());

  PortfolioState copyWith({
    GoldInvestment? investment,
    TransactionFilter? filter,
    bool? isLoading,
    String? error,
  }) {
    return PortfolioState(
      investment: investment ?? this.investment,
      filter: filter ?? this.filter,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  List<GoldActivity> get filteredActivities {
    final all = investment.activities;
    switch (filter) {
      case TransactionFilter.all:
        return all;
      case TransactionFilter.buy:
        return all.where((a) => a.type == GoldActivityType.buy).toList();
      case TransactionFilter.sell:
        return all.where((a) => a.type == GoldActivityType.sell).toList();
      case TransactionFilter.topUp:
        return all.where((a) => a.type == GoldActivityType.topUp).toList();
      case TransactionFilter.withdrawal:
        return all.where((a) => a.type == GoldActivityType.withdrawal).toList();
    }
  }
}

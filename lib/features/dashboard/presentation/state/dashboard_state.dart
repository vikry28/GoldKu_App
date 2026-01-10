import '../../domain/entities/gold_investment.dart';

class DashboardState {
  final GoldInvestment investment;
  final bool isRefreshing;

  DashboardState({required this.investment, this.isRefreshing = false});

  factory DashboardState.initial() =>
      DashboardState(investment: GoldInvestment.empty());

  DashboardState copyWith({GoldInvestment? investment, bool? isRefreshing}) {
    return DashboardState(
      investment: investment ?? this.investment,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

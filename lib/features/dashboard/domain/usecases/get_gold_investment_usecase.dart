import '../entities/gold_investment.dart';
import '../repositories/dashboard_repository.dart';

class GetGoldInvestmentUseCase {
  final DashboardRepository repository;

  GetGoldInvestmentUseCase(this.repository);

  Future<GoldInvestment> execute() {
    return repository.getGoldInvestmentData();
  }
}

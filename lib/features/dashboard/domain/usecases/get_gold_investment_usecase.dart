import '../entities/gold_investment.dart';
import '../repositories/dashboard_repository.dart';

class GetGoldInvestmentUseCase {
  final DashboardRepository repository;

  GetGoldInvestmentUseCase(this.repository);

  Stream<GoldInvestment> execute(
    String locale,
    String userId,
    String currency,
  ) {
    return repository.watchGoldInvestmentData(locale, userId, currency);
  }
}

import '../entities/gold_investment.dart';

abstract class DashboardRepository {
  Future<GoldInvestment> getGoldInvestmentData();
}

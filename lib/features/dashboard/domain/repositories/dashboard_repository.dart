import '../entities/gold_investment.dart';

abstract class DashboardRepository {
  Stream<GoldInvestment> watchGoldInvestmentData(
    String locale,
    String userId,
    String currency,
  );
}

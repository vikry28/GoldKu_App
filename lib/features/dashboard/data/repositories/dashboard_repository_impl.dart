import '../../domain/entities/gold_investment.dart';
import '../../domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  @override
  Future<GoldInvestment> getGoldInvestmentData() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    return GoldInvestment(
      currentInvestmentValue: 15250000,
      totalGoldGram: 15.00,
      totalProfitLoss: 1250000,
      profitPercentage: 8.9,
      averageBuyPrice: 933333,
      activities: [
        GoldActivity(
          title: 'Beli Emas',
          date: DateTime(2023, 11, 10),
          amountGram: 5.00,
          totalPrice: 4750000,
          isBuy: true,
        ),
        GoldActivity(
          title: 'Jual Emas',
          date: DateTime(2023, 10, 28),
          amountGram: 2.50,
          totalPrice: 2450000,
          isBuy: false,
        ),
        GoldActivity(
          title: 'Beli Emas',
          date: DateTime(2023, 9, 15),
          amountGram: 12.50,
          totalPrice: 11750000,
          isBuy: true,
        ),
      ],
    );
  }
}

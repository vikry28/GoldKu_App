class GoldInvestment {
  final double currentInvestmentValue;
  final double totalGoldGram;
  final double totalProfitLoss;
  final double profitPercentage;
  final double averageBuyPrice;
  final List<GoldActivity> activities;

  GoldInvestment({
    required this.currentInvestmentValue,
    required this.totalGoldGram,
    required this.totalProfitLoss,
    required this.profitPercentage,
    required this.averageBuyPrice,
    required this.activities,
  });
}

class GoldActivity {
  final String title;
  final DateTime date;
  final double amountGram;
  final double totalPrice;
  final bool isBuy;

  GoldActivity({
    required this.title,
    required this.date,
    required this.amountGram,
    required this.totalPrice,
    required this.isBuy,
  });
}

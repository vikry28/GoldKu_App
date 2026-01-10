enum GoldActivityType { buy, sell, topUp, withdrawal }

enum GoldActivityStatus { success, pending, failed, cancelled }

class GoldPoint {
  final double price;
  final DateTime date;

  GoldPoint({required this.price, required this.date});
}

class GoldInvestment {
  final double currentInvestmentValue;
  final double totalGoldGram;
  final double totalProfitLoss;
  final double profitPercentage;
  final double averageBuyPrice;
  final double todayProfit;
  final double currentGoldPrice;
  final double buyPrice;
  final double sellPrice;
  final String currency;
  final List<GoldActivity> activities;
  final List<double> historicalPrices;
  final Map<String, List<GoldPoint>> chartDataMap;

  GoldInvestment({
    required this.currency,
    required this.currentInvestmentValue,
    required this.totalGoldGram,
    required this.totalProfitLoss,
    required this.profitPercentage,
    required this.averageBuyPrice,
    required this.todayProfit,
    required this.currentGoldPrice,
    required this.buyPrice,
    required this.sellPrice,
    required this.activities,
    required this.historicalPrices,
    required this.chartDataMap,
  });

  factory GoldInvestment.empty() {
    return GoldInvestment(
      currency: 'IDR',
      currentInvestmentValue: 0,
      totalGoldGram: 0,
      totalProfitLoss: 0,
      profitPercentage: 0,
      averageBuyPrice: 0,
      todayProfit: 0,
      currentGoldPrice: 0,
      buyPrice: 0,
      sellPrice: 0,
      activities: [],
      historicalPrices: [],
      chartDataMap: {},
    );
  }

  GoldInvestment copyWith({
    double? currentInvestmentValue,
    double? totalGoldGram,
    double? totalProfitLoss,
    double? profitPercentage,
    double? averageBuyPrice,
    double? todayProfit,
    double? currentGoldPrice,
    double? buyPrice,
    double? sellPrice,
    String? currency,
    List<GoldActivity>? activities,
    List<double>? historicalPrices,
    Map<String, List<GoldPoint>>? chartDataMap,
  }) {
    return GoldInvestment(
      currency: currency ?? this.currency,
      currentInvestmentValue:
          currentInvestmentValue ?? this.currentInvestmentValue,
      totalGoldGram: totalGoldGram ?? this.totalGoldGram,
      totalProfitLoss: totalProfitLoss ?? this.totalProfitLoss,
      profitPercentage: profitPercentage ?? this.profitPercentage,
      averageBuyPrice: averageBuyPrice ?? this.averageBuyPrice,
      todayProfit: todayProfit ?? this.todayProfit,
      currentGoldPrice: currentGoldPrice ?? this.currentGoldPrice,
      buyPrice: buyPrice ?? this.buyPrice,
      sellPrice: sellPrice ?? this.sellPrice,
      activities: activities ?? this.activities,
      historicalPrices: historicalPrices ?? this.historicalPrices,
      chartDataMap: chartDataMap ?? this.chartDataMap,
    );
  }
}

class GoldActivity {
  final String title;
  final DateTime date;
  final double amountGram;
  final double totalPrice;
  final bool isBuy;
  final GoldActivityType type;
  final GoldActivityStatus status;
  final String currency;

  GoldActivity({
    required this.title,
    required this.date,
    required this.amountGram,
    required this.totalPrice,
    required this.isBuy,
    this.type = GoldActivityType.buy,
    this.status = GoldActivityStatus.success,
    this.currency = 'IDR',
  });
}

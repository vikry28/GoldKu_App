enum GoldActivityType { buy, sell, topUp, withdrawal, transfer }

enum GoldActivityStatus { success, pending, failed, cancelled }

class GoldPoint {
  final double price;
  final DateTime date;

  GoldPoint({required this.price, required this.date});
}

class GoldGoal {
  final String id;
  final String title;
  final String? description;
  final double targetGram;
  final double currentGram;
  final String? imageUrl;
  final DateTime? targetDate;
  final String category; // e.g., 'Education', 'Umrah', 'Wedding'

  GoldGoal({
    required this.id,
    required this.title,
    this.description,
    required this.targetGram,
    required this.currentGram,
    this.imageUrl,
    this.targetDate,
    this.category = 'General',
  });

  double get progress => (currentGram / targetGram).clamp(0.0, 1.0);
}

class PriceAlert {
  final String id;
  final double targetPrice;
  final bool isAbove;
  final bool isActive;

  PriceAlert({
    required this.id,
    required this.targetPrice,
    required this.isAbove,
    required this.isActive,
  });
}

class AchievementBadge {
  final String title;
  final String description;
  final String icon;
  final bool isUnlocked;

  AchievementBadge({
    required this.title,
    required this.description,
    required this.icon,
    required this.isUnlocked,
  });
}

class GoldInvestment {
  final num currentInvestmentValue;
  final double totalGoldGram;
  final double digitalGoldGram;
  final double physicalGoldGram;
  final num totalProfitLoss;
  final num realizedProfitLoss;
  final double profitPercentage;
  final double averageBuyPrice;
  final double breakEvenPrice;
  final num todayProfit;
  final double currentGoldPrice;
  final double buyPrice;
  final double sellPrice;
  final String currency;
  final List<GoldActivity> activities;
  final List<double> historicalPrices;
  final Map<String, List<GoldPoint>> chartDataMap;
  final List<GoldPoint> growthHistory;
  final List<GoldGoal> goals;
  final List<PriceAlert> priceAlerts;
  final List<AchievementBadge> achievements;
  final num cashBalance;

  GoldInvestment({
    required this.currency,
    required this.currentInvestmentValue,
    required this.totalGoldGram,
    this.digitalGoldGram = 0,
    this.physicalGoldGram = 0,
    required this.totalProfitLoss,
    this.realizedProfitLoss = 0,
    required this.profitPercentage,
    required this.averageBuyPrice,
    this.breakEvenPrice = 0,
    required this.todayProfit,
    required this.currentGoldPrice,
    required this.buyPrice,
    required this.sellPrice,
    required this.activities,
    required this.historicalPrices,
    required this.chartDataMap,
    this.growthHistory = const [],
    this.goals = const [],
    this.priceAlerts = const [],
    this.achievements = const [],
    this.cashBalance = 0,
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
    num? currentInvestmentValue,
    double? totalGoldGram,
    double? digitalGoldGram,
    double? physicalGoldGram,
    num? totalProfitLoss,
    num? realizedProfitLoss,
    double? profitPercentage,
    double? averageBuyPrice,
    double? breakEvenPrice,
    num? todayProfit,
    double? currentGoldPrice,
    double? buyPrice,
    double? sellPrice,
    String? currency,
    List<GoldActivity>? activities,
    List<double>? historicalPrices,
    Map<String, List<GoldPoint>>? chartDataMap,
    List<GoldPoint>? growthHistory,
    List<GoldGoal>? goals,
    List<PriceAlert>? priceAlerts,
    List<AchievementBadge>? achievements,
    num? cashBalance,
  }) {
    return GoldInvestment(
      currency: currency ?? this.currency,
      currentInvestmentValue:
          currentInvestmentValue ?? this.currentInvestmentValue,
      totalGoldGram: totalGoldGram ?? this.totalGoldGram,
      digitalGoldGram: digitalGoldGram ?? this.digitalGoldGram,
      physicalGoldGram: physicalGoldGram ?? this.physicalGoldGram,
      totalProfitLoss: totalProfitLoss ?? this.totalProfitLoss,
      realizedProfitLoss: realizedProfitLoss ?? this.realizedProfitLoss,
      profitPercentage: profitPercentage ?? this.profitPercentage,
      averageBuyPrice: averageBuyPrice ?? this.averageBuyPrice,
      breakEvenPrice: breakEvenPrice ?? this.breakEvenPrice,
      todayProfit: todayProfit ?? this.todayProfit,
      currentGoldPrice: currentGoldPrice ?? this.currentGoldPrice,
      buyPrice: buyPrice ?? this.buyPrice,
      sellPrice: sellPrice ?? this.sellPrice,
      activities: activities ?? this.activities,
      historicalPrices: historicalPrices ?? this.historicalPrices,
      chartDataMap: chartDataMap ?? this.chartDataMap,
      growthHistory: growthHistory ?? this.growthHistory,
      goals: goals ?? this.goals,
      priceAlerts: priceAlerts ?? this.priceAlerts,
      achievements: achievements ?? this.achievements,
      cashBalance: cashBalance ?? this.cashBalance,
    );
  }
}

class GoldActivity {
  final String id;
  final String? _formattedId;
  final String title;
  final DateTime date;
  final double amountGram;
  final num totalPrice;
  final bool isBuy;
  final GoldActivityType type;
  final GoldActivityStatus status;
  final String currency;
  final String? method;
  final String? accountNumber;

  GoldActivity({
    this.id = '',
    String? formattedId,
    required this.title,
    required this.date,
    required this.amountGram,
    required this.totalPrice,
    required this.isBuy,
    this.type = GoldActivityType.buy,
    this.status = GoldActivityStatus.success,
    this.currency = 'IDR',
    this.method,
    this.accountNumber,
  }) : _formattedId = formattedId;

  String get formattedId {
    if (_formattedId != null && _formattedId.isNotEmpty) return _formattedId;

    final prefix = switch (type) {
      GoldActivityType.buy => 'BUY',
      GoldActivityType.sell => 'SELL',
      GoldActivityType.topUp => 'TOP',
      GoldActivityType.withdrawal => 'WD',
      GoldActivityType.transfer => 'TRF',
    };

    // Use a portion of the id if available, otherwise use timestamp
    final suffix = id.length > 8 ? id.substring(0, 8).toUpperCase() : id;
    final fallbackSuffix = id.isEmpty
        ? date.millisecondsSinceEpoch.toString().substring(7)
        : suffix.toUpperCase();

    return '#GK-$prefix-$fallbackSuffix';
  }

  String getLocalizedTitle(dynamic l10n) {
    if (l10n == null) return title;

    return switch (type) {
      GoldActivityType.buy => l10n.historyBuyGold,
      GoldActivityType.sell => l10n.historySellGold,
      GoldActivityType.topUp => l10n.historyTopUp,
      GoldActivityType.withdrawal => l10n.historyWithdrawal,
      GoldActivityType.transfer =>
        title.contains('Masuk') ||
                title.contains('In') ||
                isBuy // Using isBuy as a hint if title doesn't contain clue
            ? l10n.historyTransferIn
            : l10n.historyTransferOut,
    };
  }
}

abstract class GoldRepository {
  Future<void> buyGold({
    required String userId,
    required double amount,
    required double price,
    required String currency,
  });
  Future<void> sellGold({
    required String userId,
    required double amount,
    required double price,
    required String currency,
  });
  Stream<List<TransactionEntity>> getTransactions(String userId);
  Stream<PortfolioEntity?> getPortfolio(String userId);
}

class TransactionEntity {
  final String id;
  final String userId;
  final String type; // 'buy' or 'sell'
  final double amount;
  final double price;
  final DateTime timestamp;
  final String currency;

  TransactionEntity({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    required this.price,
    required this.timestamp,
    this.currency = 'IDR',
  });
}

class PortfolioEntity {
  final String userId;
  final double totalGold;
  final double avgPurchasePrice;
  final double lastProfit;
  final String currency;

  PortfolioEntity({
    required this.userId,
    required this.totalGold,
    required this.avgPurchasePrice,
    required this.lastProfit,
    this.currency = 'IDR',
  });
}

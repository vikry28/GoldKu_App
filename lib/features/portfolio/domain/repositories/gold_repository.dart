import '../../../../core/utils/pagination_result.dart';

abstract class GoldRepository {
  Future<void> buyGold({
    required String userId,
    required double amount,
    required int price,
    required String currency,
  });
  Future<void> sellGold({
    required String userId,
    required double amount,
    required int price,
    required String currency,
  });
  Stream<List<TransactionEntity>> getTransactions(String userId);

  Future<PaginationResult<TransactionEntity>> getTransactionsPaginated(
    String userId, {
    int limit = 20,
    Object? lastDocument,
  });
  Stream<PortfolioEntity?> getPortfolio(String userId);

  // Goal Management
  Future<void> addGoal(String userId, dynamic goal);
  Future<void> updateGoal(String userId, dynamic goal);
  Future<void> deleteGoal(String userId, String goalId);
}

class TransactionEntity {
  final String id;
  final String? formattedId;
  final String userId;
  final String type; // 'buy' or 'sell'
  final double amount;
  final int price;
  final DateTime timestamp;
  final String currency;
  final String status;
  final String? method;
  final String? accountNumber;

  TransactionEntity({
    required this.id,
    this.formattedId,
    required this.userId,
    required this.type,
    required this.amount,
    required this.price,
    required this.timestamp,
    this.currency = 'IDR',
    this.status = 'success',
    this.method,
    this.accountNumber,
  });
}

class PortfolioEntity {
  final String userId;
  final double totalGold;
  final double avgPurchasePrice;
  final int lastProfit;
  final String currency;
  final List<Map<String, dynamic>>? growthHistory;
  final double? digitalGold;
  final double? physicalGold;
  final double? realizedProfit;
  final double? breakEvenPrice;
  final double? todayProfit;

  PortfolioEntity({
    required this.userId,
    required this.totalGold,
    required this.avgPurchasePrice,
    required this.lastProfit,
    this.currency = 'IDR',
    this.growthHistory,
    this.digitalGold,
    this.physicalGold,
    this.realizedProfit,
    this.breakEvenPrice,
    this.todayProfit,
  });
}

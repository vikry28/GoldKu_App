class GoldSale {
  final String userId;
  final double amountGrams;
  final double totalPrice;
  final DateTime timestamp;
  final String currency;

  GoldSale({
    required this.userId,
    required this.amountGrams,
    required this.totalPrice,
    required this.timestamp,
    this.currency = 'IDR',
  });
}

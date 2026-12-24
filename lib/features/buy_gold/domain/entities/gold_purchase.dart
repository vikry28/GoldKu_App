class GoldPurchase {
  final String userId;
  final double amountGrams;
  final int totalPrice;
  final DateTime timestamp;
  final String? paymentMethodId;
  final String currency;

  GoldPurchase({
    required this.userId,
    required this.amountGrams,
    required this.totalPrice,
    required this.timestamp,
    this.paymentMethodId,
    this.currency = 'IDR',
  });
}

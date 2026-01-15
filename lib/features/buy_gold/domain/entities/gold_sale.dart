class GoldSale {
  final String userId;
  final double amountGrams;
  final int totalPrice;
  final DateTime timestamp;
  final String currency;
  final String paymentMethodId; // 'wallet' or 'bank'
  final String? bankAccountId;

  GoldSale({
    required this.userId,
    required this.amountGrams,
    required this.totalPrice,
    required this.timestamp,
    required this.paymentMethodId,
    this.bankAccountId,
    this.currency = 'IDR',
  });
}

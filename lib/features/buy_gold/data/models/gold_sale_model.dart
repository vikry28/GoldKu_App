import '../../domain/entities/gold_sale.dart';

class GoldSaleModel extends GoldSale {
  GoldSaleModel({
    required super.userId,
    required super.amountGrams,
    required super.totalPrice,
    required super.timestamp,
    required super.currency,
    required super.paymentMethodId,
    super.bankAccountId,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'amount': amountGrams,
      'price': totalPrice,
      'timestamp': timestamp.toIso8601String(),
      'type': 'sell_gold',
      'currency': currency,
      'paymentMethodId': paymentMethodId,
      'bankAccountId': bankAccountId,
      'status': 'success',
    };
  }

  factory GoldSaleModel.fromEntity(GoldSale entity) {
    return GoldSaleModel(
      userId: entity.userId,
      amountGrams: entity.amountGrams,
      totalPrice: entity.totalPrice,
      timestamp: entity.timestamp,
      currency: entity.currency,
      paymentMethodId: entity.paymentMethodId,
      bankAccountId: entity.bankAccountId,
    );
  }
}

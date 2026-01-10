import '../../domain/entities/gold_purchase.dart';

class GoldPurchaseModel extends GoldPurchase {
  GoldPurchaseModel({
    required super.userId,
    required super.amountGrams,
    required super.totalPrice,
    required super.timestamp,
    super.paymentMethodId,
    required super.currency,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'amount': amountGrams,
      'price': totalPrice,
      'timestamp': timestamp.toIso8601String(),
      'type': 'buy_gold',
      'paymentMethod': paymentMethodId,
      'currency': currency,
      'status': 'success',
    };
  }

  factory GoldPurchaseModel.fromEntity(GoldPurchase entity) {
    return GoldPurchaseModel(
      userId: entity.userId,
      amountGrams: entity.amountGrams,
      totalPrice: entity.totalPrice,
      timestamp: entity.timestamp,
      paymentMethodId: entity.paymentMethodId,
      currency: entity.currency,
    );
  }
}

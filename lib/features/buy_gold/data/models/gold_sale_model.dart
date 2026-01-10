import '../../domain/entities/gold_sale.dart';

class GoldSaleModel extends GoldSale {
  GoldSaleModel({
    required super.userId,
    required super.amountGrams,
    required super.totalPrice,
    required super.timestamp,
    required super.currency,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'amount': amountGrams,
      'price': totalPrice,
      'timestamp': timestamp.toIso8601String(),
      'type': 'sell',
      'currency': currency,
    };
  }

  factory GoldSaleModel.fromEntity(GoldSale entity) {
    return GoldSaleModel(
      userId: entity.userId,
      amountGrams: entity.amountGrams,
      totalPrice: entity.totalPrice,
      timestamp: entity.timestamp,
      currency: entity.currency,
    );
  }
}

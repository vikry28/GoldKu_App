import '../entities/gold_purchase.dart';
import '../entities/gold_sale.dart';
import '../repositories/buy_gold_repository.dart';

class BuyGoldUseCase {
  final BuyGoldRepository _repository;

  BuyGoldUseCase(this._repository);

  // Constants for minimum limits
  static const double minLimitIDR = 5000;
  static const double minLimitUSD = 0.5; // Example: $0.5 for USD

  Future<String> executePurchase(GoldPurchase purchase) async {
    // Limits are in IDR since totalPrice is now IDR integer
    if (purchase.totalPrice < minLimitIDR) {
      throw Exception('Minimum purchase is Rp 5.000');
    }
    return _repository.executePurchase(purchase);
  }

  Future<String> executeSale(GoldSale sale) async {
    if (sale.totalPrice < minLimitIDR) {
      throw Exception('Minimum sale is Rp 5.000');
    }
    return _repository.executeSale(sale);
  }
}

import '../entities/gold_purchase.dart';
import '../entities/gold_sale.dart';
import '../repositories/buy_gold_repository.dart';

class BuyGoldUseCase {
  final BuyGoldRepository _repository;

  BuyGoldUseCase(this._repository);

  // Constants for minimum limits
  static const double minLimitIDR = 5000;
  static const double minLimitUSD = 0.5; // Example: $0.5 for USD

  Future<void> executePurchase(GoldPurchase purchase) async {
    final minLimit = purchase.currency == 'IDR' ? minLimitIDR : minLimitUSD;
    final currencySymbol = purchase.currency == 'IDR' ? 'Rp' : '\$';

    // Format minimum string for error message
    final minFormatted = purchase.currency == 'IDR' ? '5.000' : '0.5';

    if (purchase.totalPrice < minLimit) {
      throw Exception('Minimum purchase is $currencySymbol $minFormatted');
    }
    return _repository.executePurchase(purchase);
  }

  Future<void> executeSale(GoldSale sale) async {
    final minLimit = sale.currency == 'IDR' ? minLimitIDR : minLimitUSD;
    final currencySymbol = sale.currency == 'IDR' ? 'Rp' : '\$';

    final minFormatted = sale.currency == 'IDR' ? '5.000' : '0.5';

    if (sale.totalPrice < minLimit) {
      throw Exception('Minimum sale is $currencySymbol $minFormatted');
    }
    return _repository.executeSale(sale);
  }
}

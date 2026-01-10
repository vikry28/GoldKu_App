import '../entities/gold_purchase.dart';
import '../entities/gold_sale.dart';

abstract class BuyGoldRepository {
  Future<void> executePurchase(GoldPurchase purchase);
  Future<void> executeSale(GoldSale sale);
}

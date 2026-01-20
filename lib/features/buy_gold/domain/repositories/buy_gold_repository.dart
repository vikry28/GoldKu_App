import '../entities/gold_purchase.dart';
import '../entities/gold_sale.dart';

abstract class BuyGoldRepository {
  Future<String> executePurchase(GoldPurchase purchase);
  Future<String> executeSale(GoldSale sale);
}

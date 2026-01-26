import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/utils/exceptions.dart';
import '../../../../core/utils/transaction_id_generator.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/transaction_limits.dart';
import '../../domain/entities/gold_purchase.dart';
import '../../domain/entities/gold_sale.dart';
import '../../domain/repositories/buy_gold_repository.dart';
import '../models/gold_purchase_model.dart';
import '../models/gold_sale_model.dart';

class BuyGoldRepositoryImpl implements BuyGoldRepository {
  final FirebaseFirestore _firestore;

  BuyGoldRepositoryImpl(this._firestore);

  Future<void> _checkTransactionLimit(String userId) async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final querySnapshot = await _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .where('type', whereIn: ['buy_gold', 'sell_gold'])
        .where('timestamp', isGreaterThanOrEqualTo: startOfDay)
        .where('timestamp', isLessThan: endOfDay)
        .get();

    if (querySnapshot.docs.length >= 20) {
      throw TransactionLimitException(
        'Daily transaction limit reached (max 20 transactions per day)',
      );
    }
  }

  @override
  Future<String> executePurchase(GoldPurchase purchase) async {
    TransactionLimits.validateGold(purchase.amountGrams, 'purchase');
    await _checkTransactionLimit(purchase.userId);

    // IDEMPOTENCY
    final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 5000;
    final idempotencyKey =
        'buy_gold_${purchase.userId}_${purchase.totalPrice}_${purchase.amountGrams.toStringAsFixed(4)}_$timestamp';

    final existingTx = await _firestore
        .collection('transactions')
        .where('userId', isEqualTo: purchase.userId)
        .where('idempotencyKey', isEqualTo: idempotencyKey)
        .limit(1)
        .get();

    if (existingTx.docs.isNotEmpty) {
      return existingTx.docs.first.id;
    }

    final model = GoldPurchaseModel.fromEntity(purchase);
    final portfolioDoc = _firestore
        .collection('portfolios')
        .doc(purchase.userId);
    final walletDoc = _firestore.collection('wallets').doc(purchase.userId);
    final transactionDoc = _firestore.collection('transactions').doc();

    await _firestore.runTransaction((transaction) async {
      final isInstant = purchase.paymentMethodId == 'wallet';
      final walletSnap = isInstant ? await transaction.get(walletDoc) : null;
      final portfolioSnap = await transaction.get(portfolioDoc);

      if (isInstant) {
        final currentBal =
            (walletSnap?.data()?['balance'] as num?)?.toInt() ?? 0;
        if (currentBal < purchase.totalPrice) {
          throw Exception('Insufficient wallet balance');
        }

        transaction.update(walletDoc, {
          'balance': FieldValue.increment(-purchase.totalPrice),
          'lastUpdate': FieldValue.serverTimestamp(),
        });
      }

      final txData = model.toJson()..remove('timestamp');
      txData['id'] = transactionDoc.id;
      txData['formattedId'] = TransactionIdGenerator.generate(
        TransactionIdGenerator.getPrefixFromType('buy_gold'),
      );
      txData['idempotencyKey'] = idempotencyKey;
      txData['timestamp'] = FieldValue.serverTimestamp();
      txData['status'] = isInstant ? 'success' : 'pending';
      transaction.set(transactionDoc, txData);

      // CRITICAL: Only update portfolio if payment is successful (wallet)
      if (isInstant) {
        if (!portfolioSnap.exists) {
          transaction.set(portfolioDoc, {
            'userId': purchase.userId,
            'totalGold': purchase.amountGrams,
            'avgPurchasePrice': purchase.totalPrice / purchase.amountGrams,
            'currency': purchase.currency,
            'lastProfit': 0,
            'lastUpdate': FieldValue.serverTimestamp(),
          });
        } else {
          final data = portfolioSnap.data()!;
          final currentGram = (data['totalGold'] as num?)?.toDouble() ?? 0.0;
          double currentAvg =
              (data['avgPurchasePrice'] as num?)?.toDouble() ?? 0.0;
          final currentCurrency = data['currency'] as String? ?? 'IDR';

          if (currentCurrency != purchase.currency) {
            currentAvg = CurrencyFormatter.convert(
              currentAvg,
              currentCurrency,
              purchase.currency,
            );
          }

          final newGram = currentGram + purchase.amountGrams;
          final newAvg =
              ((currentGram * currentAvg) + purchase.totalPrice) / newGram;

          transaction.update(portfolioDoc, {
            'totalGold': newGram,
            'avgPurchasePrice': newAvg,
            'currency': purchase.currency,
            'lastUpdate': FieldValue.serverTimestamp(),
          });
        }
      }
    });
    return transactionDoc.id;
  }

  @override
  Future<String> executeSale(GoldSale sale) async {
    TransactionLimits.validateGold(sale.amountGrams, 'sale');
    await _checkTransactionLimit(sale.userId);

    // IDEMPOTENCY
    final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 5000;
    final idempotencyKey =
        'sell_gold_${sale.userId}_${sale.totalPrice}_${sale.amountGrams.toStringAsFixed(4)}_$timestamp';

    final existingTx = await _firestore
        .collection('transactions')
        .where('userId', isEqualTo: sale.userId)
        .where('idempotencyKey', isEqualTo: idempotencyKey)
        .limit(1)
        .get();

    if (existingTx.docs.isNotEmpty) {
      return existingTx.docs.first.id;
    }

    final model = GoldSaleModel.fromEntity(sale);
    final portfolioDoc = _firestore.collection('portfolios').doc(sale.userId);
    final walletDoc = _firestore.collection('wallets').doc(sale.userId);
    final transactionDoc = _firestore.collection('transactions').doc();

    await _firestore.runTransaction((transaction) async {
      final portfolioSnap = await transaction.get(portfolioDoc);
      final walletSnap = await transaction.get(walletDoc);

      if (!portfolioSnap.exists) throw Exception('Portfolio not found');

      final data = portfolioSnap.data()!;
      final currentGram = (data['totalGold'] as num?)?.toDouble() ?? 0.0;
      if (currentGram < sale.amountGrams) {
        throw Exception('Insufficient gold balance');
      }

      transaction.update(portfolioDoc, {
        'totalGold': currentGram - sale.amountGrams,
        'lastUpdate': FieldValue.serverTimestamp(),
      });

      final isInstant = sale.paymentMethodId == 'wallet';
      final txData = model.toJson()..remove('timestamp');
      txData['id'] = transactionDoc.id;
      txData['formattedId'] = TransactionIdGenerator.generate(
        TransactionIdGenerator.getPrefixFromType('sell_gold'),
      );
      txData['idempotencyKey'] = idempotencyKey;
      txData['timestamp'] = FieldValue.serverTimestamp();
      txData['status'] = isInstant ? 'success' : 'pending';
      transaction.set(transactionDoc, txData);

      if (isInstant) {
        if (walletSnap.exists) {
          transaction.update(walletDoc, {
            'balance': FieldValue.increment(sale.totalPrice),
            'lastUpdate': FieldValue.serverTimestamp(),
          });
        } else {
          transaction.set(walletDoc, {
            'userId': sale.userId,
            'balance': sale.totalPrice,
            'lastUpdate': FieldValue.serverTimestamp(),
          });
        }
      }
    });
    return transactionDoc.id;
  }
}

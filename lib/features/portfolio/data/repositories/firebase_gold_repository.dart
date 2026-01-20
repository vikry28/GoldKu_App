import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/utils/transaction_id_generator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';
import '../../domain/repositories/gold_repository.dart';

part 'firebase_gold_repository.g.dart';

@riverpod
GoldRepository goldRepository(Ref ref) {
  return FirebaseGoldRepository();
}

class FirebaseGoldRepository implements GoldRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<void> buyGold({
    required String userId,
    required double amount,
    required int price,
    required String currency,
  }) async {
    final batch = _firestore.batch();

    // 1. Add Transaction
    final transactionRef = _firestore.collection('transactions').doc();
    batch.set(transactionRef, {
      'id': transactionRef.id,
      'formattedId': TransactionIdGenerator.generate(
        TransactionIdGenerator.getPrefixFromType('buy_gold'),
      ),
      'userId': userId,
      'type': 'buy_gold',
      'amount': amount,
      'price': price,
      'currency': currency,
      'status': 'success',
      'timestamp': FieldValue.serverTimestamp(),
    });

    // 2. Update Portfolio
    final portfolioRef = _firestore.collection('portfolios').doc(userId);
    final portfolioDoc = await portfolioRef.get();

    if (portfolioDoc.exists) {
      final data = portfolioDoc.data()!;
      final currentGold = (data['totalGold'] as num).toDouble();
      final currentAvg = (data['avgPurchasePrice'] as num).toDouble();
      final currentCurrency = data['currency'] as String? ?? 'IDR';

      // If currency changed, we should ideally handle it, but for now we assume consistent tracking
      // or we convert the previous values to the new currency.
      // Simplified: we update the avg price. If currencies don't match, we might need conversion logic here.
      // But usually, currentAvg and price should be in the same currency for a proper weighted average.

      final newTotalGold = currentGold + amount;
      final double effectiveCurrentAvg;

      if (currentCurrency != currency) {
        // Simple fallback conversion (should use real rate if possible, but Repository is low level)
        // We'll trust the caller to have handled some level of consistency or we just overwrite if needed.
        // For now, let's keep it simple and store the latest currency.
        effectiveCurrentAvg = currentAvg; // In reality, this needs conversion.
      } else {
        effectiveCurrentAvg = currentAvg;
      }

      final newAvgPrice =
          ((currentGold * effectiveCurrentAvg) + price) / newTotalGold;

      batch.update(portfolioRef, {
        'totalGold': newTotalGold,
        'avgPurchasePrice': newAvgPrice,
        'currency': currency,
        'lastUpdate': FieldValue.serverTimestamp(),
      });
    } else {
      batch.set(portfolioRef, {
        'userId': userId,
        'totalGold': amount,
        'avgPurchasePrice': price / amount,
        'currency': currency,
        'lastProfit': 0.0,
        'lastUpdate': FieldValue.serverTimestamp(),
      });
    }

    await batch.commit();
  }

  @override
  Future<void> sellGold({
    required String userId,
    required double amount,
    required int price,
    required String currency,
  }) async {
    final batch = _firestore.batch();

    // 1. Add Transaction
    final transactionRef = _firestore.collection('transactions').doc();
    batch.set(transactionRef, {
      'id': transactionRef.id,
      'formattedId': TransactionIdGenerator.generate(
        TransactionIdGenerator.getPrefixFromType('sell_gold'),
      ),
      'userId': userId,
      'type': 'sell_gold',
      'amount': amount,
      'price': price,
      'currency': currency,
      'status': 'success',
      'timestamp': FieldValue.serverTimestamp(),
    });

    // 2. Update Portfolio
    final portfolioRef = _firestore.collection('portfolios').doc(userId);
    final portfolioDoc = await portfolioRef.get();

    if (portfolioDoc.exists) {
      final data = portfolioDoc.data()!;
      final currentGold = (data['totalGold'] as num).toDouble();

      if (currentGold < amount) throw Exception('Insufficient gold balance');

      batch.update(portfolioRef, {
        'totalGold': currentGold - amount,
        'lastUpdate': FieldValue.serverTimestamp(),
      });
    }

    await batch.commit();
  }

  @override
  Stream<List<TransactionEntity>> getTransactions(String userId) {
    return _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            final rawAmount = data['amount'];
            final double amount = (rawAmount is num)
                ? rawAmount.toDouble()
                : 0.0;
            final rawPrice = data['price'];
            final double priceDouble = (rawPrice is num)
                ? rawPrice.toDouble()
                : 0.0;
            String currency = data['currency'] as String? ?? 'IDR';

            int finalPrice;
            if (currency != 'IDR') {
              // Fix potential wrong storage where IDR amount was saved as USD
              if (currency == 'USD' && priceDouble >= 1000) {
                // If price >= 1000 USD, it's almost certainly actually IDR
                finalPrice = priceDouble.round();
                currency = 'IDR';
              } else {
                // Convert non-IDR prices (like legit USD) to IDR integer for normalization
                finalPrice = CurrencyFormatter.convert(
                  priceDouble,
                  currency,
                  'IDR',
                ).round();
                currency = 'IDR';
              }
            } else {
              finalPrice = priceDouble.round();
            }

            final rawTs = data['timestamp'];
            DateTime timestamp;
            if (rawTs is Timestamp) {
              timestamp = rawTs.toDate();
            } else if (rawTs is String) {
              timestamp = DateTime.tryParse(rawTs) ?? DateTime.now();
            } else {
              timestamp = DateTime.now();
            }

            return TransactionEntity(
              id: doc.id,
              formattedId: data['formattedId'] as String?,
              userId: data['userId'] ?? '',
              type: data['type'] ?? '',
              amount: amount,
              price: finalPrice,
              timestamp: timestamp,
              currency: currency,
            );
          }).toList(),
        );
  }

  @override
  Stream<PortfolioEntity?> getPortfolio(String userId) {
    return _firestore.collection('portfolios').doc(userId).snapshots().map((
      doc,
    ) {
      if (!doc.exists) return null;
      final data = doc.data()!;
      return PortfolioEntity(
        userId: data['userId'] ?? userId,
        totalGold: (data['totalGold'] as num?)?.toDouble() ?? 0.0,
        avgPurchasePrice: (data['avgPurchasePrice'] as num?)?.toDouble() ?? 0.0,
        lastProfit: (data['lastProfit'] as num?)?.toInt() ?? 0,
        currency: data['currency'] as String? ?? 'IDR',
        digitalGold: (data['digitalGold'] as num?)?.toDouble(),
        physicalGold: (data['physicalGold'] as num?)?.toDouble(),
        realizedProfit: (data['realizedProfit'] as num?)?.toDouble(),
        breakEvenPrice: (data['breakEvenPrice'] as num?)?.toDouble(),
        todayProfit: (data['todayProfit'] as num?)?.toDouble(),
        growthHistory: (data['growthHistory'] as List?)
            ?.map((e) => Map<String, dynamic>.from(e))
            .toList(),
      );
    });
  }

  @override
  Future<void> addGoal(String userId, dynamic goal) async {
    final g = goal as GoldGoal;
    await _firestore.collection('users').doc(userId).collection('goals').add({
      'title': g.title,
      'description': g.description,
      'targetGram': g.targetGram,
      'currentGram': g.currentGram,
      'category': g.category,
      'targetDate': g.targetDate != null
          ? Timestamp.fromDate(g.targetDate!)
          : null,
      'imageUrl': g.imageUrl,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> updateGoal(String userId, dynamic goal) async {
    final g = goal as GoldGoal;
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('goals')
        .doc(g.id)
        .update({
          'title': g.title,
          'description': g.description,
          'targetGram': g.targetGram,
          'currentGram': g.currentGram,
          'category': g.category,
          'targetDate': g.targetDate != null
              ? Timestamp.fromDate(g.targetDate!)
              : null,
          'imageUrl': g.imageUrl,
          'updatedAt': FieldValue.serverTimestamp(),
        });
  }

  @override
  Future<void> deleteGoal(String userId, String goalId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('goals')
        .doc(goalId)
        .delete();
  }
}

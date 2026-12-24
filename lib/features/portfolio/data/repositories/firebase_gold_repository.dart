import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/utils/pagination_result.dart';
import '../../../../core/utils/transaction_id_generator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/transaction_limits.dart';
import '../../../../core/utils/exceptions.dart';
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
    TransactionLimits.validateGold(amount, 'purchase');
    // IDEMPOTENCY
    final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 5000;
    final idempotencyKey =
        'buy_gold_v2_${userId}_${price}_${amount.toStringAsFixed(4)}_$timestamp';

    final existingTx = await _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .where('idempotencyKey', isEqualTo: idempotencyKey)
        .limit(1)
        .get();

    if (existingTx.docs.isNotEmpty) {
      return;
    }

    final portfolioRef = _firestore.collection('portfolios').doc(userId);
    final transactionRef = _firestore.collection('transactions').doc();

    await _firestore.runTransaction((transaction) async {
      // 1. Read Current Portfolio (INSIDE transaction)
      final portfolioDoc = await transaction.get(portfolioRef);

      // 2. Add Transaction Record
      transaction.set(transactionRef, {
        'id': transactionRef.id,
        'formattedId': TransactionIdGenerator.generate(
          TransactionIdGenerator.getPrefixFromType('buy_gold'),
        ),
        'userId': userId,
        'idempotencyKey': idempotencyKey,
        'type': 'buy_gold',
        'amount': amount,
        'price': price,
        'currency': currency,
        'status': 'success',
        'timestamp': FieldValue.serverTimestamp(),
      });

      // 3. Update or Create Portfolio
      if (portfolioDoc.exists) {
        final data = portfolioDoc.data()!;
        final currentGold = (data['totalGold'] as num).toDouble();
        final currentAvg = (data['avgPurchasePrice'] as num).toDouble();

        final newTotalGold = currentGold + amount;
        final newAvgPrice = ((currentGold * currentAvg) + price) / newTotalGold;

        transaction.update(portfolioRef, {
          'totalGold': newTotalGold,
          'avgPurchasePrice': newAvgPrice,
          'currency': currency,
          'lastUpdate': FieldValue.serverTimestamp(),
        });
      } else {
        transaction.set(portfolioRef, {
          'userId': userId,
          'totalGold': amount,
          'avgPurchasePrice': price / amount,
          'currency': currency,
          'lastProfit': 0.0,
          'lastUpdate': FieldValue.serverTimestamp(),
        });
      }
    });
  }

  @override
  Future<void> sellGold({
    required String userId,
    required double amount,
    required int price,
    required String currency,
  }) async {
    TransactionLimits.validateGold(amount, 'sale');
    // IDEMPOTENCY
    final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 5000;
    final idempotencyKey =
        'sell_gold_v2_${userId}_${price}_${amount.toStringAsFixed(4)}_$timestamp';

    final existingTx = await _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .where('idempotencyKey', isEqualTo: idempotencyKey)
        .limit(1)
        .get();

    if (existingTx.docs.isNotEmpty) {
      return;
    }

    final portfolioRef = _firestore.collection('portfolios').doc(userId);
    final transactionRef = _firestore.collection('transactions').doc();

    await _firestore.runTransaction((transaction) async {
      // 1. Read Current Portfolio (INSIDE transaction)
      final portfolioDoc = await transaction.get(portfolioRef);

      if (!portfolioDoc.exists) {
        throw Exception('Portfolio not found');
      }

      final data = portfolioDoc.data()!;
      final currentGold = (data['totalGold'] as num).toDouble();

      if (currentGold < amount) {
        throw Exception('Insufficient gold balance');
      }

      // 2. Add Transaction Record
      transaction.set(transactionRef, {
        'id': transactionRef.id,
        'formattedId': TransactionIdGenerator.generate(
          TransactionIdGenerator.getPrefixFromType('sell_gold'),
        ),
        'userId': userId,
        'idempotencyKey': idempotencyKey,
        'type': 'sell_gold',
        'amount': amount,
        'price': price,
        'currency': currency,
        'status': 'success',
        'timestamp': FieldValue.serverTimestamp(),
      });

      // 3. Update Portfolio
      transaction.update(portfolioRef, {
        'totalGold': currentGold - amount,
        'lastUpdate': FieldValue.serverTimestamp(),
      });
    });
  }

  @override
  Stream<List<TransactionEntity>> getTransactions(String userId) {
    return _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .limit(20) // Keep stream lightweight
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map(_mapDocumentToTransaction).toList(),
        );
  }

  @override
  Future<PaginationResult<TransactionEntity>> getTransactionsPaginated(
    String userId, {
    int limit = 20,
    Object? lastDocument,
  }) async {
    if (limit < 1 || limit > 100) {
      throw ValidationException('Limit must be between 1 and 100');
    }

    Query query = _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .limit(limit);

    if (lastDocument != null && lastDocument is DocumentSnapshot) {
      query = query.startAfterDocument(lastDocument);
    }

    final snapshot = await query.get();
    final items = snapshot.docs.map(_mapDocumentToTransaction).toList();

    return PaginationResult(
      items: items,
      lastDocument: snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
      hasMore: items.length == limit,
    );
  }

  TransactionEntity _mapDocumentToTransaction(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final rawAmount = data['amount'];
    final double amount = (rawAmount is num) ? rawAmount.toDouble() : 0.0;
    final rawPrice = data['price'];
    final double priceDouble = (rawPrice is num) ? rawPrice.toDouble() : 0.0;
    String currency = data['currency'] as String? ?? 'IDR';

    int finalPrice;
    if (currency != 'IDR') {
      if (currency == 'USD' && priceDouble >= 1000) {
        finalPrice = priceDouble.round();
        currency = 'IDR';
      } else {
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
      status: data['status'] as String? ?? 'success',
      method: data['method'] as String?,
      accountNumber: data['accountNumber'] as String?,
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

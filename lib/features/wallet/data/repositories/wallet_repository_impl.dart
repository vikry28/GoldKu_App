import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/utils/transaction_id_generator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/payment_method.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../../domain/entities/bank_account.dart';
import '../models/bank_account_model.dart';
import '../../../../core/utils/logger.dart';

part 'wallet_repository_impl.g.dart';

@riverpod
WalletRepository walletRepository(Ref ref) {
  return WalletRepositoryImpl();
}

/// Implementation of WalletRepository with Firebase and mock payment gateway
class WalletRepositoryImpl implements WalletRepository {
  final FirebaseFirestore _firestore;

  WalletRepositoryImpl({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<List<PaymentMethod>> getPaymentMethods() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      const PaymentMethod(
        id: 'wallet',
        name: 'Saldo GoldKu',
        description: 'Bayar pakai saldo aplikasi',
        type: PaymentType.eWallet,
        iconPath: 'assets/images/payment/app_balance.png',
        adminFee: 0,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'bca_va',
        name: 'Bank BCA',
        description: 'Virtual Account otomatis',
        type: PaymentType.bankTransfer,
        iconPath: 'assets/images/payment/bca.png',
        adminFee: 1000,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'mandiri_va',
        name: 'Bank Mandiri',
        description: 'Virtual Account otomatis',
        type: PaymentType.bankTransfer,
        iconPath: 'assets/images/payment/mandiri.png',
        adminFee: 1000,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'bri_va',
        name: 'Bank BRI',
        description: 'Virtual Account otomatis',
        type: PaymentType.bankTransfer,
        iconPath: 'assets/images/payment/bri.png',
        adminFee: 1000,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'bni_va',
        name: 'Bank BNI',
        description: 'Virtual Account otomatis',
        type: PaymentType.bankTransfer,
        iconPath: 'assets/images/payment/bni.png',
        adminFee: 1000,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'gopay',
        name: 'GoPay',
        description: 'Verifikasi instan',
        type: PaymentType.eWallet,
        iconPath: 'assets/images/payment/gopay.png',
        adminFee: 0,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'ovo',
        name: 'OVO',
        description: 'Verifikasi instan',
        type: PaymentType.eWallet,
        iconPath: 'assets/images/payment/ovo.png',
        adminFee: 0,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'shopeepay',
        name: 'ShopeePay',
        description: 'Verifikasi instan',
        type: PaymentType.eWallet,
        iconPath: 'assets/images/payment/shopeepay.png',
        adminFee: 0,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'dana',
        name: 'DANA',
        description: 'Verifikasi instan',
        type: PaymentType.eWallet,
        iconPath: 'assets/images/payment/dana.png',
        adminFee: 0,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'linkaja',
        name: 'LinkAja',
        description: 'Verifikasi instan',
        type: PaymentType.eWallet,
        iconPath: 'assets/images/payment/linkaja.png',
        adminFee: 0,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'indomaret',
        name: 'Indomaret',
        description: 'Bayar di kasir',
        type: PaymentType.retail,
        iconPath: 'assets/images/payment/indomaret.png',
        adminFee: 2500,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'alfamart',
        name: 'Alfamart',
        description: 'Bayar di kasir',
        type: PaymentType.retail,
        iconPath: 'assets/images/payment/alfamart.png',
        adminFee: 2500,
        isActive: true,
      ),
      const PaymentMethod(
        id: 'qris',
        name: 'QRIS',
        description: 'Scan QR Code',
        type: PaymentType.qris,
        iconPath: 'assets/images/payment/qris.png',
        adminFee: 0.7, // percentage
        isActive: true,
      ),
      const PaymentMethod(
        id: 'credit_card',
        name: 'Kartu Kredit',
        description: 'Visa, Mastercard, JCB',
        type: PaymentType.creditCard,
        iconPath: 'assets/images/payment/credit_card.png',
        adminFee: 2.9, // percentage
        isActive: true,
      ),
    ];
  }

  @override
  Future<String> topUp(
    int amount,
    String paymentMethodId, {
    String currency = 'IDR',
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');

    try {
      AppLogger.info('Processing top-up: $amount via $paymentMethodId');

      // Simulate payment gateway delay
      await Future.delayed(const Duration(seconds: 1));

      final batch = _firestore.batch();

      // 1. Update Balance in wallets/{uid}
      final balanceRef = _firestore.collection('wallets').doc(user.uid);

      batch.set(balanceRef, {
        'balance': FieldValue.increment(amount),
        'lastUpdate': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      // 2. Add Transaction Record
      final txRef = _firestore.collection('transactions').doc();
      batch.set(txRef, {
        'id': txRef.id,
        'formattedId': TransactionIdGenerator.generate(
          TransactionIdGenerator.getPrefixFromType('topup'),
        ),
        'userId': user.uid,
        'title': 'Top Up',
        'type': 'topup', // Lowercase matched
        'amount': amount,
        'price': amount, // 1:1 for IDR
        'totalPrice': amount,
        'gram': 0,
        'method': paymentMethodId,
        'status': 'success',
        'currency': currency,
        'timestamp': FieldValue.serverTimestamp(), // Metched field
        'description': 'Top Up via $paymentMethodId',
      });

      await batch.commit();
      AppLogger.info('Top-up successful');
      return txRef.id;
    } catch (e, stack) {
      AppLogger.error('Top-up failed', e, stack);
      rethrow;
    }
  }

  @override
  Future<void> payWithBalance(int amount) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');

    try {
      // Check sufficiency handled by UI/ViewModel usually, but good to verify here
      // For now, optimistic update via decrement

      final balanceRef = _firestore.collection('wallets').doc(user.uid);

      await balanceRef.update({
        'balance': FieldValue.increment(-amount),
        'lastUpdate': FieldValue.serverTimestamp(),
      });

      AppLogger.info('Payment with balance: $amount');
    } catch (e, stack) {
      AppLogger.error('Payment with balance failed', e, stack);
      rethrow;
    }
  }

  @override
  Future<int> getBalance() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return 0;

    try {
      final doc = await _firestore.collection('wallets').doc(user.uid).get();

      if (doc.exists) {
        return (doc.data()?['balance'] as num?)?.toInt() ?? 0;
      }
      return 0;
    } catch (e, stack) {
      AppLogger.error('Get balance failed', e, stack);
      return 0;
    }
  }

  @override
  Stream<int> watchBalance(String userId) {
    return _firestore.collection('wallets').doc(userId).snapshots().map((
      snapshot,
    ) {
      if (snapshot.exists) {
        return (snapshot.data()?['balance'] as num?)?.toInt() ?? 0;
      }
      // Initialize if missing? No, read-only stream.
      return 0;
    });
  }

  @override
  Future<List<BankAccount>> getBankAccounts() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return [];

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('bank_accounts')
          .get();

      final now = DateTime.now();
      final List<BankAccount> accounts = [];

      for (var doc in snapshot.docs) {
        var model = BankAccountModel.fromJson(doc.data(), doc.id);

        // Auto-verify simulation if due (keeping the user's logic)
        if (!model.isVerified &&
            model.verificationDueAt != null &&
            model.verificationDueAt!.isBefore(now)) {
          final updatedModel = BankAccountModel(
            id: model.id,
            bankName: model.bankName,
            accountNumber: model.accountNumber,
            ownerName: model.ownerName,
            isVerified: true,
            addedAt: model.addedAt,
            verifiedAt: DateTime.now(),
          );
          await doc.reference.update(updatedModel.toJson());
          accounts.add(updatedModel);
        } else {
          accounts.add(model);
        }
      }
      return accounts;
    } catch (e) {
      AppLogger.error('Error fetching bank accounts from Firestore: $e');
      return [];
    }
  }

  @override
  Future<String> addBankAccount(BankAccount account) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');

    try {
      final docRef = _firestore
          .collection('users')
          .doc(user.uid)
          .collection('bank_accounts')
          .doc();

      final model = BankAccountModel(
        id: docRef.id,
        bankName: account.bankName,
        accountNumber: account.accountNumber,
        ownerName: account.ownerName,
        isVerified: account.isVerified,
        addedAt: account.addedAt,
        verifiedAt: account.verifiedAt,
        verificationRequestedAt: account.verificationRequestedAt,
        verificationDueAt: account.verificationDueAt,
      );

      await docRef.set(model.toJson());
      AppLogger.info('Bank account added to Firestore: ${account.bankName}');
      return docRef.id;
    } catch (e) {
      AppLogger.error('Error adding bank account: $e');
      rethrow;
    }
  }

  @override
  Future<void> verifyBankAccount(String accountId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');

    try {
      final docRef = _firestore
          .collection('users')
          .doc(user.uid)
          .collection('bank_accounts')
          .doc(accountId);

      final doc = await docRef.get();
      if (!doc.exists) throw Exception('Account not found');

      final now = DateTime.now();
      final due = now.add(const Duration(minutes: 20));

      await docRef.update({
        'verificationRequestedAt': now,
        'verificationDueAt': due,
        'isVerified': false, // Still false until due
      });

      AppLogger.info('Verification requested in Firestore: $accountId');
    } catch (e) {
      AppLogger.error('Error requesting verification: $e');
      rethrow;
    }
  }

  @override
  Future<String> withdraw(
    int amount,
    String paymentMethodId,
    String accountNumber, {
    String currency = 'IDR',
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');

    try {
      AppLogger.info('Processing withdrawal: $amount');

      final batch = _firestore.batch();

      // 1. Decrement Balance
      final balanceRef = _firestore.collection('wallets').doc(user.uid);

      batch.update(balanceRef, {
        'balance': FieldValue.increment(-amount),
        'lastUpdate': FieldValue.serverTimestamp(),
      });

      // 2. Add Transaction Record
      final txRef = _firestore.collection('transactions').doc();
      batch.set(txRef, {
        'id': txRef.id,
        'formattedId': TransactionIdGenerator.generate(
          TransactionIdGenerator.getPrefixFromType('withdrawal'),
        ),
        'userId': user.uid,
        'title': 'Withdrawal',
        'type': 'withdrawal',
        'amount': amount,
        'price': amount,
        'totalPrice': amount,
        'gram': 0,
        'method': paymentMethodId,
        'accountNumber': accountNumber,
        'status': 'success',
        'currency': currency,
        'timestamp': FieldValue.serverTimestamp(), // Match GoldRepository
        'description': 'Withdrawal to $paymentMethodId ($accountNumber)',
      });

      await batch.commit();

      AppLogger.info(
        'Withdrawal success: $amount to $paymentMethodId - $accountNumber',
      );
      return txRef.id;
    } catch (e, stack) {
      AppLogger.error('Withdrawal failed', e, stack);
      rethrow;
    }
  }

  @override
  Future<String> transfer(
    int amount,
    String destinationUser, {
    String currency = 'IDR',
  }) async {
    // Implement similar to withdraw/topUp if needed
    // Leaving basic logs for now or implement if requested
    try {
      await Future.delayed(const Duration(seconds: 1));
      // Not implemented strictly as it needs destination user lookup
      AppLogger.info('Transfer: $amount to $destinationUser');
      return 'mock_tx_id';
    } catch (e) {
      rethrow;
    }
  }
}

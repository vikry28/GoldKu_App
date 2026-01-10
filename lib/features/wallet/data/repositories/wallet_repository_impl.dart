import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/payment_method.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../../domain/entities/bank_account.dart';
import '../../../../core/utils/logger.dart';

part 'wallet_repository_impl.g.dart';

@riverpod
WalletRepository walletRepository(Ref ref) {
  return WalletRepositoryImpl();
}

/// Implementation of WalletRepository with Firebase and mock payment gateway
class WalletRepositoryImpl implements WalletRepository {
  final FirebaseFirestore _firestore;

  // In-memory simulation for demo (replace with actual payment gateway)
  final List<BankAccount> _bankAccounts = [];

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
  Future<void> topUp(double amount, String paymentMethodId) async {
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
        'userId': user.uid,
        'title': 'Top Up',
        'type': 'topup', // Lowercase matched
        'amount': amount,
        'price': amount, // 1:1 for IDR
        'totalPrice': amount,
        'gram': 0,
        'method': paymentMethodId,
        'status': 'success',
        'timestamp': FieldValue.serverTimestamp(), // Metched field
        'description': 'Top Up via $paymentMethodId',
      });

      await batch.commit();
      AppLogger.info('Top-up successful');
    } catch (e, stack) {
      AppLogger.error('Top-up failed', e, stack);
      rethrow;
    }
  }

  @override
  Future<void> payWithBalance(double amount) async {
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
  Future<double> getBalance() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return 0.0;

    try {
      final doc = await _firestore.collection('wallets').doc(user.uid).get();

      if (doc.exists) {
        return (doc.data()?['balance'] as num?)?.toDouble() ?? 0.0;
      }
      return 0.0;
    } catch (e, stack) {
      AppLogger.error('Get balance failed', e, stack);
      return 0.0;
    }
  }

  @override
  Stream<double> watchBalance(String userId) {
    return _firestore.collection('wallets').doc(userId).snapshots().map((
      snapshot,
    ) {
      if (snapshot.exists) {
        return (snapshot.data()?['balance'] as num?)?.toDouble() ?? 0.0;
      }
      // Initialize if missing? No, read-only stream.
      return 0.0;
    });
  }

  @override
  Future<List<dynamic>> getBankAccounts() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final now = DateTime.now();
    for (var i = 0; i < _bankAccounts.length; i++) {
      final a = _bankAccounts[i];
      if (!a.isVerified &&
          a.verificationDueAt != null &&
          a.verificationDueAt!.isBefore(now)) {
        _bankAccounts[i] = BankAccount(
          id: a.id,
          bankName: a.bankName,
          accountNumber: a.accountNumber,
          ownerName: a.ownerName,
          isVerified: true,
          addedAt: a.addedAt,
          verifiedAt: DateTime.now(),
        );
      }
    }
    return List.of(_bankAccounts);
  }

  @override
  Future<void> addBankAccount(dynamic account) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (account is BankAccount) {
      _bankAccounts.add(account);
      AppLogger.info('Bank account added: ${account.bankName}');
    }
  }

  @override
  Future<void> verifyBankAccount(String accountId) async {
    final idx = _bankAccounts.indexWhere((a) => a.id == accountId);
    if (idx == -1) throw Exception('Account not found');
    final now = DateTime.now();
    final due = now.add(const Duration(minutes: 20));
    final old = _bankAccounts[idx];
    _bankAccounts[idx] = BankAccount(
      id: old.id,
      bankName: old.bankName,
      accountNumber: old.accountNumber,
      ownerName: old.ownerName,
      isVerified: false,
      addedAt: old.addedAt,
      verifiedAt: null,
      verificationRequestedAt: now,
      verificationDueAt: due,
    );
    AppLogger.info('Verification requested for account: $accountId');
  }

  @override
  Future<void> withdraw(
    double amount,
    String paymentMethodId,
    String accountNumber,
  ) async {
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
        'timestamp': FieldValue.serverTimestamp(), // Match GoldRepository
        'description': 'Withdrawal to $paymentMethodId ($accountNumber)',
      });

      await batch.commit();

      AppLogger.info(
        'Withdrawal success: $amount to $paymentMethodId - $accountNumber',
      );
    } catch (e, stack) {
      AppLogger.error('Withdrawal failed', e, stack);
      rethrow;
    }
  }

  @override
  Future<void> transfer(double amount, String destinationUser) async {
    // Implement similar to withdraw/topUp if needed
    // Leaving basic logs for now or implement if requested
    try {
      await Future.delayed(const Duration(seconds: 1));
      // Not implemented strictly as it needs destination user lookup
      AppLogger.info('Transfer: $amount to $destinationUser');
    } catch (e) {
      rethrow;
    }
  }
}

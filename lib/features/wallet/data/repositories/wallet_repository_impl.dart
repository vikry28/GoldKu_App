import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/utils/transaction_id_generator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/payment_method.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../../domain/entities/bank_account.dart';
import '../models/bank_account_model.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/utils/transaction_limits.dart';

part 'wallet_repository_impl.g.dart';

@riverpod
WalletRepository walletRepository(Ref ref) {
  return WalletRepositoryImpl();
}

/// Implementation of WalletRepository with Firebase and mock payment gateway
class WalletRepositoryImpl implements WalletRepository {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  WalletRepositoryImpl({FirebaseFirestore? firestore, FirebaseAuth? auth})
    : _firestore = firestore ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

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
        adminFee: 2.9,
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
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not logged in');

    try {
      TransactionLimits.validateAmount(amount, currency, 'topup');
      AppLogger.info('Processing top-up: $amount via $paymentMethodId');

      // IDEMPOTENCY: Derived from user, amount, method, and a short time window (e.g., 5 seconds)
      // to prevent rapid double-clicks while still allowing separate top-ups.
      final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 5000;
      final idempotencyKey =
          'topup_${user.uid}_${amount}_${paymentMethodId}_$timestamp';

      // Check if transaction already exists
      final existingTx = await _firestore
          .collection('transactions')
          .where('userId', isEqualTo: user.uid)
          .where('idempotencyKey', isEqualTo: idempotencyKey)
          .limit(1)
          .get();

      if (existingTx.docs.isNotEmpty) {
        AppLogger.info(
          'Returning existing transaction for idempotent key: $idempotencyKey',
        );
        return existingTx.docs.first.id;
      }

      await Future.delayed(const Duration(seconds: 1));

      final balanceRef = _firestore.collection('wallets').doc(user.uid);
      final txRef = _firestore.collection('transactions').doc();

      await _firestore.runTransaction((transaction) async {
        // External payments should be pending
        final isInstant = paymentMethodId == 'wallet';

        if (isInstant) {
          transaction.set(balanceRef, {
            'balance': FieldValue.increment(amount),
            'lastUpdate': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
        }

        transaction.set(txRef, {
          'id': txRef.id,
          'formattedId': TransactionIdGenerator.generate(
            TransactionIdGenerator.getPrefixFromType('topup'),
          ),
          'userId': user.uid,
          'idempotencyKey': idempotencyKey,
          'title': 'Top Up',
          'type': 'topup',
          'amount': amount,
          'price': amount,
          'totalPrice': amount,
          'gram': 0,
          'method': paymentMethodId,
          'status': isInstant ? 'success' : 'pending',
          'currency': currency,
          'timestamp': FieldValue.serverTimestamp(),
          'description': 'Top Up via $paymentMethodId',
        });
      });

      AppLogger.info('Top-up successful');
      return txRef.id;
    } catch (e, stack) {
      AppLogger.error('Top-up failed', e, stack);
      rethrow;
    }
  }

  @override
  Future<void> payWithBalance(int amount) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not logged in');

    try {
      // IDEMPOTENCY
      final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 5000;
      final idempotencyKey = 'pay_${user.uid}_${amount}_$timestamp';

      final existingTx = await _firestore
          .collection('transactions')
          .where('userId', isEqualTo: user.uid)
          .where('idempotencyKey', isEqualTo: idempotencyKey)
          .limit(1)
          .get();

      if (existingTx.docs.isNotEmpty) {
        AppLogger.info('Payment already processed for key: $idempotencyKey');
        return;
      }

      final balanceRef = _firestore.collection('wallets').doc(user.uid);
      final txRef = _firestore.collection('transactions').doc();

      await _firestore.runTransaction((transaction) async {
        final walletSnap = await transaction.get(balanceRef);
        final currentBalance =
            (walletSnap.data()?['balance'] as num?)?.toInt() ?? 0;

        if (currentBalance < amount) {
          throw Exception('Insufficient balance');
        }

        transaction.update(balanceRef, {
          'balance': FieldValue.increment(-amount),
          'lastUpdate': FieldValue.serverTimestamp(),
        });

        transaction.set(txRef, {
          'id': txRef.id,
          'formattedId': TransactionIdGenerator.generate('PAY'),
          'userId': user.uid,
          'idempotencyKey': idempotencyKey,
          'title': 'Payment',
          'type': 'payment',
          'amount': amount,
          'price': amount,
          'totalPrice': amount,
          'status': 'success',
          'timestamp': FieldValue.serverTimestamp(),
          'description': 'Payment via balance',
        });
      });

      AppLogger.info('Payment with balance successful: $amount');
    } catch (e, stack) {
      AppLogger.error('Payment with balance failed', e, stack);
      rethrow;
    }
  }

  @override
  Future<int> getBalance() async {
    final user = _auth.currentUser;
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
      return 0;
    });
  }

  @override
  Future<List<BankAccount>> getBankAccounts() async {
    final user = _auth.currentUser;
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
    final user = _auth.currentUser;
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
    final user = _auth.currentUser;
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
        'isVerified': false,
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
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not logged in');

    try {
      TransactionLimits.validateAmount(amount, currency, 'withdrawal');
      AppLogger.info('Processing withdrawal: $amount');

      // IDEMPOTENCY
      final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 5000;
      final idempotencyKey =
          'withdraw_${user.uid}_${amount}_${accountNumber}_$timestamp';

      final existingTx = await _firestore
          .collection('transactions')
          .where('userId', isEqualTo: user.uid)
          .where('idempotencyKey', isEqualTo: idempotencyKey)
          .limit(1)
          .get();

      if (existingTx.docs.isNotEmpty) {
        AppLogger.info('Withdrawal already processed for key: $idempotencyKey');
        return existingTx.docs.first.id;
      }

      final balanceRef = _firestore.collection('wallets').doc(user.uid);
      final txRef = _firestore.collection('transactions').doc();

      await _firestore.runTransaction((transaction) async {
        // 1. Read and validate current balance
        final walletSnap = await transaction.get(balanceRef);

        if (!walletSnap.exists) {
          throw Exception('Wallet not found');
        }

        final currentBalance =
            (walletSnap.data()?['balance'] as num?)?.toInt() ?? 0;

        if (currentBalance < amount) {
          throw Exception(
            'Insufficient balance. Available: $currentBalance, Required: $amount',
          );
        }

        AppLogger.info(
          'Withdrawal validation passed. Balance: $currentBalance, Withdrawing: $amount',
        );

        transaction.update(balanceRef, {
          'balance': FieldValue.increment(-amount),
          'lastUpdate': FieldValue.serverTimestamp(),
        });

        transaction.set(txRef, {
          'id': txRef.id,
          'formattedId': TransactionIdGenerator.generate(
            TransactionIdGenerator.getPrefixFromType('withdrawal'),
          ),
          'userId': user.uid,
          'idempotencyKey': idempotencyKey,
          'title': 'Withdrawal',
          'type': 'withdrawal',
          'amount': amount,
          'price': amount,
          'totalPrice': amount,
          'gram': 0,
          'method': paymentMethodId,
          'accountNumber': accountNumber,
          'status': 'pending',
          'currency': currency,
          'timestamp': FieldValue.serverTimestamp(), // Match GoldRepository
          'description': 'Withdrawal to $paymentMethodId ($accountNumber)',
        });
      });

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
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not logged in');

    if (user.uid == destinationUser) {
      throw Exception('Cannot transfer to yourself');
    }

    try {
      TransactionLimits.validateAmount(amount, currency, 'transfer');
      AppLogger.info('Processing transfer: $amount to $destinationUser');

      // 1. VALIDATE: Ensure destination user exists before starting transaction
      // This is outside transaction for initial check, but inside for final validity
      final destUserDoc = await _firestore
          .collection('users')
          .doc(destinationUser)
          .get();
      if (!destUserDoc.exists) {
        throw Exception('Destination user not found');
      }

      // IDEMPOTENCY
      final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 5000;
      final idempotencyKey =
          'transfer_${user.uid}_${destinationUser}_${amount}_$timestamp';

      final existingTx = await _firestore
          .collection('transactions')
          .where('userId', isEqualTo: user.uid)
          .where('idempotencyKey', isEqualTo: idempotencyKey)
          .limit(1)
          .get();

      if (existingTx.docs.isNotEmpty) {
        AppLogger.info('Transfer already processed for key: $idempotencyKey');
        return existingTx.docs.first.id;
      }

      final senderWalletRef = _firestore.collection('wallets').doc(user.uid);
      final destWalletRef = _firestore
          .collection('wallets')
          .doc(destinationUser);
      final senderTxRef = _firestore.collection('transactions').doc();
      final destTxRef = _firestore.collection('transactions').doc();

      await _firestore.runTransaction<void>((transaction) async {
        // 2. Double check destination existence within transaction
        final destWalletSnap = await transaction.get(destWalletRef);
        // If wallet doesn't exist, we can create it (auto-provision),
        // but we MUST ensure the user document exists in 'users' collection
        // to prevent accidentally transferring to a non-existent UID.
        final destUserSnap = await transaction.get(
          _firestore.collection('users').doc(destinationUser),
        );
        if (!destUserSnap.exists) {
          throw Exception('Destination user does not exist in the system');
        }

        // 3. Read sender wallet
        final senderSnap = await transaction.get(senderWalletRef);

        if (!senderSnap.exists) {
          throw Exception('Sender wallet not found');
        }

        final senderBalance =
            (senderSnap.data()?['balance'] as num?)?.toInt() ?? 0;

        if (senderBalance < amount) {
          throw Exception(
            'Insufficient balance for transfer. Available: $senderBalance, Required: $amount',
          );
        }

        AppLogger.info(
          'Transfer validation passed. Sender balance: $senderBalance, Transferring: $amount',
        );

        transaction.update(senderWalletRef, {
          'balance': FieldValue.increment(-amount),
          'lastUpdate': FieldValue.serverTimestamp(),
        });

        if (destWalletSnap.exists) {
          transaction.update(destWalletRef, {
            'balance': FieldValue.increment(amount),
            'lastUpdate': FieldValue.serverTimestamp(),
          });
        } else {
          transaction.set(destWalletRef, {
            'userId': destinationUser,
            'balance': amount,
            'lastUpdate': FieldValue.serverTimestamp(),
          });
        }

        // 6. Create transaction record for sender (transfer out)
        transaction.set(senderTxRef, {
          'id': senderTxRef.id,
          'formattedId': TransactionIdGenerator.generate(
            TransactionIdGenerator.getPrefixFromType('transfer'),
          ),
          'userId': user.uid,
          'idempotencyKey': idempotencyKey,
          'destinationUserId': destinationUser,
          'title': 'Transfer Out',
          'type': 'transfer_out',
          'amount': amount,
          'price': amount,
          'totalPrice': amount,
          'gram': 0,
          'method': 'wallet',
          'status': 'success',
          'currency': currency,
          'timestamp': FieldValue.serverTimestamp(),
          'description': 'Transfer to user $destinationUser',
        });

        // 7. Create transaction record for destination (transfer in)
        transaction.set(destTxRef, {
          'id': destTxRef.id,
          'formattedId': TransactionIdGenerator.generate(
            TransactionIdGenerator.getPrefixFromType('transfer'),
          ),
          'userId': destinationUser,
          // We don't put the same idempotency key here to avoid duplicate detection if the recipient somehow triggers a check,
          // though usually idempotency is per initiating user.
          'sourceUserId': user.uid,
          'title': 'Transfer In',
          'type': 'transfer_in',
          'amount': amount,
          'price': amount,
          'totalPrice': amount,
          'gram': 0,
          'method': 'wallet',
          'status': 'success',
          'currency': currency,
          'timestamp': FieldValue.serverTimestamp(),
          'description': 'Transfer from user ${user.uid}',
        });
      });

      AppLogger.info('Transfer successful: $amount to $destinationUser');
      return senderTxRef.id;
    } catch (e, stack) {
      AppLogger.error('Transfer failed', e, stack);
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> verifyBalanceAgainstTransactions(
    String userId,
  ) async {
    final walletSnap = await _firestore.collection('wallets').doc(userId).get();
    final currentBalance =
        (walletSnap.data()?['balance'] as num?)?.toInt() ?? 0;

    final txSnap = await _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .where('status', isEqualTo: 'success')
        .get();

    int calculatedBalance = 0;
    for (var doc in txSnap.docs) {
      final data = doc.data();
      final type = data['type'] as String? ?? '';
      final totalPrice = (data['totalPrice'] as num?)?.toInt() ?? 0;

      switch (type) {
        case 'topup':
        case 'transfer_in':
        case 'sell_gold':
          calculatedBalance += totalPrice;
          break;
        case 'withdrawal':
        case 'transfer_out':
        case 'payment':
          calculatedBalance -= totalPrice;
          break;
        case 'buy_gold':
          // Only subtract if funds came from the wallet
          if (data['method'] == 'wallet') {
            calculatedBalance -= totalPrice;
          }
          break;
      }
    }

    return {
      'currentBalance': currentBalance,
      'calculatedBalance': calculatedBalance,
      'isMatch': currentBalance == calculatedBalance,
      'discrepancy': currentBalance - calculatedBalance,
      'transactionCount': txSnap.docs.length,
    };
  }

  @override
  Future<void> cancelTransaction(String transactionId) async {
    try {
      final txRef = _firestore.collection('transactions').doc(transactionId);

      await _firestore.runTransaction((transaction) async {
        final txSnap = await transaction.get(txRef);
        if (!txSnap.exists) throw Exception('Transaction not found');

        final data = txSnap.data()!;
        final status = data['status'] as String? ?? '';
        if (status != 'pending') {
          throw Exception('Only pending transactions can be cancelled');
        }

        final type = data['type'] as String? ?? '';
        final userId = data['userId'] as String? ?? '';
        final amount = (data['totalPrice'] as num?)?.toInt() ?? 0;

        // Update status to cancelled
        transaction.update(txRef, {
          'status': 'cancelled',
          'lastUpdate': FieldValue.serverTimestamp(),
        });

        // Restore balance if it was a withdrawal (since funds were locked)
        if (type == 'withdrawal' && userId.isNotEmpty && amount > 0) {
          final balanceRef = _firestore.collection('wallets').doc(userId);
          transaction.update(balanceRef, {
            'balance': FieldValue.increment(amount),
            'lastUpdate': FieldValue.serverTimestamp(),
          });
        }
      });

      AppLogger.info('Transaction cancelled: $transactionId');
    } catch (e, stack) {
      AppLogger.error('Failed to cancel transaction', e, stack);
      rethrow;
    }
  }
}

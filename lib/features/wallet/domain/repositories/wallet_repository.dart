import '../../data/models/payment_method.dart';
import '../entities/bank_account.dart';

abstract class WalletRepository {
  Future<List<PaymentMethod>> getPaymentMethods();
  Future<String> topUp(
    int amount,
    String paymentMethodId, {
    String currency = 'IDR',
  });
  Future<void> payWithBalance(int amount);
  Future<int> getBalance();
  Stream<int> watchBalance(String userId);
  Future<List<BankAccount>> getBankAccounts();
  Future<String> addBankAccount(BankAccount account);
  Future<void> verifyBankAccount(String accountId);
  Future<String> withdraw(
    int amount,
    String paymentMethodId,
    String accountNumber, {
    String currency = 'IDR',
  });
  Future<String> transfer(
    int amount,
    String destinationUser, {
    String currency = 'IDR',
  });

  /// Verifies the current balance against the transaction history
  /// Returns a report of any discrepancies
  Future<Map<String, dynamic>> verifyBalanceAgainstTransactions(String userId);

  /// Cancels a pending transaction
  Future<void> cancelTransaction(String transactionId);
}

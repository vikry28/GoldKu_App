import '../../../../core/models/payment_method.dart';
import '../entities/bank_account.dart';

abstract class WalletRepository {
  Future<List<PaymentMethod>> getPaymentMethods();
  Future<void> topUp(
    int amount,
    String paymentMethodId, {
    String currency = 'IDR',
  });
  Future<void> payWithBalance(int amount);
  Future<int> getBalance();
  Stream<int> watchBalance(String userId);
  Future<List<BankAccount>> getBankAccounts();
  Future<void> addBankAccount(BankAccount account);
  Future<void> verifyBankAccount(String accountId);
  Future<void> withdraw(
    int amount,
    String paymentMethodId,
    String accountNumber, {
    String currency = 'IDR',
  });
  Future<void> transfer(
    int amount,
    String destinationUser, {
    String currency = 'IDR',
  });
}

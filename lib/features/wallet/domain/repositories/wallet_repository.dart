import '../entities/payment_method.dart';

abstract class WalletRepository {
  Future<List<PaymentMethod>> getPaymentMethods();
  Future<void> topUp(double amount, String paymentMethodId);
  Future<void> payWithBalance(double amount);
  Future<double> getBalance();
  Stream<double> watchBalance(String userId);
  Future<List<dynamic>> getBankAccounts();
  Future<void> addBankAccount(dynamic account);
  Future<void> verifyBankAccount(String accountId);
  Future<void> withdraw(
    double amount,
    String paymentMethodId,
    String accountNumber,
  );
  Future<void> transfer(double amount, String destinationUser);
}

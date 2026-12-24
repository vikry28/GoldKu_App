import '../../data/models/payment_method.dart';
import '../entities/bank_account.dart';
import '../repositories/wallet_repository.dart';

class GetPaymentMethodsUseCase {
  final WalletRepository repository;
  GetPaymentMethodsUseCase(this.repository);

  Future<List<PaymentMethod>> execute() => repository.getPaymentMethods();
}

class TopUpWalletUseCase {
  final WalletRepository repository;
  TopUpWalletUseCase(this.repository);

  Future<String> execute(int amount, String paymentMethodId) {
    return repository.topUp(amount, paymentMethodId, currency: 'IDR');
  }
}

class WithdrawWalletUseCase {
  final WalletRepository repository;
  WithdrawWalletUseCase(this.repository);

  Future<String> execute(int amount, String bankName, String accountNumber) {
    return repository.withdraw(
      amount,
      bankName,
      accountNumber,
      currency: 'IDR',
    );
  }
}

class TransferWalletUseCase {
  final WalletRepository repository;
  TransferWalletUseCase(this.repository);

  Future<String> execute(int amount, String destinationUser) {
    return repository.transfer(amount, destinationUser, currency: 'IDR');
  }
}

class GetBankAccountsUseCase {
  final WalletRepository repository;
  GetBankAccountsUseCase(this.repository);

  Future<List<BankAccount>> execute() => repository.getBankAccounts();
}

class AddBankAccountUseCase {
  final WalletRepository repository;
  AddBankAccountUseCase(this.repository);

  Future<String> execute(BankAccount account) =>
      repository.addBankAccount(account);
}

class VerifyBankAccountUseCase {
  final WalletRepository repository;
  VerifyBankAccountUseCase(this.repository);

  Future<void> execute(String accountId) =>
      repository.verifyBankAccount(accountId);
}

class WatchWalletBalanceUseCase {
  final WalletRepository repository;
  WatchWalletBalanceUseCase(this.repository);

  Stream<int> execute(String userId) => repository.watchBalance(userId);
}

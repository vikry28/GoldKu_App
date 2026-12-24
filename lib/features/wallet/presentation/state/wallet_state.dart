import '../../data/models/payment_method.dart';
import '../../domain/entities/bank_account.dart';

class WalletState {
  final int balance;
  final bool isLoading;
  final String? error;
  final List<PaymentMethod> paymentMethods;
  final List<BankAccount> bankAccounts;
  final String? lastTransactionId;

  const WalletState({
    this.balance = 500000,
    this.isLoading = false,
    this.error,
    this.paymentMethods = const [],
    this.bankAccounts = const [],
    this.lastTransactionId,
  });

  WalletState copyWith({
    int? balance,
    bool? isLoading,
    String? error,
    List<PaymentMethod>? paymentMethods,
    List<BankAccount>? bankAccounts,
    String? lastTransactionId,
  }) {
    return WalletState(
      balance: balance ?? this.balance,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      paymentMethods: paymentMethods ?? this.paymentMethods,
      bankAccounts: bankAccounts ?? this.bankAccounts,
      lastTransactionId: lastTransactionId ?? this.lastTransactionId,
    );
  }
}

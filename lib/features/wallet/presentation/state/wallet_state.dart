import '../../domain/entities/payment_method.dart';
import '../../domain/entities/bank_account.dart';

class WalletState {
  final double balance;
  final bool isLoading;
  final String? error;
  final List<PaymentMethod> paymentMethods;
  final List<BankAccount> bankAccounts;

  const WalletState({
    this.balance = 500000.0,
    this.isLoading = false,
    this.error,
    this.paymentMethods = const [],
    this.bankAccounts = const [],
  });

  WalletState copyWith({
    double? balance,
    bool? isLoading,
    String? error,
    List<PaymentMethod>? paymentMethods,
    List<BankAccount>? bankAccounts,
  }) {
    return WalletState(
      balance: balance ?? this.balance,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      paymentMethods: paymentMethods ?? this.paymentMethods,
      bankAccounts: bankAccounts ?? this.bankAccounts,
    );
  }
}

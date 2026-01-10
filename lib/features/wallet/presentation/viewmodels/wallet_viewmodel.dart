import 'package:goldku_app/features/wallet/data/repositories/wallet_repository_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:goldku_app/features/wallet/domain/entities/bank_account.dart';
import '../state/wallet_state.dart';
import '../providers/wallet_providers.dart';

part 'wallet_viewmodel.g.dart';

@riverpod
class WalletViewModel extends _$WalletViewModel {
  @override
  WalletState build() {
    // Listen to real-time balance updates
    ref.listen(walletBalanceStreamProvider, (previous, next) {
      next.whenData((balance) {
        state = state.copyWith(balance: balance);
      });
    });

    // Load initial data
    Future.microtask(() async {
      await fetchPaymentMethods();
      await fetchBankAccounts();
    });

    final initialBalance = ref.read(walletBalanceStreamProvider).value ?? 0.0;
    return WalletState(balance: initialBalance);
  }

  Future<void> fetchPaymentMethods() async {
    // Avoid double fetching if already populated
    if (state.paymentMethods.isNotEmpty) return;

    state = state.copyWith(isLoading: true);
    try {
      final repo = ref.read(walletRepositoryProvider);
      final methods = await repo.getPaymentMethods();
      state = state.copyWith(isLoading: false, paymentMethods: methods);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> topUp(double amount, String paymentMethodId) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repo = ref.read(walletRepositoryProvider);
      await repo.topUp(amount, paymentMethodId);
      // Balance update is handled by stream listener
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchBankAccounts() async {
    try {
      final repo = ref.read(walletRepositoryProvider);
      final accounts = await repo.getBankAccounts();
      state = state.copyWith(bankAccounts: accounts.cast<BankAccount>());
    } catch (_) {
      // Slient fail for initial fetch or handle appropriately
    }
  }

  Future<void> addBankAccount(dynamic account) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repo = ref.read(walletRepositoryProvider);
      await repo.addBankAccount(account);
      await fetchBankAccounts();
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> verifyBankAccount(String accountId) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repo = ref.read(walletRepositoryProvider);
      await repo.verifyBankAccount(accountId);
      await fetchBankAccounts();
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> transfer(double amount, String destination) async {
    if (amount > state.balance) {
      state = state.copyWith(isLoading: false, error: 'Insufficient balance');
      return;
    }
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repo = ref.read(walletRepositoryProvider);
      await repo.transfer(amount, destination);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> withdraw(double amount, {String? bankAccountId}) async {
    if (amount > state.balance) {
      state = state.copyWith(isLoading: false, error: 'Insufficient balance');
      return;
    }

    final BankAccount acct;
    try {
      if (bankAccountId != null) {
        acct = state.bankAccounts.firstWhere((a) => a.id == bankAccountId);
      } else {
        acct = state.bankAccounts.firstWhere((a) => a.isVerified);
      }
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        error: 'Please select a valid verified bank account',
      );
      return;
    }

    state = state.copyWith(isLoading: true, error: null);
    try {
      final repo = ref.read(walletRepositoryProvider);
      await repo.withdraw(amount, acct.bankName, acct.accountNumber);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

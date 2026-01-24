import 'package:riverpod_annotation/riverpod_annotation.dart';
export '../../data/repositories/wallet_repository_impl.dart';
import '../../data/repositories/wallet_repository_impl.dart';
import '../../domain/usecases/wallet_usecases.dart';

part 'wallet_di.g.dart';

@riverpod
GetPaymentMethodsUseCase getPaymentMethodsUseCase(Ref ref) {
  final repository = ref.watch(walletRepositoryProvider);
  return GetPaymentMethodsUseCase(repository);
}

@riverpod
TopUpWalletUseCase topUpWalletUseCase(Ref ref) {
  final repository = ref.watch(walletRepositoryProvider);
  return TopUpWalletUseCase(repository);
}

@riverpod
WithdrawWalletUseCase withdrawWalletUseCase(Ref ref) {
  final repository = ref.watch(walletRepositoryProvider);
  return WithdrawWalletUseCase(repository);
}

@riverpod
TransferWalletUseCase transferWalletUseCase(Ref ref) {
  final repository = ref.watch(walletRepositoryProvider);
  return TransferWalletUseCase(repository);
}

@riverpod
GetBankAccountsUseCase getBankAccountsUseCase(Ref ref) {
  final repository = ref.watch(walletRepositoryProvider);
  return GetBankAccountsUseCase(repository);
}

@riverpod
AddBankAccountUseCase addBankAccountUseCase(Ref ref) {
  final repository = ref.watch(walletRepositoryProvider);
  return AddBankAccountUseCase(repository);
}

@riverpod
VerifyBankAccountUseCase verifyBankAccountUseCase(Ref ref) {
  final repository = ref.watch(walletRepositoryProvider);
  return VerifyBankAccountUseCase(repository);
}

@riverpod
WatchWalletBalanceUseCase watchWalletBalanceUseCase(Ref ref) {
  final repository = ref.watch(walletRepositoryProvider);
  return WatchWalletBalanceUseCase(repository);
}

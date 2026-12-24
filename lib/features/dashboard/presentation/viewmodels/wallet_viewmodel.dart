import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../state/wallet_state.dart';

part 'wallet_viewmodel.g.dart';

@riverpod
class WalletViewModel extends _$WalletViewModel {
  @override
  WalletState build() {
    return WalletState();
  }

  Future<void> topUp(double amount) async {
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(seconds: 1)); // Simulate API
    state = state.copyWith(balance: state.balance + amount, isLoading: false);
  }

  Future<void> withdraw(double amount) async {
    if (amount > state.balance) {
      state = state.copyWith(error: 'Insufficient balance', isLoading: false);
      return;
    }
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(seconds: 1)); // Simulate API
    state = state.copyWith(balance: state.balance - amount, isLoading: false);
  }

  Future<void> transfer(double amount, String destination) async {
    if (amount > state.balance) {
      state = state.copyWith(error: 'Insufficient balance', isLoading: false);
      return;
    }
    state = state.copyWith(isLoading: true, error: null);
    // Simulate finding user
    await Future.delayed(const Duration(seconds: 1));

    // Check if destination valid (Mock)
    if (destination.length < 3) {
      state = state.copyWith(error: 'Invalid destination', isLoading: false);
      return;
    }

    state = state.copyWith(balance: state.balance - amount, isLoading: false);
  }
}

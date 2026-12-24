class WalletState {
  final double balance;
  final bool isLoading;
  final String? error;

  WalletState({this.balance = 500.0, this.isLoading = false, this.error});

  WalletState copyWith({double? balance, bool? isLoading, String? error}) {
    return WalletState(
      balance: balance ?? this.balance,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

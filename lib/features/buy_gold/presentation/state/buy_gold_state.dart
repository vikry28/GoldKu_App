import '../../../wallet/data/models/payment_method.dart';
import '../../../wallet/domain/entities/bank_account.dart';

class BuyGoldState {
  final bool isInRupiah;
  final String amount;
  final bool isLoading;
  final String? errorMessage;
  final int selectedChartTab;
  final String selectedPaymentMethod;
  final String? selectedBankAccountId;
  final double currentPrice;
  final double buyPrice;
  final double sellPrice;
  final String currency;
  final List<PaymentMethod> paymentMethods;
  final List<BankAccount> bankAccounts;
  final double grams;
  final double subtotal;
  final double adminFee;
  final double total;
  final String? lastTransactionId;

  bool get isBuy => selectedChartTab == 0;
  bool get isSell => selectedChartTab == 1;

  BuyGoldState({
    this.isInRupiah = true,
    this.amount = '0',
    this.isLoading = false,
    this.errorMessage,
    this.selectedChartTab = 0,
    this.selectedPaymentMethod = '',
    this.selectedBankAccountId,
    this.currentPrice = 0,
    this.buyPrice = 0,
    this.sellPrice = 0,
    this.currency = 'IDR',
    this.paymentMethods = const [],
    this.bankAccounts = const [],
    this.grams = 0,
    this.subtotal = 0,
    this.adminFee = 0,
    this.total = 0,
    this.lastTransactionId,
  });

  BuyGoldState copyWith({
    bool? isInRupiah,
    String? amount,
    bool? isLoading,
    String? errorMessage,
    int? selectedChartTab,
    String? selectedPaymentMethod,
    String? selectedBankAccountId,
    double? currentPrice,
    double? buyPrice,
    double? sellPrice,
    String? currency,
    List<PaymentMethod>? paymentMethods,
    List<BankAccount>? bankAccounts,
    double? grams,
    double? subtotal,
    double? adminFee,
    double? total,
    String? lastTransactionId,
  }) {
    return BuyGoldState(
      isInRupiah: isInRupiah ?? this.isInRupiah,
      amount: amount ?? this.amount,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      selectedChartTab: selectedChartTab ?? this.selectedChartTab,
      selectedPaymentMethod:
          selectedPaymentMethod ?? this.selectedPaymentMethod,
      selectedBankAccountId:
          selectedBankAccountId ?? this.selectedBankAccountId,
      currentPrice: currentPrice ?? this.currentPrice,
      buyPrice: buyPrice ?? this.buyPrice,
      sellPrice: sellPrice ?? this.sellPrice,
      currency: currency ?? this.currency,
      paymentMethods: paymentMethods ?? this.paymentMethods,
      bankAccounts: bankAccounts ?? this.bankAccounts,
      grams: grams ?? this.grams,
      subtotal: subtotal ?? this.subtotal,
      adminFee: adminFee ?? this.adminFee,
      total: total ?? this.total,
      lastTransactionId: lastTransactionId ?? this.lastTransactionId,
    );
  }
}

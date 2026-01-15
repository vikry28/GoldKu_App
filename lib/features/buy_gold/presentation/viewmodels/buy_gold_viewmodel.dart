import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/providers/price_provider.dart';
import '../../../../core/providers/currency_provider.dart';
import '../state/buy_gold_state.dart';
import '../../domain/entities/gold_purchase.dart';
import '../../domain/entities/gold_sale.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import 'buy_gold_di.dart';
import '../../../wallet/data/repositories/wallet_repository_impl.dart';

part 'buy_gold_viewmodel.g.dart';

/// ViewModel for Buy/Sell Gold feature
/// Implements MVVM pattern with real-time price updates
@riverpod
class BuyGoldViewModel extends _$BuyGoldViewModel {
  @override
  BuyGoldState build() {
    // Watch real-time gold price
    final goldPriceAsync = ref.watch(liveGoldPriceProvider);
    final exchangeRate = ref.watch(currencyProvider);
    final account = ref.watch(accountViewModelProvider);

    // Initial load
    Future.microtask(() {
      loadPaymentMethods();
      loadBankAccounts();
    });

    // Calculate current prices
    double currentPrice = 0;
    double buyPrice = 0;
    double sellPrice = 0;

    if (goldPriceAsync.hasValue) {
      final xauUsd = goldPriceAsync.value!;
      final pricePerGramUsd = xauUsd / 31.1035;
      final priceInTargetCurrency = pricePerGramUsd * exchangeRate;

      currentPrice = priceInTargetCurrency;
      buyPrice = priceInTargetCurrency * 1.015; // 1.5% markup
      sellPrice = priceInTargetCurrency * 0.985; // 1.5% markdown
    }

    return BuyGoldState(
      currentPrice: currentPrice,
      buyPrice: buyPrice,
      sellPrice: sellPrice,
      currency: account.currency,
    );
  }

  Future<void> loadBankAccounts() async {
    try {
      final accounts = await ref
          .read(walletRepositoryProvider)
          .getBankAccounts();
      final verified = accounts.where((a) => a.isVerified).toList();
      state = state.copyWith(
        bankAccounts: verified,
        selectedBankAccountId: verified.isNotEmpty ? verified.first.id : null,
      );
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to load bank accounts');
    }
  }

  void setBankAccountId(String id) {
    state = state.copyWith(selectedBankAccountId: id, errorMessage: null);
  }

  Future<void> loadPaymentMethods() async {
    try {
      final methods = await ref
          .read(walletRepositoryProvider)
          .getPaymentMethods();
      state = state.copyWith(paymentMethods: methods);
    } catch (e) {
      // Handle error cleanly
      state = state.copyWith(errorMessage: 'Failed to load payment methods');
    }
  }

  void setAmount(String amount) {
    state = state.copyWith(amount: amount, errorMessage: null);
  }

  void toggleUnit() {
    state = state.copyWith(
      isInRupiah: !state.isInRupiah,
      amount: '',
      errorMessage: null,
    );
  }

  void setChartTab(int index) {
    state = state.copyWith(selectedChartTab: index);
  }

  void setPaymentMethod(String method) {
    state = state.copyWith(selectedPaymentMethod: method);
  }

  double parseAmount(
    String input,
    bool isInFiat,
    String currencyCode,
    String locale,
  ) {
    if (input.isEmpty) return 0;
    if (!isInFiat) {
      return double.tryParse(input.replaceAll(',', '.')) ?? 0;
    }
    return CurrencyFormatter.parse(input, currencyCode, locale).toDouble();
  }

  Future<void> submitTransaction({required String userId}) async {
    final account = ref.read(accountViewModelProvider);
    final locale = account.locale.languageCode;
    final currency = account.currency;

    final amountInput = parseAmount(
      state.amount,
      state.isInRupiah,
      currency,
      locale,
    );

    if (amountInput <= 0) {
      state = state.copyWith(errorMessage: 'Invalid amount');
      return;
    }

    // Determine which price to use
    final pricePerGram = state.selectedChartTab == 0
        ? state.buyPrice
        : state.sellPrice;

    double grams;
    double totalPrice;
    if (state.isInRupiah) {
      totalPrice = amountInput;
      grams = pricePerGram > 0 ? totalPrice / pricePerGram : 0;
    } else {
      grams = amountInput;
      totalPrice = grams * pricePerGram;
    }

    // Sell validation
    if (state.selectedChartTab != 0) {
      final dashboardAsync = ref.read(dashboardViewModelProvider);
      await dashboardAsync.when(
        data: (dashboardState) async {
          final currentGold = dashboardState.investment.totalGoldGram;
          if (grams > currentGold) {
            state = state.copyWith(
              errorMessage:
                  'Insufficient gold balance. You have ${currentGold.toStringAsFixed(4)} gr',
            );
            return;
          }
          await _executeTransaction(userId, grams, totalPrice, currency);
        },
        loading: () {
          state = state.copyWith(errorMessage: 'Loading portfolio data...');
        },
        error: (e, _) {
          state = state.copyWith(errorMessage: 'Error: $e');
        },
      );
    } else {
      // Buy transaction
      await _executeTransaction(userId, grams, totalPrice, currency);
    }
  }

  Future<void> _executeTransaction(
    String userId,
    double grams,
    double totalPrice,
    String currency,
  ) async {
    if (state.selectedPaymentMethod.isEmpty) {
      state = state.copyWith(errorMessage: 'Please select a payment method');
      return;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final useCase = ref.read(buyGoldUseCaseProvider);

      // Convert totalPrice to IDR integer for database storage
      int totalPriceIdr = currency == 'IDR'
          ? totalPrice.round()
          : CurrencyFormatter.convert(totalPrice, currency, 'IDR').round();

      if (state.selectedChartTab == 0) {
        // Buy
        final purchase = GoldPurchase(
          userId: userId,
          amountGrams: grams,
          totalPrice: totalPriceIdr,
          timestamp: DateTime.now(),
          paymentMethodId: state.selectedPaymentMethod,
          currency: 'IDR', // Always store as IDR
        );
        await useCase.executePurchase(purchase);
        state = state.copyWith(
          isLoading: false,
          errorMessage: null,
          amount: '', // Clear amount after success
        );
      } else {
        // Sell
        final sale = GoldSale(
          userId: userId,
          amountGrams: grams,
          totalPrice: totalPriceIdr,
          timestamp: DateTime.now(),
          paymentMethodId: state.selectedPaymentMethod,
          bankAccountId: state.selectedBankAccountId,
          currency: 'IDR',
        );
        await useCase.executeSale(sale);
        state = state.copyWith(
          isLoading: false,
          errorMessage: null,
          amount: '', // Clear amount after success
        );
      }

      // Refresh dashboard to show updated portfolio
      await ref.read(dashboardViewModelProvider.notifier).refresh();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Transaction failed: ${e.toString()}',
      );
    }
  }

  /// Get formatted price display
  String getFormattedPrice(double price) {
    final account = ref.read(accountViewModelProvider);
    return CurrencyFormatter.format(
      price,
      locale: account.locale.languageCode,
      currencyCode: account.currency,
    );
  }

  /// Calculate equivalent amount in other unit
  String getEquivalentAmount() {
    final account = ref.read(accountViewModelProvider);
    final amountInput = parseAmount(
      state.amount,
      state.isInRupiah,
      account.currency,
      account.locale.languageCode,
    );

    if (amountInput <= 0) return '-';

    final pricePerGram = state.selectedChartTab == 0
        ? state.buyPrice
        : state.sellPrice;

    if (state.isInRupiah) {
      // Show grams
      final grams = pricePerGram > 0 ? amountInput / pricePerGram : 0;
      return CurrencyFormatter.toGram(grams);
    } else {
      // Show fiat
      final totalPrice = amountInput * pricePerGram;
      return CurrencyFormatter.format(
        totalPrice,
        locale: account.locale.languageCode,
        currencyCode: account.currency,
      );
    }
  }
}

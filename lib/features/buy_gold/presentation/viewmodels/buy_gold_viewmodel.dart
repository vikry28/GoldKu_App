import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/utils/exceptions.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../state/buy_gold_state.dart';
import '../../domain/entities/gold_purchase.dart';
import '../../domain/entities/gold_sale.dart';
import '../../../account/domain/entities/notification_entity.dart';
import '../../../account/presentation/viewmodels/account_di.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import 'buy_gold_di.dart';
import '../../../wallet/presentation/viewmodels/wallet_di.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/utils/error_handler.dart';

part 'buy_gold_viewmodel.g.dart';

/// ViewModel for Buy/Sell Gold feature
/// Implements MVVM pattern with real-time price updates
@riverpod
class BuyGoldViewModel extends _$BuyGoldViewModel {
  @override
  BuyGoldState build() {
    final account = ref.watch(accountViewModelProvider);

    // Initial load
    Future.microtask(() {
      loadPaymentMethods();
      loadBankAccounts();
    });

    // Handle real-time price updates WITHOUT resetting the entire state
    ref.listen(dashboardViewModelProvider, (previous, next) {
      next.whenData((data) {
        state = state.copyWith(
          currentPrice: data.investment.currentGoldPrice,
          buyPrice: data.investment.buyPrice,
          sellPrice: data.investment.sellPrice,
        );
        _updateCalculations();
      });
    });

    // Get initial data if available
    final dashboardData = ref.read(dashboardViewModelProvider).asData?.value;

    return BuyGoldState(
      currentPrice: dashboardData?.investment.currentGoldPrice ?? 0,
      buyPrice: dashboardData?.investment.buyPrice ?? 0,
      sellPrice: dashboardData?.investment.sellPrice ?? 0,
      currency: account.currency,
    );
  }

  Future<void> loadBankAccounts() async {
    try {
      final accounts = await ref.read(getBankAccountsUseCaseProvider).execute();
      final verified = accounts.where((a) => a.isVerified).toList();
      state = state.copyWith(
        bankAccounts: verified,
        selectedBankAccountId: verified.isNotEmpty ? verified.first.id : null,
      );
    } catch (e) {
      // Localized error is better handled in UI via state, but we can set a fallback or use L10n if we have context.
      // Since ViewModel doesn't have build context easily, we'll keep it simple for now or load L10n via delegate.
      state = state.copyWith(errorMessage: 'Failed to load bank accounts');
    }
  }

  void setBankAccountId(String id) {
    state = state.copyWith(selectedBankAccountId: id, errorMessage: null);
  }

  Future<void> loadPaymentMethods() async {
    try {
      final methods = await ref
          .read(getPaymentMethodsUseCaseProvider)
          .execute();
      state = state.copyWith(paymentMethods: methods);
    } catch (e) {
      // Handle error cleanly
      state = state.copyWith(errorMessage: 'Failed to load payment methods');
    }
  }

  void setAmount(String amount) {
    state = state.copyWith(amount: amount, errorMessage: null);
    _updateCalculations();
  }

  void _updateCalculations() {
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
      state = state.copyWith(grams: 0, subtotal: 0, total: 0, adminFee: 0);
      return;
    }

    final pricePerGram = state.isBuy ? state.buyPrice : state.sellPrice;

    double grams;
    double subtotal;
    if (state.isInRupiah) {
      subtotal = amountInput;
      grams = pricePerGram > 0 ? subtotal / pricePerGram : 0;
    } else {
      grams = amountInput;
      subtotal = grams * pricePerGram;
    }

    // Admin Fee (Matching GoldConfirmationViewModel logic)
    const double adminFee = 0;
    final total = state.isBuy ? subtotal + adminFee : subtotal - adminFee;

    state = state.copyWith(
      grams: grams,
      subtotal: subtotal,
      adminFee: adminFee,
      total: total,
    );
  }

  void toggleUnit() {
    final previousGrams = state.grams;
    final previousSubtotal = state.subtotal;
    final wasInRupiah = state.isInRupiah;
    final account = ref.read(accountViewModelProvider);
    final currency = account.currency;

    String newAmount = '';
    if (wasInRupiah) {
      // Rupiah/Dollar -> Gram
      if (previousGrams > 0) {
        newAmount = previousGrams.toStringAsFixed(4);
        // Clean trailing zeros for better UX
        if (newAmount.contains('.')) {
          newAmount = newAmount
              .replaceAll(RegExp(r'0*$'), '')
              .replaceAll(RegExp(r'\.$'), '');
        }
      }
    } else {
      // Gram -> Rupiah/Dollar
      if (previousSubtotal > 0) {
        if (currency == 'IDR') {
          newAmount = previousSubtotal.round().toString();
        } else {
          newAmount = previousSubtotal.toStringAsFixed(2);
        }
      }
    }

    state = state.copyWith(
      isInRupiah: !state.isInRupiah,
      amount: newAmount,
      errorMessage: null,
    );
    _updateCalculations();
  }

  void setChartTab(int index) {
    if (index == 1) {
      // Switching to Sell: Use 'wallet' as default disbursement if not set
      if (state.selectedPaymentMethod.isEmpty ||
          (state.selectedPaymentMethod != 'wallet' &&
              state.selectedPaymentMethod != 'bank')) {
        state = state.copyWith(selectedPaymentMethod: 'wallet');
      }
    }
    state = state.copyWith(selectedChartTab: index);
    _updateCalculations();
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
    final currency = account.currency;

    if (state.total <= 0) {
      state = state.copyWith(errorMessage: 'Invalid amount');
      return;
    }

    final grams = state.grams;
    final totalPrice = state.total;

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
        final txId = await useCase.executePurchase(purchase);

        // Add Notification
        final localeCode = ref
            .read(accountViewModelProvider)
            .locale
            .languageCode;
        final appL10n = await AppLocalizations.delegate.load(
          Locale(localeCode),
        );

        await ref
            .read(addNotificationUseCaseProvider)
            .execute(
              userId,
              title: appL10n.notifBuyGoldTitle,
              body: appL10n.notifBuyGoldBody(
                grams.toStringAsFixed(4),
                CurrencyFormatter.format(
                  totalPrice,
                  locale: localeCode,
                  currencyCode: currency,
                ),
              ),
              type: NotificationType.transaction,
              data: {'transactionId': txId, 'type': 'buy'},
            );

        state = state.copyWith(
          isLoading: false,
          errorMessage: null,
          amount: '', // Clear amount after success
          lastTransactionId: txId,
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
        final txId = await useCase.executeSale(sale);

        // Add Notification
        final localeCode = ref
            .read(accountViewModelProvider)
            .locale
            .languageCode;
        final appL10n = await AppLocalizations.delegate.load(
          Locale(localeCode),
        );

        await ref
            .read(addNotificationUseCaseProvider)
            .execute(
              userId,
              title: appL10n.notifSellGoldTitle,
              body: appL10n.notifSellGoldBody(
                grams.toStringAsFixed(4),
                CurrencyFormatter.format(
                  totalPrice,
                  locale: localeCode,
                  currencyCode: currency,
                ),
              ),
              type: NotificationType.transaction,
              data: {'transactionId': txId, 'type': 'sell'},
            );

        state = state.copyWith(
          isLoading: false,
          errorMessage: null,
          amount: '', // Clear amount after success
          lastTransactionId: txId,
        );
      }

      // Refresh dashboard to show updated portfolio
      await ref.read(dashboardViewModelProvider.notifier).refresh();
      // ignore: unused_catch_clause
    } on TransactionLimitException catch (e) {
      final localeCode = ref.read(accountViewModelProvider).locale.languageCode;
      final appL10n = await AppLocalizations.delegate.load(Locale(localeCode));
      state = state.copyWith(
        isLoading: false,
        errorMessage: appL10n.errorDailyLimitReached,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: UIErrorHandler.map(e),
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

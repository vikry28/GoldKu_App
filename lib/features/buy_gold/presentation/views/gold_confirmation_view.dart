import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/components/transaction_success_sheet.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../viewmodels/buy_gold_viewmodel.dart';
import '../viewmodels/gold_confirmation_viewmodel.dart';
import '../widgets/confirmation/gold_live_price_header.dart';
import '../widgets/confirmation/gold_unit_toggle_display.dart';
import '../widgets/confirmation/gold_amount_card.dart';
import '../widgets/confirmation/gold_method_section.dart';
import '../widgets/confirmation/gold_summary_card.dart';
import '../widgets/confirmation/gold_confirm_button.dart';

class GoldConfirmationView extends ConsumerWidget {
  const GoldConfirmationView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final buyState = ref.watch(buyGoldViewModelProvider);
    final confirmData = ref.watch(goldConfirmationViewModelProvider);
    final currencyCode = ref.watch(accountViewModelProvider).currency;

    if (confirmData.unitPrice == 0 && buyState.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : const Color(0xFFFDFCF7),
      appBar: AppCustomBar(
        title: buyState.isBuy ? l10n.buyGold : l10n.sellGold,
        isDark: isDark,
        showBackButton: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                SizedBox(height: 24.h),

                // Live Update Price
                GoldLivePriceHeader(
                  price: confirmData.unitPrice,
                  currencyCode: currencyCode,
                  locale: locale,
                  isDark: isDark,
                ),

                SizedBox(height: 32.h),

                // Unit Toggle (Non-interactive display)
                GoldUnitToggleDisplay(
                  isInRupiah: buyState.isInRupiah,
                  isDark: isDark,
                ),

                SizedBox(height: 32.h),

                // Amount Card
                GoldAmountCard(
                  title: buyState.isBuy ? l10n.purchaseAmount : l10n.saleAmount,
                  grams: confirmData.grams,
                  fiatValue: confirmData.subtotal,
                  goldBalance: confirmData.goldBalance,
                  currencyCode: currencyCode,
                  locale: locale,
                  isDark: isDark,
                  isBuy: buyState.isBuy,
                  isInRupiah: buyState.isInRupiah,
                ),

                SizedBox(height: 32.h),

                // Payment/Disbursement Method
                GoldMethodSection(
                  isBuy: buyState.isBuy,
                  title: buyState.isBuy
                      ? l10n.metodePembayaran
                      : l10n.disbursementAccount,
                  name: buyState.isBuy
                      ? (confirmData.paymentMethodName ?? '-')
                      : (buyState.selectedPaymentMethod == 'wallet'
                            ? l10n.balanceInstant
                            : (confirmData.bankName ?? '-')),
                  detail: buyState.isBuy
                      ? (confirmData.paymentMethodDetail ?? '-')
                      : (buyState.selectedPaymentMethod == 'wallet'
                            ? l10n.eWallet
                            : (confirmData.bankAccountDetail ?? '-')),
                  icon: buyState.isBuy
                      ? Icons.wallet_rounded
                      : (buyState.selectedPaymentMethod == 'wallet'
                            ? Icons.account_balance_wallet_rounded
                            : Icons.account_balance_rounded),
                  isDark: isDark,
                ),

                SizedBox(height: 32.h),

                // Summary Card
                GoldSummaryCard(
                  unitPrice: confirmData.unitPrice,
                  subtotal: confirmData.subtotal,
                  adminFee: confirmData.adminFee,
                  total: confirmData.total,
                  isBuy: buyState.isBuy,
                  currencyCode: currencyCode,
                  locale: locale,
                  isDark: isDark,
                ),

                SizedBox(height: 120.h), // Space for bottom button
              ],
            ),
          ),

          // Bottom Confirmation Button
          Positioned(
            left: 24.w,
            right: 24.w,
            bottom: MediaQuery.of(context).padding.bottom + 20.h,
            child: GoldConfirmButton(
              isBuy: buyState.isBuy,
              isLoading: buyState.isLoading,
              onPressed: () => _executeTransaction(
                context,
                ref,
                buyState.isBuy,
                confirmData.grams,
                confirmData.total,
                l10n,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _executeTransaction(
    BuildContext context,
    WidgetRef ref,
    bool isBuy,
    double grams,
    double totalPrice,
    AppLocalizations l10n,
  ) async {
    final userId = ref.read(authViewModelProvider).asData?.value?.id ?? '';

    await ref
        .read(buyGoldViewModelProvider.notifier)
        .submitTransaction(userId: userId);

    final newState = ref.read(buyGoldViewModelProvider);
    if (newState.errorMessage == null) {
      if (context.mounted) {
        final activity = GoldActivity(
          id: newState.lastTransactionId ?? '',
          title: isBuy ? l10n.buyGold : l10n.sellGold,
          date: DateTime.now(),
          amountGram: grams,
          totalPrice: totalPrice,
          isBuy: isBuy,
          type: isBuy ? GoldActivityType.buy : GoldActivityType.sell,
          status: GoldActivityStatus.success,
          currency: newState.currency,
        );

        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) => TransactionSuccessSheet(
            transaction: activity,
            currencyCode: newState.currency,
            onViewDetail: () {
              context.pop(); // Close success sheet
              context.pop(); // Close confirmation view
              context.pop(); // Close BuyGoldView
              context.push('/transaction-history');
            },
            onBackToHome: () {
              context.pop(); // Close success sheet
              context.pop(); // Close confirmation view
              context.pop(); // Close BuyGoldView
            },
          ),
        );
      }
    } else {
      if (context.mounted) {
        AppToast.show(context, newState.errorMessage!, isError: true);
      }
    }
  }
}

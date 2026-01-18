import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_toast.dart';
import '../state/buy_gold_state.dart';
import '../viewmodels/buy_gold_viewmodel.dart';
import '../widgets/buy_gold_price_header.dart';
import '../widgets/buy_gold_type_selector.dart';
import '../../../../core/components/payment_method_selector.dart';
import '../../../wallet/data/models/payment_method.dart';
import '../widgets/buy_gold_summary_card.dart';
import '../widgets/sell_gold_disbursement_method.dart';
import '../widgets/buy_gold_input_card.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../../dashboard/presentation/viewmodels/dashboard_viewmodel.dart';

class BuyGoldView extends ConsumerStatefulWidget {
  const BuyGoldView({super.key});

  @override
  ConsumerState<BuyGoldView> createState() => _BuyGoldViewState();
}

class _BuyGoldViewState extends ConsumerState<BuyGoldView> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final buyState = ref.watch(buyGoldViewModelProvider);
    final user = ref.watch(authViewModelProvider).asData?.value;
    final currencyCode = ref.watch(accountViewModelProvider).currency;
    final dashboardData = ref.watch(dashboardViewModelProvider).asData?.value;

    // Listen for error messages and show toast
    ref.listen<BuyGoldState>(buyGoldViewModelProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
        AppToast.show(context, next.errorMessage!, isError: true);
      }
    });

    if (dashboardData == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final investment = dashboardData.investment;
    final currentPrice = buyState.isBuy
        ? investment.buyPrice
        : investment.sellPrice;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: buyState.isBuy ? l10n.buyGold : l10n.sellGold,
        isDark: isDark,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          children: [
            BuyGoldPriceHeader(
              isDark: isDark,
              data: investment,
              selectedChartTab: buyState.selectedChartTab,
              currencyCode: currencyCode,
            ),
            SizedBox(height: 32.h),
            BuyGoldTypeSelector(isDark: isDark, isBuy: buyState.isBuy),
            SizedBox(height: 32.h),
            BuyGoldInputCard(
              isDark: isDark,
              buyState: buyState,
              currentPrice: currentPrice,
            ),
            SizedBox(height: 32.h),
            if (buyState.isBuy) ...[
              PaymentMethodSelector(
                isDark: isDark,
                selectedMethod: buyState.paymentMethods.firstWhere(
                  (m) => m.id == buyState.selectedPaymentMethod,
                  orElse: () => buyState.paymentMethods.isNotEmpty
                      ? buyState.paymentMethods.first
                      : const PaymentMethod(
                          id: '',
                          name: 'Select Payment',
                          description: '',
                          type: PaymentType.bankTransfer,
                          iconPath: '',
                        ),
                ),
                label: l10n.selectPaymentMethod,
                onTap: () async {
                  final result = await context.push<String>(
                    '/wallet/payment-method',
                  );
                  if (result != null) {
                    ref
                        .read(buyGoldViewModelProvider.notifier)
                        .setPaymentMethod(result);
                  }
                },
              ),
              SizedBox(height: 32.h),
            ] else ...[
              SellGoldDisbursementMethod(
                isDark: isDark,
                selectedMethod: buyState.selectedPaymentMethod,
              ),
              SizedBox(height: 32.h),
            ],
            BuyGoldSummaryCard(
              isDark: isDark,
              isBuyMode: buyState.isBuy,
              amountVal: double.tryParse(buyState.amount) ?? 0,
              isInRupiah: buyState.isInRupiah,
              currentPrice: currentPrice,
              currencyCode: currencyCode,
            ),
            SizedBox(height: 48.h),
            FadeInUp(
              duration: const Duration(milliseconds: 1000),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    elevation: 5,
                    shadowColor: AppColors.primary.withValues(alpha: 0.3),
                  ),
                  onPressed:
                      (double.tryParse(buyState.amount) ?? 0) > 0 &&
                          !buyState.isLoading
                      ? () => _confirmTransaction(
                          context,
                          ref,
                          user?.id ?? '',
                          currentPrice,
                          locale,
                        )
                      : null,
                  child: buyState.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          buyState.isBuy ? l10n.buyGoldNow : l10n.sellGoldNow,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  void _confirmTransaction(
    BuildContext context,
    WidgetRef ref,
    String userId,
    double price,
    String locale,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final buyState = ref.read(buyGoldViewModelProvider);

    // Initial validation
    if (buyState.isBuy && buyState.selectedPaymentMethod.isEmpty) {
      AppToast.show(context, l10n.selectPaymentMethod, isError: true);
      return;
    }

    if (buyState.isSell &&
        buyState.selectedPaymentMethod == 'bank' &&
        buyState.selectedBankAccountId == null) {
      AppToast.show(context, l10n.selectVerifiedBankError, isError: true);
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        title: Text(buyState.isBuy ? l10n.confirmPurchase : l10n.confirmTitle),
        content: Text(
          buyState.isBuy
              ? l10n
                    .confirmBody // Using generic confirm body since specific message is missing
              : l10n.confirmBody,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            onPressed: () async {
              Navigator.pop(context);
              await ref
                  .read(buyGoldViewModelProvider.notifier)
                  .submitTransaction(userId: userId);

              // Only navigate back if no error occurred
              final newState = ref.read(buyGoldViewModelProvider);
              if (newState.errorMessage == null) {
                if (context.mounted) {
                  AppToast.show(context, l10n.transactionSuccess);
                  context.pop();
                }
              }
            },
            child: Text(l10n.yes, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

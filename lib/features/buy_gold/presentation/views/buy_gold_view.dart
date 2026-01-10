import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_toast.dart';
import '../viewmodels/buy_gold_viewmodel.dart';
import '../widgets/buy_gold_price_header.dart';
import '../widgets/buy_gold_type_selector.dart';
import '../widgets/buy_gold_summary_card.dart';
import '../widgets/sell_gold_disbursement_method.dart';
import '../widgets/buy_gold_input_card.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../../dashboard/presentation/viewmodels/dashboard_viewmodel.dart';

class BuyGoldView extends ConsumerWidget {
  const BuyGoldView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final buyState = ref.watch(buyGoldViewModelProvider);
    final user = ref.watch(authViewModelProvider).asData?.value;
    final currencyCode = ref.watch(accountViewModelProvider).currency;
    final dashboardData = ref.watch(dashboardViewModelProvider).asData?.value;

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
            if (!buyState.isBuy) ...[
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
                  onPressed: (double.tryParse(buyState.amount) ?? 0) > 0
                      ? () => _confirmTransaction(
                          context,
                          ref,
                          user?.id ?? '',
                          currentPrice,
                          locale,
                        )
                      : null,
                  child: Text(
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

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
            onPressed: () {
              Navigator.pop(context);
              ref
                  .read(buyGoldViewModelProvider.notifier)
                  .submitTransaction(userId: userId);
              AppToast.show(context, l10n.transactionSuccess);
              context.pop();
            },
            child: Text(l10n.yes),
          ),
        ],
      ),
    );
  }
}

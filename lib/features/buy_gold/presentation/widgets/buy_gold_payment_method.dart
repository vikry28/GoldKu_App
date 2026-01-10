import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/localization/l10n/app_localizations.dart';
import '../viewmodels/buy_gold_viewmodel.dart';
import 'package:goldku_app/features/wallet/presentation/viewmodels/wallet_viewmodel.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_view_model.dart';
import '../../../../../core/utils/currency_formatter.dart';

class BuyGoldPaymentMethod extends ConsumerWidget {
  final bool isDark;
  final String selectedMethod;

  const BuyGoldPaymentMethod({
    super.key,
    required this.isDark,
    required this.selectedMethod,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final walletState = ref.watch(walletViewModelProvider);

    String methodName = l10n.selectPaymentMethod;
    String methodDesc = l10n.tapToSelect;

    // Logic to find name
    final currencyCode = ref.read(accountViewModelProvider).currency;
    if (selectedMethod == 'wallet') {
      methodName = l10n.eWallet;
      try {
        methodDesc =
            'Saldo: ${CurrencyFormatter.format(walletState.balance, locale: Localizations.localeOf(context).languageCode, currencyCode: currencyCode)}';
      } catch (_) {
        methodDesc = 'Saldo: ...';
      }
    } else {
      try {
        final method = walletState.paymentMethods.firstWhere(
          (m) => m.id == selectedMethod,
        );
        methodName = method.name;
        methodDesc = method.type.name.toUpperCase();
      } catch (_) {
        if (selectedMethod.isNotEmpty) methodName = selectedMethod;
      }
    }

    return GestureDetector(
      onTap: () async {
        final result = await context.push<String>('/wallet/payment-method');
        if (result != null) {
          ref.read(buyGoldViewModelProvider.notifier).setPaymentMethod(result);
        }
      },
      child: Container(
        padding: EdgeInsets.all(18.w),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : Colors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: isDark
                ? Colors.white10
                : Colors.black.withValues(alpha: 0.05),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF9E3),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(Icons.payment, color: AppColors.primary, size: 22),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.payUsing,
                    style: AppTextStyles.bodyExtraSmall.copyWith(
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    methodName,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    methodDesc,
                    style: AppTextStyles.bodyExtraSmall.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/localization/l10n/app_localizations.dart';
import '../../../wallet/domain/entities/bank_account.dart';
import '../viewmodels/buy_gold_viewmodel.dart';

class SellGoldDisbursementMethod extends ConsumerWidget {
  final bool isDark;
  final String selectedMethod;

  const SellGoldDisbursementMethod({
    super.key,
    required this.isDark,
    required this.selectedMethod,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(buyGoldViewModelProvider);

    final selectedBank = state.bankAccounts.firstWhere(
      (a) => a.id == state.selectedBankAccountId,
      orElse: () => state.bankAccounts.isNotEmpty
          ? state.bankAccounts.first
          : BankAccount(
              id: '',
              bankName: '-',
              accountNumber: '-',
              ownerName: '-',
            ),
    );

    return GestureDetector(
      onTap: () =>
          _showDisbursementMethodBottomSheet(context, ref, l10n, state),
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
                color: const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                _getMethodIcon(selectedMethod),
                color: Colors.redAccent,
                size: 22,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.disbursementTo,
                    style: AppTextStyles.bodyExtraSmall.copyWith(
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    selectedMethod == 'bank'
                        ? '${selectedBank.bankName} • ${selectedBank.accountNumber}'
                        : l10n.balanceInstant,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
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

  IconData _getMethodIcon(String method) {
    switch (method) {
      case 'wallet':
        return Icons.account_balance_wallet_rounded;
      case 'bank':
        return Icons.account_balance_rounded;
      default:
        return Icons.account_balance_wallet_rounded;
    }
  }

  void _showDisbursementMethodBottomSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    dynamic state, // BuyGoldState
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;
        return Container(
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.surfaceDark : Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
          ),
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                l10n.chooseDisbursement,
                style: AppTextStyles.heading3.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20.h),

              // Wallet Option
              _methodOption(
                context,
                ref,
                'wallet',
                l10n.balanceInstant,
                'Instant',
                Icons.account_balance_wallet_rounded,
                isDarkMode,
              ),

              SizedBox(height: 12.h),

              // Bank Options
              if (state.bankAccounts.isEmpty)
                _noBankAccountOption(context, isDarkMode, l10n)
              else
                ...state.bankAccounts.map(
                  (bank) => _bankOption(
                    context,
                    ref,
                    bank,
                    isDarkMode,
                    state.selectedBankAccountId == bank.id &&
                        selectedMethod == 'bank',
                  ),
                ),

              SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }

  Widget _methodOption(
    BuildContext context,
    WidgetRef ref,
    String method,
    String title,
    String subtitle,
    IconData icon,
    bool isDarkMode,
  ) {
    final isSelected = selectedMethod == method;
    return GestureDetector(
      onTap: () {
        ref.read(buyGoldViewModelProvider.notifier).setPaymentMethod(method);
        context.pop();
      },
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.redAccent.withValues(alpha: 0.1)
              : (isDarkMode
                    ? Colors.white.withValues(alpha: 0.05)
                    : Colors.grey[100]),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? Colors.redAccent : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.redAccent : Colors.grey,
              size: 24,
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: Colors.redAccent, size: 24.sp),
          ],
        ),
      ),
    );
  }

  Widget _bankOption(
    BuildContext context,
    WidgetRef ref,
    BankAccount bank,
    bool isDarkMode,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () {
        ref.read(buyGoldViewModelProvider.notifier).setPaymentMethod('bank');
        ref.read(buyGoldViewModelProvider.notifier).setBankAccountId(bank.id);
        context.pop();
      },
      child: Container(
        margin: EdgeInsets.only(top: 12.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.redAccent.withValues(alpha: 0.1)
              : (isDarkMode
                    ? Colors.white.withValues(alpha: 0.05)
                    : Colors.grey[100]),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? Colors.redAccent : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.account_balance_rounded,
              color: isSelected ? Colors.redAccent : Colors.grey,
              size: 24,
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bank.bankName,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${bank.accountNumber} • ${bank.ownerName}',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: Colors.redAccent, size: 24.sp),
          ],
        ),
      ),
    );
  }

  Widget _noBankAccountOption(
    BuildContext context,
    bool isDarkMode,
    AppLocalizations l10n,
  ) {
    return Container(
      margin: EdgeInsets.only(top: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.grey[100],
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.transparent),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: Colors.grey, size: 24),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.bankAccount,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  l10n.noVerifiedAccountsTitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              context.pop();
              context.push('/bank-accounts');
            },
            child: Text(l10n.addAccountNowButton),
          ),
        ],
      ),
    );
  }
}

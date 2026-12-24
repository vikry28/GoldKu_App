import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_confirm_dialog.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/components/numeric_currency_field.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../../core/components/transaction_success_sheet.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';
import '../../domain/entities/bank_account.dart';
import '../viewmodels/wallet_viewmodel.dart';

class WithdrawView extends ConsumerStatefulWidget {
  const WithdrawView({super.key});

  @override
  ConsumerState<WithdrawView> createState() => _WithdrawViewState();
}

class _WithdrawViewState extends ConsumerState<WithdrawView> {
  final _formKey = GlobalKey<FormState>();
  double _amountValue = 0;
  String? _selectedBankId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(walletViewModelProvider.notifier).fetchBankAccounts().then((_) {
        final accounts = ref.read(walletViewModelProvider).bankAccounts;
        final verified = accounts.where((a) => a.isVerified).toList();
        if (verified.isNotEmpty) {
          setState(() {
            _selectedBankId = verified.first.id;
          });
        }
      });
    });
  }

  void _selectBank() async {
    final result = await context.push('/wallet/bank-accounts');
    if (result != null && result is String) {
      setState(() {
        _selectedBankId = result;
      });
    }
  }

  Future<void> _processWithdraw() async {
    final l10n = AppLocalizations.of(context)!;
    final currencyCode = ref.read(accountViewModelProvider).currency;

    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (_selectedBankId == null) {
      AppToast.show(context, l10n.selectVerifiedBankError, isError: true);
      return;
    }

    final amount = _amountValue.toDouble();
    if (amount > ref.read(walletViewModelProvider).balance) {
      AppToast.show(context, l10n.insufficientBalanceMsg, isError: true);
      return;
    }

    final formattedAmount = CurrencyFormatter.format(
      amount,
      currencyCode: currencyCode,
    );

    AppConfirmDialog.show(
      context,
      title: l10n.confirmTitle,
      message: l10n.confirmWithdrawMsg(formattedAmount),
      confirmText: l10n.yes,
      cancelText: l10n.cancel,
      onConfirm: () async {
        try {
          await ref
              .read(walletViewModelProvider.notifier)
              .withdraw(amount, bankAccountId: _selectedBankId);
          if (!mounted) return;

          final walletState = ref.read(walletViewModelProvider);
          final currencyCode = ref.read(accountViewModelProvider).currency;
          final activity = GoldActivity(
            id: walletState.lastTransactionId ?? '',
            title: l10n.withdrawal,
            date: DateTime.now(),
            amountGram: 0,
            totalPrice: amount,
            isBuy: false,
            type: GoldActivityType.withdrawal,
            status: GoldActivityStatus.success,
            currency: currencyCode,
          );

          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => TransactionSuccessSheet(
              transaction: activity,
              currencyCode: currencyCode,
              onViewDetail: () {
                context.pop(); // Close sheet
                context.pop(); // Close WithdrawView
                context.push('/transaction-history');
              },
              onBackToHome: () {
                context.pop(); // Close sheet
                context.pop(); // Close WithdrawView
              },
            ),
          );
        } catch (e) {
          AppToast.show(context, e.toString(), isError: true);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final walletState = ref.watch(walletViewModelProvider);
    final currencyCode = ref.watch(accountViewModelProvider).currency;
    final l10n = AppLocalizations.of(context)!;

    final verifiedAccounts = walletState.bankAccounts
        .where((a) => a.isVerified)
        .toList();
    final selectedAccount = _selectedBankId != null
        ? walletState.bankAccounts
              .where((a) => a.id == _selectedBankId)
              .firstOrNull
        : null;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.withdrawBalance,
        isDark: isDark,
        showBackButton: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Gradient Balance
              FadeInDown(
                duration: const Duration(milliseconds: 600),
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.all(20.w),
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    gradient: AppColors.goldGradient,
                    borderRadius: BorderRadius.circular(24.r),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          HugeIcon(
                            icon: HugeIcons.strokeRoundedWallet02,
                            color: Colors.white70,
                            size: 20.sp,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            l10n.cashBalance,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: Colors.white70,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        CurrencyFormatter.format(
                          walletState.balance,
                          currencyCode: currencyCode,
                          fromCurrency: 'IDR',
                        ),
                        style: AppTextStyles.heading1.copyWith(
                          color: Colors.white,
                          fontSize: 32.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FadeInUp(
                      duration: const Duration(milliseconds: 600),
                      delay: const Duration(milliseconds: 200),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.withdrawAmountLabel,
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white70 : Colors.black87,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          NumericCurrencyField(
                            initialValue: 0,
                            locale: Localizations.localeOf(
                              context,
                            ).languageCode,
                            currencyCode: currencyCode,
                            hintText: '0',
                            onChanged: (val) => _amountValue = val.toDouble(),
                            isDark: isDark,
                            validator: (value) {
                              if (_amountValue <= 0) {
                                return l10n.enterValidAmount;
                              }

                              if (currencyCode == 'IDR') {
                                if (_amountValue < 10000) {
                                  return l10n.minWithdrawalAmountMsg(
                                    'Rp 10.000',
                                  );
                                }
                              } else if (currencyCode == 'USD') {
                                if (_amountValue < 0.7) {
                                  return l10n.minWithdrawalAmountMsg('0.59');
                                }
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 32.h),

                    FadeInUp(
                      duration: const Duration(milliseconds: 600),
                      delay: const Duration(milliseconds: 400),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                l10n.bankDestinationLabel,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: isDark
                                      ? Colors.white70
                                      : Colors.black87,
                                ),
                              ),
                              if (verifiedAccounts.isNotEmpty)
                                TextButton(
                                  onPressed: _selectBank,
                                  child: Text(
                                    l10n.changeLabel,
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          if (verifiedAccounts.isEmpty)
                            _buildEmptyBankState(isDark)
                          else
                            _buildSelectedBankCard(selectedAccount, isDark),
                        ],
                      ),
                    ),

                    SizedBox(height: 48.h),

                    FadeInUp(
                      duration: const Duration(milliseconds: 600),
                      delay: const Duration(milliseconds: 600),
                      child: AppButton(
                        text: l10n.withdrawNowButton,
                        isLoading: walletState.isLoading,
                        onPressed: verifiedAccounts.isEmpty
                            ? null
                            : _processWithdraw,
                        icon: Icons.send_rounded,
                      ),
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyBankState(bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: AppColors.error.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.credit_card_off_rounded,
            color: AppColors.error,
            size: 48.sp,
          ),
          SizedBox(height: 16.h),
          Text(
            l10n.noVerifiedAccountsTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            l10n.mustAddAccountDesc,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(color: Colors.grey),
          ),
          SizedBox(height: 20.h),
          AppButton(
            text: l10n.addAccountNowButton,
            onPressed: () => context.push('/wallet/bank-accounts'),
            variant: AppButtonVariant.outline,
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedBankCard(BankAccount? account, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    if (account == null) return const SizedBox();

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: HugeIcon(
              icon: HugeIcons.strokeRoundedBank,
              color: AppColors.primary,
              size: 24.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  account.bankName,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '•••• •••• •••• ${account.accountNumber.substring(account.accountNumber.length - 4)}',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.grey,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.verified,
                  color: const Color(0xFF2E7D32),
                  size: 14.sp,
                ),
                SizedBox(width: 4.w),
                Text(
                  l10n.verifiedBadge,
                  style: TextStyle(
                    color: const Color(0xFF2E7D32),
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

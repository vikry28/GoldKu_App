import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_text_field.dart';
import '../../../../core/components/numeric_currency_field.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/components/app_confirm_dialog.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../viewmodels/wallet_viewmodel.dart';
import '../../domain/entities/bank_account.dart';

class WithdrawView extends ConsumerStatefulWidget {
  const WithdrawView({super.key});

  @override
  ConsumerState<WithdrawView> createState() => _WithdrawViewState();
}

class _WithdrawViewState extends ConsumerState<WithdrawView> {
  num _amountValue = 0;
  final TextEditingController _accountController = TextEditingController();
  String? _selectedBankId;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _accountController.dispose();
    super.dispose();
  }

  Future<void> _selectBank() async {
    final result = await context.push<String>('/wallet/bank-accounts');
    if (result != null) {
      setState(() {
        _selectedBankId = result;
      });
    }
  }

  Future<void> _processWithdraw() async {
    final l10n = AppLocalizations.of(context)!;

    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (_selectedBankId == null) {
      AppToast.show(context, l10n.paymentMethodNotSelected, isError: true);
      return;
    }
    final amount = _amountValue.toDouble();

    // Check balance logic (optional, but handled by VM usually)
    // Confirm
    AppConfirmDialog.show(
      context,
      title: l10n.confirmTitle,
      message: l10n.confirmBody,
      confirmText: l10n.yes,
      cancelText: l10n.cancel,
      onConfirm: () async {
        await ref
            .read(walletViewModelProvider.notifier)
            .withdraw(amount, bankAccountId: _selectedBankId);
        if (!mounted) return;
        AppToast.show(context, l10n.transactionSuccess, isSuccess: true);
        context.pop();
      },
    );
  }

  String _getBankName(String id, List<BankAccount> accounts) {
    try {
      final account = accounts.firstWhere((a) => a.id == id);
      return '${account.bankName} - ${account.accountNumber}';
    } catch (_) {
      return id;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final walletState = ref.watch(walletViewModelProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF101010) : Colors.grey[50],
      appBar: AppCustomBar(
        title: l10n.withdrawBalance,
        isDark: isDark,
        showBackButton: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Amount
              NumericCurrencyField(
                initialValue: 0,
                locale: Localizations.localeOf(context).languageCode,
                currencyCode: ref.watch(accountViewModelProvider).currency,
                hintText: '0',
                onChanged: (val) => _amountValue = val,
                isDark: isDark,
                validator: (value) {
                  if (_amountValue <= 0) {
                    return l10n.enterValidAmount;
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h),

              // Bank Selection
              Text(
                l10n.selectPaymentMethod,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ), // Should create label widget?
              SizedBox(height: 8.h),
              GestureDetector(
                onTap: _selectBank,
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: isDark ? Colors.white10 : Colors.grey[300]!,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.account_balance, color: AppColors.primary),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          _selectedBankId != null
                              ? _getBankName(
                                  _selectedBankId!,
                                  walletState.bankAccounts,
                                )
                              : l10n.selectPaymentMethod,
                          style: TextStyle(
                            color: _selectedBankId != null
                                ? (isDark ? Colors.white : Colors.black)
                                : Colors.grey,
                            fontWeight: _selectedBankId != null
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 14.sp,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // Account Number
              AppTextField(
                controller: _accountController,
                hintText: '1234xxxx',
                title: l10n.destinationAccount,
                keyboardType: TextInputType.number,
                isDark: isDark,
                isRequired: true,
                validator: (value) {
                  if (value != null && value.length < 5) {
                    return l10n.requiredField;
                  }
                  return null;
                },
              ),

              SizedBox(height: 32.h),
              AppButton(
                text: l10n.submit,
                isLoading: walletState.isLoading,
                onPressed: _processWithdraw,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

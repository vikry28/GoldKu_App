import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/numeric_currency_field.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/components/app_confirm_dialog.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../viewmodels/wallet_viewmodel.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';

class TopUpView extends ConsumerStatefulWidget {
  const TopUpView({super.key});

  @override
  ConsumerState<TopUpView> createState() => _TopUpViewState();
}

class _TopUpViewState extends ConsumerState<TopUpView> {
  num _amountValue = 0;
  final TextEditingController _amountController = TextEditingController();
  String? _selectedPaymentMethod;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _selectAmount(int amount) {
    final currencyCode = ref.watch(accountViewModelProvider).currency;
    final localeCode = Localizations.localeOf(context).languageCode;

    // If app currency is USD, convert IDR quick select to USD value
    if (currencyCode.toUpperCase() == 'USD') {
      final converted = CurrencyFormatter.convert(amount, 'IDR', 'USD');
      _amountValue = converted;
      _amountController.text = CurrencyFormatter.format(
        converted,
        locale: localeCode,
        currencyCode: currencyCode,
        fromCurrency: 'USD',
      );
    } else {
      _amountValue = amount;
      _amountController.text = CurrencyFormatter.format(
        amount,
        locale: localeCode,
        currencyCode: currencyCode,
        fromCurrency: 'IDR',
      );
    }
  }

  Future<void> _handlePaymentMethodSelection() async {
    final result = await context.push<String>('/wallet/payment-method');
    if (result != null) {
      setState(() {
        _selectedPaymentMethod = result;
      });
    }
  }

  Future<void> _processTopUp() async {
    final l10n = AppLocalizations.of(context)!;

    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (_selectedPaymentMethod == null) {
      AppToast.show(context, l10n.paymentMethodNotSelected, isError: true);
      return;
    }
    final amount = _amountValue.toDouble();
    if (amount < 10000) {
      AppToast.show(
        context,
        l10n.minAmountError(CurrencyFormatter.format(10000, locale: 'id')),
        isError: true,
      );
      return;
    }

    // Confirmation Dialog
    AppConfirmDialog.show(
      context,
      title: l10n.confirmTitle,
      message: l10n.confirmBody,
      confirmText: l10n.yes,
      cancelText: l10n.cancel,
      onConfirm: () async {
        // Process
        await ref
            .read(walletViewModelProvider.notifier)
            .topUp(amount, _selectedPaymentMethod!);

        if (!mounted) return;
        // Show Success Receipt Dialog
        _showSuccessDialog();
      },
    );
  }

  void _showSuccessDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedCheckmarkCircle02,
                  color: Colors.green,
                  size: 48.sp,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                l10n.transactionSuccess,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                l10n.transactionSuccessDesc,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium,
              ),
              SizedBox(height: 24.h),
              AppButton(
                text: 'OK',
                height: 44.h,
                onPressed: () {
                  context.pop();
                  if (context.canPop()) context.pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getMethodName(String id, List<dynamic> methods) {
    try {
      final method = methods.firstWhere((m) => m.id == id);
      return method.name;
    } catch (_) {
      return id; // Fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final walletState = ref.watch(walletViewModelProvider);
    final currencyCode = ref.watch(accountViewModelProvider).currency;
    final locale = Localizations.localeOf(context).languageCode;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF101010) : Colors.grey[50],
      appBar: AppCustomBar(
        title: l10n.topUpBalance,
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
              NumericCurrencyField(
                controller: _amountController,
                initialValue: 0,
                locale: locale,
                currencyCode: currencyCode,
                hintText: '0',
                isDark: isDark,
                onChanged: (val) => _amountValue = val,
                validator: (value) {
                  if (_amountValue <= 0) {
                    return l10n.enterValidAmount;
                  }
                  if (_amountValue < 10000) {
                    return l10n.minAmountError(
                      CurrencyFormatter.format(10000, locale: 'id'),
                    );
                  }
                  return null;
                },
              ),

              SizedBox(height: 24.h),
              Text(
                l10n.quickSelect,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12.h),
              Wrap(
                spacing: 12.w,
                runSpacing: 12.h,
                children: [50000, 100000, 200000, 500000, 1000000].map((
                  amount,
                ) {
                  return GestureDetector(
                    onTap: () => _selectAmount(amount),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Text(
                        CurrencyFormatter.format(
                          amount,
                          locale: locale,
                          currencyCode: currencyCode,
                          fromCurrency: 'IDR',
                        ),
                        style: AppTextStyles.bodySmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              SizedBox(height: 32.h),
              Text(
                l10n.selectPaymentMethod,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12.h),
              GestureDetector(
                onTap: _handlePaymentMethodSelection,
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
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
                        padding: EdgeInsets.all(10.w),
                        decoration: BoxDecoration(
                          color: Colors.blue.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: HugeIcon(
                          icon: HugeIcons.strokeRoundedCreditCard,
                          color: Colors.blue,
                          size: 20.sp,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Text(
                          _selectedPaymentMethod != null
                              ? _getMethodName(
                                  _selectedPaymentMethod!,
                                  walletState.paymentMethods,
                                )
                              : l10n.selectPaymentMethod,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: _selectedPaymentMethod != null
                                ? (isDark ? Colors.white : Colors.black)
                                : Colors.grey,
                            fontWeight: _selectedPaymentMethod != null
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16.sp,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 48.h),
              AppButton(
                text: l10n.topUpBalance,
                isLoading: walletState.isLoading,
                onPressed: _processTopUp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

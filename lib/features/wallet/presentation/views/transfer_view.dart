import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_text_field.dart';
import '../../../../core/components/numeric_currency_field.dart';
import '../../../../core/components/app_confirm_dialog.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../../core/components/transaction_success_sheet.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';
import '../viewmodels/wallet_viewmodel.dart';

class TransferView extends ConsumerStatefulWidget {
  final String? destinationId;
  const TransferView({super.key, this.destinationId});

  @override
  ConsumerState<TransferView> createState() => _TransferViewState();
}

class _TransferViewState extends ConsumerState<TransferView> {
  num _amountValue = 0;
  late final TextEditingController _destController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _destController = TextEditingController(text: widget.destinationId);
  }

  @override
  void dispose() {
    _destController.dispose();
    super.dispose();
  }

  Future<void> _processTransfer() async {
    final l10n = AppLocalizations.of(context)!;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final amount = _amountValue.toDouble();

    AppConfirmDialog.show(
      context,
      title: l10n.confirmTitle,
      message: l10n.confirmBody,
      confirmText: l10n.yes,
      cancelText: l10n.cancel,
      onConfirm: () async {
        await ref
            .read(walletViewModelProvider.notifier)
            .transfer(amount, _destController.text);
        if (!mounted) return;

        final walletState = ref.read(walletViewModelProvider);
        final currencyCode = ref.read(accountViewModelProvider).currency;
        final activity = GoldActivity(
          id: walletState.lastTransactionId ?? '',
          title: l10n.transfer,
          date: DateTime.now(),
          amountGram: 0,
          totalPrice: amount,
          isBuy: false,
          type: GoldActivityType.transfer,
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
              context.pop(); // Close TransferView
              context.push('/transaction-history');
            },
            onBackToHome: () {
              context.pop(); // Close sheet
              context.pop(); // Close TransferView
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final walletState = ref.watch(walletViewModelProvider);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF101010) : Colors.grey[50],
      appBar: AppCustomBar(
        title: l10n.transfer,
        isDark: isDark,
        showBackButton: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              AppTextField(
                controller: _destController,
                hintText: '08xxxx / User ID',
                title: l10n.destinationUser,
                isDark: isDark,
                isRequired: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.requiredField;
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h),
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
              SizedBox(height: 32.h),
              AppButton(
                text: l10n.submit,
                isLoading: walletState.isLoading,
                onPressed: _processTransfer,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

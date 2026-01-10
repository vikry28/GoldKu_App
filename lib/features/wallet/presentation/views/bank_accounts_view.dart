import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_text_field.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../viewmodels/wallet_viewmodel.dart';
import '../../domain/entities/bank_account.dart';

class BankAccountsView extends ConsumerStatefulWidget {
  const BankAccountsView({super.key});

  @override
  ConsumerState<BankAccountsView> createState() => _BankAccountsViewState();
}

class _BankAccountsViewState extends ConsumerState<BankAccountsView> {
  final _bankController = TextEditingController();
  final _accountController = TextEditingController();
  final _ownerController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _bankController.dispose();
    _accountController.dispose();
    _ownerController.dispose();
    super.dispose();
  }

  Future<void> _addAccount() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final account = BankAccount(
      id: id,
      bankName: _bankController.text,
      accountNumber: _accountController.text,
      ownerName: _ownerController.text,
    );
    await ref.read(walletViewModelProvider.notifier).addBankAccount(account);
    // request verification
    await ref.read(walletViewModelProvider.notifier).verifyBankAccount(id);
    await ref.read(walletViewModelProvider.notifier).fetchBankAccounts();
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final walletState = ref.watch(walletViewModelProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppCustomBar(
        title: l10n.bankAccount,
        isDark: isDark,
        showBackButton: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: walletState.bankAccounts.length,
                itemBuilder: (context, index) {
                  final a = walletState.bankAccounts[index];
                  return ListTile(
                    onTap: () {
                      Navigator.of(context).pop(a.id);
                    },
                    title: Text('${a.bankName} - ${a.accountNumber}'),
                    subtitle: Text(
                      a.isVerified
                          ? 'Verified: ${a.verifiedAt ?? ''}'
                          : (a.verificationDueAt != null
                                ? 'Verifying until ${a.verificationDueAt}'
                                : 'Not verified'),
                    ),
                    trailing: a.isVerified
                        ? null
                        : TextButton(
                            onPressed: () async {
                              await ref
                                  .read(walletViewModelProvider.notifier)
                                  .verifyBankAccount(a.id);
                              await ref
                                  .read(walletViewModelProvider.notifier)
                                  .fetchBankAccounts();
                            },
                            child: Text(l10n.verify),
                          ),
                  );
                },
              ),
            ),
            SizedBox(height: 12.h),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  AppTextField(
                    controller: _bankController,
                    title: l10n.bankAccount,
                    hintText: 'Bank',
                    keyboardType: TextInputType.text,
                    isDark: isDark,
                    isRequired: true,
                  ),
                  SizedBox(height: 8.h),
                  AppTextField(
                    controller: _accountController,
                    title: l10n.destinationAccount,
                    hintText: '1234567890',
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
                  SizedBox(height: 8.h),
                  AppTextField(
                    controller: _ownerController,
                    title: l10n.fullName,
                    hintText: 'Nama Pemilik',
                    keyboardType: TextInputType.text,
                    isDark: isDark,
                    isRequired: true,
                    validator: (value) {
                      if (value != null && value.length < 3) {
                        return l10n.nameTooShort;
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            AppButton(
              text: l10n.submit,
              onPressed: _addAccount,
              isLoading: walletState.isLoading,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_text_field.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_colors.dart';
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
    final l10n = AppLocalizations.of(context)!;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final account = BankAccount(
      id: id,
      bankName: _bankController.text,
      accountNumber: _accountController.text,
      ownerName: _ownerController.text,
    );

    try {
      await ref.read(walletViewModelProvider.notifier).addBankAccount(account);
      // request verification
      await ref.read(walletViewModelProvider.notifier).verifyBankAccount(id);
      await ref.read(walletViewModelProvider.notifier).fetchBankAccounts();

      _bankController.clear();
      _accountController.clear();
      _ownerController.clear();

      if (mounted) {
        AppToast.show(context, l10n.verificationRequestedMsg, isSuccess: true);
      }
    } catch (e) {
      if (mounted) {
        AppToast.show(context, e.toString(), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final walletState = ref.watch(walletViewModelProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.manageAccountsTitle,
        isDark: isDark,
        showBackButton: true,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.registeredAccountsTitle,
                    style: AppTextStyles.heading2.copyWith(
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  if (walletState.bankAccounts.isEmpty)
                    _buildEmptyState(isDark)
                  else
                    ...walletState.bankAccounts.map(
                      (a) => _buildBankCard(a, isDark),
                    ),

                  SizedBox(height: 32.h),
                  Divider(color: Colors.grey.withValues(alpha: 0.2)),
                  SizedBox(height: 24.h),

                  Text(
                    l10n.addNewAccountTitle,
                    style: AppTextStyles.heading2.copyWith(
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Mohon pastikan nama pemilik rekening sesuai dengan nama di profil Anda.',
                    style: AppTextStyles.bodySmall.copyWith(color: Colors.grey),
                  ),
                  SizedBox(height: 20.h),

                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AppTextField(
                          controller: _bankController,
                          title: l10n.bankNameLabel,
                          hintText: 'Contoh: BCA, Mandiri, BNI',
                          isDark: isDark,
                          isRequired: true,
                        ),
                        SizedBox(height: 16.h),
                        AppTextField(
                          controller: _accountController,
                          title: l10n.accountNumberLabel,
                          hintText: '0000000000',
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
                        SizedBox(height: 16.h),
                        AppTextField(
                          controller: _ownerController,
                          title: l10n.ownerNameLabel,
                          hintText: 'Sesuai buku tabungan',
                          isDark: isDark,
                          isRequired: true,
                        ),
                        SizedBox(height: 32.h),
                        AppButton(
                          text: l10n.saveAccountButton,
                          onPressed: _addAccount,
                          isLoading: walletState.isLoading,
                          icon: Icons.save_rounded,
                        ),
                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(40.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          HugeIcon(
            icon: HugeIcons.strokeRoundedBank,
            color: Colors.grey.withValues(alpha: 0.3),
            size: 64.sp,
          ),
          SizedBox(height: 16.h),
          Text(
            'Belum ada rekening',
            style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildBankCard(BankAccount account, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => Navigator.of(context).pop(account.id),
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
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    account.accountNumber,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            if (account.isVerified)
              _buildStatusBadge(
                l10n.verifiedBadge,
                const Color(0xFF2E7D32),
                const Color(0xFFE8F5E9),
              )
            else if (account.verificationDueAt != null)
              _buildStatusBadge(
                l10n.processingBadge,
                AppColors.primary,
                const Color(0xFFFFF8E1),
              )
            else
              _buildStatusBadge(
                l10n.pendingBadge,
                Colors.grey,
                Colors.grey[200]!,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String label, Color textColor, Color bgColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 10.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

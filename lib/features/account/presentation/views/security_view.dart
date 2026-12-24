import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_confirm_dialog.dart';
import '../../../../core/components/app_toast.dart';
import '../viewmodels/account_view_model.dart';
import '../viewmodels/security_view_model.dart';
import '../widgets/account_settings_group.dart';
import '../widgets/account_section_header.dart';
import '../widgets/change_password_dialog.dart';

class SecurityView extends ConsumerWidget {
  const SecurityView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.security,
        isDark: isDark,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AccountSectionHeader(title: l10n.securityManagement),
            SizedBox(height: 16.h),
            AccountSettingsGroup(
              isDark: isDark,
              items: [
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedSquareLockPassword,
                  title: l10n.changePassword,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => const ChangePasswordDialog(),
                    );
                  },
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedShield01,
                  title: l10n.biometric,
                  trailing: Switch.adaptive(
                    value: ref
                        .watch(accountViewModelProvider)
                        .isBiometricEnabled,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {
                      AppConfirmDialog.show(
                        context,
                        title: l10n.confirmBiometric,
                        message: l10n.confirmBiometricDesc,
                        confirmText: l10n.confirm,
                        cancelText: l10n.cancel,
                        onConfirm: () async {
                          await ref
                              .read(securityViewModelProvider.notifier)
                              .toggleBiometric();

                          if (context.mounted) {
                            final state = ref.read(securityViewModelProvider);
                            if (state.hasError &&
                                state.error == 'BIOMETRIC_NOT_SUPPORTED') {
                              AppToast.show(
                                context,
                                l10n.biometricNotSupported,
                                isSuccess: false,
                              );
                              return;
                            }

                            final isEnabled = ref
                                .read(accountViewModelProvider)
                                .isBiometricEnabled;
                            AppToast.show(
                              context,
                              isEnabled
                                  ? l10n.biometricEnabled
                                  : l10n.biometricDisabled,
                              isSuccess: true,
                            );
                          }
                        },
                      );
                    },
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedShield02,
                  title: l10n.twoFactorAuth,
                  trailing: Switch.adaptive(
                    value: ref
                        .watch(accountViewModelProvider)
                        .isTwoFactorEnabled,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) async {
                      await ref
                          .read(securityViewModelProvider.notifier)
                          .toggleTwoFactor();
                      if (context.mounted) {
                        final isEnabled = ref
                            .read(accountViewModelProvider)
                            .isTwoFactorEnabled;
                        AppToast.show(
                          context,
                          isEnabled
                              ? l10n.twoFactorAuthEnabled
                              : l10n.twoFactorAuthDisabled,
                          isSuccess: true,
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),
            AccountSectionHeader(title: l10n.devices),
            SizedBox(height: 16.h),
            AccountSettingsGroup(
              isDark: isDark,
              items: [
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedSmartWatch01,
                  title: l10n.currentDevice,
                  subtitle: Row(
                    children: [
                      Flexible(
                        child: Text(
                          ref.watch(accountViewModelProvider).deviceName ??
                              'Unknown Device',
                          style: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black87,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          l10n.active,
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  trailing: const SizedBox.shrink(),
                ),
              ],
            ),
            SizedBox(height: 48.h),
            Center(
              child: TextButton(
                onPressed: () {
                  AppConfirmDialog.show(
                    context,
                    title: l10n.deleteAccount,
                    message: l10n.deleteAccountConfirm,
                    confirmText: l10n.deleteAccounts,
                    cancelText: l10n.cancel,
                    isDangerous: true,
                    onConfirm: () async {
                      await ref
                          .read(securityViewModelProvider.notifier)
                          .deleteAccount();
                      if (context.mounted) {
                        AppToast.show(
                          context,
                          l10n.accountDeleted,
                          isSuccess: true,
                        );
                        // Navigation to login is handled by auth state listener in app.dart or main.dart
                      }
                    },
                  );
                },
                child: Text(
                  l10n.deleteAccount,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}

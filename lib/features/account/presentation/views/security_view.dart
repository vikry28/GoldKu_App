import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../viewmodels/account_view_model.dart';
import '../widgets/account_settings_group.dart';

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
            Text(
              l10n.securityManagement,
              style: AppTextStyles.bodyLarge.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 16.h),
            AccountSettingsGroup(
              isDark: isDark,
              items: [
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedSquareLockPassword,
                  title: l10n.changePassword,
                  onTap: () {},
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedShield01,
                  title: l10n.biometric,
                  trailing: Switch.adaptive(
                    value: ref
                        .watch(accountViewModelProvider)
                        .isBiometricEnabled,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) => ref
                        .read(accountViewModelProvider.notifier)
                        .toggleBiometric(),
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedShield02,
                  title: l10n.twoFactorAuth,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.off,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: Colors.grey,
                        size: 18.sp,
                      ),
                    ],
                  ),
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 32.h),
            Text(
              l10n.devices,
              style: AppTextStyles.bodyLarge.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 16.h),
            AccountSettingsGroup(
              isDark: isDark,
              items: [
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedSmartWatch01,
                  title: l10n.currentDevice,
                  trailing: Text(
                    l10n.active,
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

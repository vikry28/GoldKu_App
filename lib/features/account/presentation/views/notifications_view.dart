import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../widgets/account_settings_group.dart';

class NotificationsView extends ConsumerWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.notifications,
        isDark: isDark,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.notificationPreferences,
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
                  icon: HugeIcons.strokeRoundedNotification03,
                  title: l10n.pushNotifications,
                  trailing: Switch.adaptive(
                    value: true,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {},
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedMail01,
                  title: l10n.emailNotifications,
                  trailing: Switch.adaptive(
                    value: false,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {},
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedMessageNotification01,
                  title: l10n.smsNotifications,
                  trailing: Switch.adaptive(
                    value: true,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),
            Text(
              l10n.activityAlerts,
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
                  icon: HugeIcons.strokeRoundedBitcoinTransaction,
                  title: l10n.transactionStatus,
                  trailing: Switch.adaptive(
                    value: true,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {},
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedAnalytics01,
                  title: l10n.priceAlerts,
                  trailing: Switch.adaptive(
                    value: true,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {},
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

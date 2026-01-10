import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../widgets/account_settings_group.dart';

class HelpCenterView extends ConsumerWidget {
  const HelpCenterView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.helpCenter,
        isDark: isDark,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [
                          AppColors.primary.withValues(alpha: 0.15),
                          Colors.transparent,
                        ]
                      : [
                          AppColors.primary.withValues(alpha: 0.05),
                          Colors.transparent,
                        ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.2),
                ),
              ),
              child: Column(
                children: [
                  HugeIcon(
                    icon: HugeIcons.strokeRoundedMessage01,
                    color: AppColors.primary,
                    size: 48.sp,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    l10n.howCanWeHelp,
                    style: AppTextStyles.heading3.copyWith(
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    l10n.helpCenterDesc,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),
            Text(
              l10n.popularTopics,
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
                  icon: HugeIcons.strokeRoundedHelpCircle,
                  title: l10n.howToBuyGold,
                  onTap: () {},
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedKey01,
                  title: l10n.forgotPassword,
                  onTap: () {},
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedCreditCardPos,
                  title: l10n.paymentMethods,
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 32.h),
            Text(
              l10n.contactUs,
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
                  icon: HugeIcons.strokeRoundedCustomerService,
                  title: l10n.liveChat,
                  trailing: Icon(
                    Icons.chevron_right,
                    color: isDark ? Colors.white24 : Colors.black26,
                  ),
                  onTap: () {},
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedMail01,
                  title: l10n.emailSupport,
                  trailing: Icon(
                    Icons.chevron_right,
                    color: isDark ? Colors.white24 : Colors.black26,
                  ),
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

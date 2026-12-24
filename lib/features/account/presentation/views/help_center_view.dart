import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_text_field.dart';
import '../../../../core/components/app_toast.dart';
import '../widgets/account_settings_group.dart';
import '../widgets/account_section_header.dart';

class HelpCenterView extends ConsumerStatefulWidget {
  const HelpCenterView({super.key});

  @override
  ConsumerState<HelpCenterView> createState() => _HelpCenterViewState();
}

class _HelpCenterViewState extends ConsumerState<HelpCenterView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              width: double.infinity,
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [
                          AppColors.primary.withValues(alpha: 0.15),
                          AppColors.primary.withValues(alpha: 0.02),
                        ]
                      : [
                          AppColors.primary.withValues(alpha: 0.1),
                          Colors.white,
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
                  SizedBox(height: 24.h),
                  AppTextField(
                    controller: _searchController,
                    hintText: l10n.helpSearchHint,
                    isDark: isDark,
                    icon: HugeIcon(
                      icon: HugeIcons.strokeRoundedSearch01,
                      color: Colors.grey,
                      size: 20.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),
            AccountSectionHeader(title: l10n.popularTopics),
            SizedBox(height: 16.h),
            AccountSettingsGroup(
              isDark: isDark,
              items: [
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedCoins01,
                  title: l10n.howToBuyGold,
                  onTap: () => _showHelpDetail(
                    context,
                    l10n.howToBuyGold,
                    l10n.helpBuyGoldDesc,
                    isDark,
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedSquareLockPassword,
                  title: l10n.forgotPassword,
                  onTap: () => _showHelpDetail(
                    context,
                    l10n.forgotPassword,
                    l10n.helpForgotPassDesc,
                    isDark,
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedCreditCardPos,
                  title: l10n.paymentMethods,
                  onTap: () => _showHelpDetail(
                    context,
                    l10n.paymentMethods,
                    l10n.helpPaymentDesc,
                    isDark,
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),
            AccountSectionHeader(title: l10n.contactUs),
            SizedBox(height: 16.h),
            AccountSettingsGroup(
              isDark: isDark,
              items: [
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedCustomerService,
                  title: l10n.liveChat,
                  onTap: () {
                    AppToast.show(
                      context,
                      'Starting live chat...',
                      isSuccess: true,
                    );
                  },
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedMail01,
                  title: l10n.emailSupport,
                  onTap: () {
                    AppToast.show(
                      context,
                      'Opening email support...',
                      isSuccess: true,
                    );
                  },
                ),
              ],
            ),
            SizedBox(height: 48.h),
          ],
        ),
      ),
    );
  }

  void _showHelpDetail(
    BuildContext context,
    String title,
    String content,
    bool isDark,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              title,
              style: AppTextStyles.heading3.copyWith(
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              content,
              style: AppTextStyles.bodyLarge.copyWith(
                color: isDark ? Colors.white70 : Colors.black87,
                height: 1.6,
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}

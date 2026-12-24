import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_toast.dart';
import 'package:goldku_app/features/dashboard/presentation/widgets/dashboard_wallet_card.dart';
import '../viewmodels/account_view_model.dart';
import '../widgets/account_settings_group.dart';
import 'package:goldku_app/features/account/presentation/widgets/account_card_theme_picker.dart';
import 'package:goldku_app/features/account/presentation/state/account_state.dart';

class CardSettingsView extends ConsumerWidget {
  const CardSettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accountState = ref.watch(accountViewModelProvider);
    final user = accountState.user;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.cardSettings,
        isDark: isDark,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: const DashboardWalletCard(),
            ),
            SizedBox(height: 32.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.cardInfo,
                    style: AppTextStyles.heading3.copyWith(
                      color: isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  AccountSettingsGroup(
                    isDark: isDark,
                    items: [
                      AccountSettingsItem(
                        icon: HugeIcons.strokeRoundedId,
                        title: l10n.cifNumber,
                        trailing: Text(
                          user?.cif ?? 'CIF-2026-XXXX',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ),
                      AccountSettingsItem(
                        icon: HugeIcons.strokeRoundedGold,
                        title: l10n.goldAccountNumberLabel,
                        trailing: Text(
                          user?.goldAccountNumber ?? '88-XXXXXXXX',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ),
                      AccountSettingsItem(
                        icon: HugeIcons.strokeRoundedCreditCard,
                        title: l10n.cardNumber,
                        trailing: Text(
                          user?.goldkuPayCardNumber ?? '••••  ••••  ••••  ••••',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ),
                      AccountSettingsItem(
                        icon: HugeIcons.strokeRoundedCalendar01,
                        title: l10n.cardValidity,
                        trailing: Text(
                          '12/28',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ),
                      AccountSettingsItem(
                        icon: HugeIcons.strokeRoundedShield01,
                        title: l10n.cardStatus,
                        trailing: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text(
                            l10n.active,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    l10n.cardManagement,
                    style: AppTextStyles.heading3.copyWith(
                      color: isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  AccountSettingsGroup(
                    isDark: isDark,
                    items: [
                      AccountSettingsItem(
                        icon: HugeIcons.strokeRoundedClock01,
                        title: l10n.extendValidity,
                        subtitle: Text(
                          l10n.extendValiditySubtitle,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: isDark ? Colors.white54 : Colors.black54,
                          ),
                        ),
                        onTap: () => _showExtendValidityDialog(context, l10n),
                      ),
                      AccountSettingsItem(
                        icon: HugeIcons.strokeRoundedPaintBoard,
                        title: l10n.changeCardDesign,
                        onTap: () => _showCardThemePicker(
                          context,
                          ref,
                          accountState,
                          l10n,
                        ),
                      ),
                      AccountSettingsItem(
                        icon: HugeIcons.strokeRoundedLockPassword,
                        title: l10n.temporaryBlock,
                        trailing: Switch.adaptive(
                          value: false,
                          onChanged: (value) {
                            AppToast.show(context, l10n.featureComingSoon);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  void _showExtendValidityDialog(BuildContext context, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.extendConfirmTitle),
        content: Text(l10n.extendConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(context);
              AppToast.show(
                context,
                l10n.extendSuccessMessage('12/33'),
                isSuccess: true,
              );
            },
            child: Text(l10n.extendValidity),
          ),
        ],
      ),
    );
  }

  void _showCardThemePicker(
    BuildContext context,
    WidgetRef ref,
    AccountState settings,
    AppLocalizations l10n,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => AccountCardThemePicker(
        currentThemeIndex: settings.cardThemeIndex,
        onThemeSelected: (index) async {
          await ref.read(accountViewModelProvider.notifier).setCardTheme(index);
          if (context.mounted) {
            AppToast.show(context, l10n.cardThemeChanged, isSuccess: true);
            Navigator.pop(context);
          }
        },
      ),
    );
  }
}

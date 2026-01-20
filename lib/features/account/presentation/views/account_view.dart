import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../viewmodels/account_view_model.dart';
import '../state/account_state.dart';
import '../widgets/account_profile_card.dart';
import '../widgets/account_settings_group.dart';
import '../widgets/account_logout_button.dart';
import '../widgets/account_language_picker.dart';
import '../widgets/account_card_theme_picker.dart';
import '../widgets/account_section_header.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_confirm_dialog.dart';
import '../../../../core/components/app_toast.dart';

class AccountView extends ConsumerWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accountState = ref.watch(accountViewModelProvider);
    final user = accountState.user;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(title: l10n.navAccount, isDark: isDark),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 24.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AccountProfileCard(
                        isDark: isDark,
                        user: user,
                        welcomeText: l10n.welcomeUser,
                      ),
                      SizedBox(height: 32.h),

                      AccountSectionHeader(title: l10n.personalInfo),
                      SizedBox(height: 12.h),
                      AccountSettingsGroup(
                        isDark: isDark,
                        items: [
                          AccountSettingsItem(
                            icon: HugeIcons.strokeRoundedUser,
                            title: l10n.editProfile,
                            onTap: () => context.push('/edit-profile'),
                          ),
                          AccountSettingsItem(
                            icon: HugeIcons.strokeRoundedShield01,
                            title: l10n.security,
                            onTap: () => context.push('/security'),
                          ),
                        ],
                      ),

                      SizedBox(height: 24.h),
                      AccountSectionHeader(title: l10n.accountSettings),
                      SizedBox(height: 12.h),
                      AccountSettingsGroup(
                        isDark: isDark,
                        items: [
                          AccountSettingsItem(
                            icon: HugeIcons.strokeRoundedMoon02,
                            title: l10n.darkMode,
                            trailing: Switch.adaptive(
                              value: accountState.themeMode == ThemeMode.dark,
                              activeTrackColor: AppColors.primary,
                              onChanged: (value) async {
                                await ref
                                    .read(accountViewModelProvider.notifier)
                                    .toggleTheme();
                                if (context.mounted) {
                                  AppToast.show(
                                    context,
                                    l10n.themeChanged,
                                    isSuccess: true,
                                  );
                                }
                              },
                            ),
                          ),
                          AccountSettingsItem(
                            icon: HugeIcons.strokeRoundedTranslate,
                            title: l10n.language,
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  accountState.locale.languageCode
                                      .toUpperCase(),
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 4.w),
                                Icon(
                                  Icons.chevron_right,
                                  size: 18.sp,
                                  color: isDark
                                      ? Colors.white54
                                      : Colors.black54,
                                ),
                              ],
                            ),
                            onTap: () => _showLanguagePicker(
                              context,
                              ref,
                              accountState,
                              l10n,
                            ),
                          ),
                          AccountSettingsItem(
                            icon: HugeIcons.strokeRoundedCreditCard,
                            title: l10n.cardTheme,
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _getThemeName(
                                    accountState.cardThemeIndex,
                                    l10n,
                                  ),
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 4.w),
                                Icon(
                                  Icons.chevron_right,
                                  size: 18.sp,
                                  color: isDark
                                      ? Colors.white54
                                      : Colors.black54,
                                ),
                              ],
                            ),
                            onTap: () => _showCardThemePicker(
                              context,
                              ref,
                              accountState,
                              l10n,
                            ),
                          ),
                          AccountSettingsItem(
                            icon: HugeIcons.strokeRoundedNotification03,
                            title: l10n.notifications,
                            onTap: () => context.push('/notification-settings'),
                          ),
                        ],
                      ),

                      SizedBox(height: 24.h),
                      AccountSectionHeader(title: l10n.support),
                      SizedBox(height: 12.h),
                      AccountSettingsGroup(
                        isDark: isDark,
                        items: [
                          AccountSettingsItem(
                            icon: HugeIcons.strokeRoundedHelpCircle,
                            title: l10n.helpCenter,
                            onTap: () => context.push('/help-center'),
                          ),
                          AccountSettingsItem(
                            icon: HugeIcons.strokeRoundedInformationCircle,
                            title: l10n.aboutUs,
                            onTap: () => context.push('/about-us'),
                          ),
                        ],
                      ),

                      SizedBox(height: 40.h),
                      AccountLogoutButton(
                        text: l10n.logout,
                        onPressed: () => _confirmLogout(context, ref, l10n),
                      ),
                      SizedBox(height: 100.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (accountState.isLoading)
            Container(
              color: Colors.black.withValues(alpha: 0.3),
              child: const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            ),
        ],
      ),
    );
  }

  void _confirmLogout(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    AppConfirmDialog.show(
      context,
      title: l10n.logout,
      message: l10n.logoutConfirm,
      confirmText: l10n.logout,
      cancelText: l10n.cancel,
      isDangerous: true,
      onConfirm: () async {
        await ref.read(authViewModelProvider.notifier).signOut();
        if (context.mounted) {
          AppToast.show(context, l10n.logoutSuccess, isSuccess: true);
        }
      },
    );
  }

  void _showLanguagePicker(
    BuildContext context,
    WidgetRef ref,
    AccountState settings,
    AppLocalizations l10n,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => AccountLanguagePicker(
        currentLanguageCode: settings.locale.languageCode,
        onLanguageSelected: (locale) async {
          await ref.read(accountViewModelProvider.notifier).setLocale(locale);
          if (context.mounted) {
            AppToast.show(context, l10n.languageChanged, isSuccess: true);
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  String _getThemeName(int index, AppLocalizations l10n) {
    switch (index % 4) {
      case 0:
        return l10n.themeDark;
      case 1:
        return l10n.themeGold;
      case 2:
        return l10n.themeBlue;
      case 3:
        return l10n.themeMidnight;
      default:
        return l10n.themeDark;
    }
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

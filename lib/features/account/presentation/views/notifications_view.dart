import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../viewmodels/notifications_view_model.dart';
import '../widgets/account_settings_group.dart';
import '../widgets/account_section_header.dart';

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
            AccountSectionHeader(title: l10n.notificationPreferences),
            SizedBox(height: 16.h),
            AccountSettingsGroup(
              isDark: isDark,
              items: [
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedNotification03,
                  title: l10n.pushNotifications,
                  trailing: Switch.adaptive(
                    value:
                        ref.watch(notificationsViewModelProvider)['push'] ??
                        true,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {
                      ref
                          .read(notificationsViewModelProvider.notifier)
                          .toggleNotification('push');
                      AppToast.show(
                        context,
                        l10n.settingsUpdated,
                        isSuccess: true,
                      );
                    },
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedMail01,
                  title: l10n.emailNotifications,
                  trailing: Switch.adaptive(
                    value:
                        ref.watch(notificationsViewModelProvider)['email'] ??
                        false,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {
                      ref
                          .read(notificationsViewModelProvider.notifier)
                          .toggleNotification('email');
                      AppToast.show(
                        context,
                        l10n.settingsUpdated,
                        isSuccess: true,
                      );
                    },
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedMessageNotification01,
                  title: l10n.smsNotifications,
                  trailing: Switch.adaptive(
                    value:
                        ref.watch(notificationsViewModelProvider)['sms'] ??
                        true,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {
                      ref
                          .read(notificationsViewModelProvider.notifier)
                          .toggleNotification('sms');
                      AppToast.show(
                        context,
                        l10n.settingsUpdated,
                        isSuccess: true,
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),
            AccountSectionHeader(title: l10n.activityAlerts),
            SizedBox(height: 16.h),
            AccountSettingsGroup(
              isDark: isDark,
              items: [
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedBitcoinTransaction,
                  title: l10n.transactionStatus,
                  trailing: Switch.adaptive(
                    value:
                        ref.watch(
                          notificationsViewModelProvider,
                        )['transaction'] ??
                        true,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {
                      ref
                          .read(notificationsViewModelProvider.notifier)
                          .toggleNotification('transaction');
                      AppToast.show(
                        context,
                        l10n.settingsUpdated,
                        isSuccess: true,
                      );
                    },
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedAnalytics01,
                  title: l10n.priceAlerts,
                  trailing: Switch.adaptive(
                    value:
                        ref.watch(notificationsViewModelProvider)['price'] ??
                        true,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {
                      ref
                          .read(notificationsViewModelProvider.notifier)
                          .toggleNotification('price');
                      AppToast.show(
                        context,
                        l10n.settingsUpdated,
                        isSuccess: true,
                      );
                    },
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedBookOpen01,
                  title: 'Education & News',
                  trailing: Switch.adaptive(
                    value:
                        ref.watch(
                          notificationsViewModelProvider,
                        )['education'] ??
                        true,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {
                      ref
                          .read(notificationsViewModelProvider.notifier)
                          .toggleNotification('education');
                      AppToast.show(
                        context,
                        l10n.settingsUpdated,
                        isSuccess: true,
                      );
                    },
                  ),
                ),
                AccountSettingsItem(
                  icon: HugeIcons.strokeRoundedTicket01,
                  title: 'Promotions & Offers',
                  trailing: Switch.adaptive(
                    value:
                        ref.watch(notificationsViewModelProvider)['promo'] ??
                        true,
                    activeTrackColor: AppColors.primary,
                    onChanged: (val) {
                      ref
                          .read(notificationsViewModelProvider.notifier)
                          .toggleNotification('promo');
                      AppToast.show(
                        context,
                        l10n.settingsUpdated,
                        isSuccess: true,
                      );
                    },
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

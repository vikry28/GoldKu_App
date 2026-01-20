import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_empty_state.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../domain/entities/notification_entity.dart';
import '../viewmodels/notification_inbox_view_model.dart';

class NotificationInboxView extends ConsumerWidget {
  const NotificationInboxView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final notificationsAsync = ref.watch(notificationInboxViewModelProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.notifications,
        isDark: isDark,
        showBackButton: true,
        actions: [
          IconButton(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedCheckmarkCircle02,
              color: isDark ? Colors.white : Colors.black,
            ),
            onPressed: () => ref
                .read(notificationInboxViewModelProvider.notifier)
                .markAllAsRead(),
            tooltip: l10n.markAllAsRead,
          ),
        ],
      ),
      body: notificationsAsync.when(
        data: (notifications) {
          if (notifications.isEmpty) {
            return AppEmptyState(
              icon: HugeIcons.strokeRoundedNotification03,
              title: l10n.noNotifications,
              message: l10n.noNotificationsDesc,
            );
          }

          return ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            itemCount: notifications.length,
            separatorBuilder: (context, index) => Divider(
              height: 1,
              indent: 72.w,
              color: isDark ? Colors.white12 : Colors.black12,
            ),
            itemBuilder: (context, index) {
              final notification = notifications[index];
              return _NotificationTile(
                notification: notification,
                isDark: isDark,
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text(e.toString())),
      ),
    );
  }
}

class _NotificationTile extends ConsumerWidget {
  final NotificationEntity notification;
  final bool isDark;

  const _NotificationTile({required this.notification, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 24.w),
        color: Colors.red,
        child: const HugeIcon(
          icon: HugeIcons.strokeRoundedDelete02,
          color: Colors.white,
        ),
      ),
      onDismissed: (_) {
        ref
            .read(notificationInboxViewModelProvider.notifier)
            .deleteNotification(notification.id);
      },
      child: ListTile(
        onTap: () {
          ref
              .read(notificationInboxViewModelProvider.notifier)
              .markAsRead(notification.id);
          // Optional: Navigate based on notification data
        },
        dense: false,
        contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
        leading: Container(
          width: 48.w,
          height: 48.w,
          decoration: BoxDecoration(
            color: _getIconColor(notification.type).withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: HugeIcon(
              icon: _getIcon(notification.type),
              color: _getIconColor(notification.type),
              size: 24.sp,
            ),
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                notification.title,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: notification.isRead
                      ? FontWeight.w500
                      : FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
            if (!notification.isRead)
              Container(
                width: 8.w,
                height: 8.w,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4.h),
            Text(
              notification.body,
              style: TextStyle(
                fontSize: 13.sp,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 8.h),
            Text(
              _formatDate(context, notification.timestamp),
              style: TextStyle(
                fontSize: 11.sp,
                color: isDark ? Colors.white38 : Colors.black38,
              ),
            ),
          ],
        ),
      ),
    );
  }

  dynamic _getIcon(NotificationType type) {
    switch (type) {
      case NotificationType.transaction:
        return HugeIcons.strokeRoundedBitcoinTransaction;
      case NotificationType.priceAlert:
        return HugeIcons.strokeRoundedAnalytics01;
      case NotificationType.security:
        return HugeIcons.strokeRoundedShield01;
      case NotificationType.education:
        return HugeIcons.strokeRoundedBookOpen01;
      case NotificationType.promo:
        return HugeIcons.strokeRoundedTicket01;
      case NotificationType.other:
        return HugeIcons.strokeRoundedNotification01;
    }
  }

  Color _getIconColor(NotificationType type) {
    switch (type) {
      case NotificationType.transaction:
        return Colors.green;
      case NotificationType.priceAlert:
        return Colors.orange;
      case NotificationType.security:
        return Colors.blue;
      case NotificationType.education:
        return AppColors.primary;
      case NotificationType.promo:
        return Colors.purple;
      case NotificationType.other:
        return Colors.grey;
    }
  }

  String _formatDate(BuildContext context, DateTime date) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inMinutes < 1) return l10n.justNow;
    if (difference.inMinutes < 60) {
      return l10n.minutesAgo(difference.inMinutes);
    }
    if (difference.inHours < 24) {
      return l10n.hoursAgo(difference.inHours);
    }
    if (difference.inDays < 7) {
      return l10n.daysAgo(difference.inDays);
    }

    return DateFormat(
      'dd MMM yyyy',
      Localizations.localeOf(context).toString(),
    ).format(date);
  }
}

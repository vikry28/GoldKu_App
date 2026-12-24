import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../domain/entities/gold_investment.dart';

class DashboardActivityItem extends StatelessWidget {
  final GoldActivity activity;
  final String currencyCode;

  const DashboardActivityItem({
    super.key,
    required this.activity,
    required this.currencyCode,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final locale = Localizations.localeOf(context).languageCode;
    final l10n = AppLocalizations.of(context);

    // Determine icon, color and background based on type
    final dynamic icon;
    final Color color;
    final Color bgColor;
    final String prefix;

    switch (activity.type) {
      case GoldActivityType.buy:
        icon = HugeIcons.strokeRoundedGold;
        color = const Color(0xFFC5A352);
        bgColor = const Color(0xFFFFF8E1);
        prefix = '+';
        break;
      case GoldActivityType.sell:
        icon = HugeIcons.strokeRoundedMoneySend02;
        color = const Color(0xFF2E7D32);
        bgColor = const Color(0xFFE8F5E9);
        prefix = '-';
        break;
      case GoldActivityType.topUp:
        icon = HugeIcons.strokeRoundedWalletAdd01;
        color = const Color(0xFF1976D2);
        bgColor = const Color(0xFFE3F2FD);
        prefix = '';
        break;
      case GoldActivityType.withdrawal:
        icon = HugeIcons.strokeRoundedWalletRemove01;
        color = const Color(0xFFD32F2F);
        bgColor = const Color(0xFFFFEBEE);
        prefix = '';
        break;
      case GoldActivityType.transfer:
        icon = HugeIcons.strokeRoundedMoneySend02;
        color = const Color(0xFF9C27B0);
        bgColor = const Color(0xFFF3E5F5);
        prefix = '-';
        break;
    }

    String statusText;
    Color statusColor;
    if (l10n != null) {
      switch (activity.status) {
        case GoldActivityStatus.success:
          statusText = l10n.success;
          statusColor = const Color(0xFF2E7D32);
          break;
        case GoldActivityStatus.pending:
          statusText = l10n.pending;
          statusColor = const Color(0xFFF9A825);
          break;
        case GoldActivityStatus.failed:
          statusText = l10n.failed;
          statusColor = const Color(0xFFD32F2F);
          break;
        case GoldActivityStatus.cancelled:
          statusText = l10n.cancelled;
          statusColor = Colors.grey;
          break;
      }
    } else {
      statusText = activity.status.name;
      statusColor = Colors.blue;
    }

    // Format date
    String dateStr;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final activityDate = DateTime(
      activity.date.year,
      activity.date.month,
      activity.date.day,
    );

    if (activityDate == today) {
      dateStr = locale == 'id' ? 'Hari Ini' : 'Today';
    } else {
      dateStr = DateFormat('dd MMM', locale).format(activity.date);
    }
    final timeStr = DateFormat('HH:mm').format(activity.date);

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: isDark ? color.withValues(alpha: 0.15) : bgColor,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: HugeIcon(icon: icon, color: color, size: 18.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.getLocalizedTitle(l10n),
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Text(
                      '$dateStr • $timeStr',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.grey[500],
                        fontSize: 10.sp,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 4.w,
                        vertical: 1.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        statusText,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 8.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (activity.amountGram > 0)
                Text(
                  '$prefix${CurrencyFormatter.toGram(activity.amountGram, locale: locale)}',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w900,
                    color: color,
                    fontSize: 12.sp,
                  ),
                ),
              SizedBox(height: 2.h),
              Text(
                CurrencyFormatter.format(
                  activity.totalPrice,
                  locale: locale,
                  currencyCode: currencyCode,
                  fromCurrency: activity.currency,
                ),
                style: AppTextStyles.bodySmall.copyWith(
                  color: isDark ? Colors.white70 : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

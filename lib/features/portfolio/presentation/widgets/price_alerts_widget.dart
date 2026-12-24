import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';

class PriceAlertsWidget extends StatelessWidget {
  final List<PriceAlert> alerts;
  final bool isDark;
  final String currencyCode;

  const PriceAlertsWidget({
    super.key,
    required this.alerts,
    required this.isDark,
    required this.currencyCode,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.priceAlerts,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            IconButton(
              icon: HugeIcon(
                icon: HugeIcons.strokeRoundedNotification01,
                color: const Color(0xFFC5A352),
                size: 20.sp,
              ),
              onPressed: () {},
            ),
          ],
        ),
        SizedBox(height: 8.h),
        if (alerts.isEmpty)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: isDark ? Colors.white12 : Colors.grey[200]!,
              ),
            ),
            child: Text(
              l10n.noActiveAlerts,
              style: TextStyle(color: Colors.grey, fontSize: 13.sp),
              textAlign: TextAlign.center,
            ),
          )
        else
          ...alerts.map((alert) => _buildAlertItem(alert, l10n)),
      ],
    );
  }

  Widget _buildAlertItem(PriceAlert alert, AppLocalizations l10n) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color:
                  (alert.isAbove
                          ? const Color(0xFFC5A352)
                          : const Color(0xFF1976D2))
                      .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              alert.isAbove ? Icons.trending_up : Icons.trending_down,
              color: alert.isAbove
                  ? const Color(0xFFC5A352)
                  : const Color(0xFF1976D2),
              size: 18.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.isAbove
                      ? l10n.notifyPriceExceeds
                      : l10n.notifyPriceDrops,
                  style: TextStyle(color: Colors.grey, fontSize: 11.sp),
                ),
                Text(
                  CurrencyFormatter.format(
                    alert.targetPrice,
                    currencyCode: currencyCode,
                  ),
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: alert.isActive,
            onChanged: (val) {},
            activeThumbColor: const Color(0xFFC5A352),
          ),
        ],
      ),
    );
  }
}

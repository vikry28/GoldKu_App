import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/currency_formatter.dart';
import '../../../../../core/localization/l10n/app_localizations.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';

class BuyGoldPriceHeader extends StatelessWidget {
  final bool isDark;
  final GoldInvestment data;
  final int selectedChartTab;
  final String currencyCode;

  const BuyGoldPriceHeader({
    super.key,
    required this.isDark,
    required this.data,
    required this.selectedChartTab,
    required this.currencyCode,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final price = selectedChartTab == 0
        ? (data.buyPrice > 0 ? data.buyPrice : 1035000.0)
        : (data.sellPrice > 0 ? data.sellPrice : 1020000.0);

    final title = selectedChartTab == 0
        ? l10n.buyGoldCurrentPrice
        : l10n.sellGold;

    // Calculate dynamic percentage change from chart data
    final points = data.chartDataMap['7D'] ?? [];
    double percentDiff = 0.0;
    bool isPositive = true;

    if (points.isNotEmpty) {
      final first = points.first.price;
      final last = points.last.price;

      // Adjust based on buy/sell tab
      final adjFirst = selectedChartTab == 0 ? first * 1.015 : first * 0.985;
      final adjLast = selectedChartTab == 0 ? last * 1.015 : last * 0.985;

      percentDiff = ((adjLast - adjFirst) / adjFirst) * 100;
      isPositive = percentDiff >= 0;
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(30.r),
        gradient: isDark
            ? null
            : LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFFFFF9E3),
                  Colors.white.withValues(alpha: 0.1),
                ],
              ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title.toUpperCase(),
                style: AppTextStyles.bodyExtraSmall.copyWith(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: (isPositive ? Colors.green : Colors.red).withValues(
                    alpha: 0.1,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      isPositive ? Icons.trending_up : Icons.trending_down,
                      color: isPositive ? Colors.green : Colors.red,
                      size: 14.sp,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '${isPositive ? '+' : ''}${percentDiff.toStringAsFixed(2)}%',
                      style: TextStyle(
                        color: isPositive ? Colors.green : Colors.red,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  CurrencyFormatter.format(
                    price,
                    locale: locale,
                    currencyCode: currencyCode,
                  ),
                  style: AppTextStyles.heading1.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 32.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 8.h, left: 6.w),
                child: Text(
                  '/gr',
                  style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
                ),
              ),
            ],
          ),
          SizedBox(height: 6.h),
          Text(
            l10n.buyGoldPriceUpdate(DateFormat('HH:mm').format(DateTime.now())),
            style: AppTextStyles.bodyExtraSmall.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

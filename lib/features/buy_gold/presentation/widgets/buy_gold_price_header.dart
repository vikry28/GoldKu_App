import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
    const percent = 0.85;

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
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(Icons.trending_up, color: Colors.green, size: 14.sp),
                    SizedBox(width: 4.w),
                    Text(
                      '+$percent%',
                      style: TextStyle(
                        color: Colors.green,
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
            l10n.buyGoldPriceUpdate('10:45'),
            style: AppTextStyles.bodyExtraSmall.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';

class PortfolioStatsArea extends StatelessWidget {
  final double totalGrams;
  final double avgPrice;
  final num potentialProfit;
  final double potentialProfitPercent;
  final bool isDark;
  final String currencyCode;
  final String sourceCurrency;

  const PortfolioStatsArea({
    super.key,
    required this.totalGrams,
    required this.avgPrice,
    required this.potentialProfit,
    required this.potentialProfitPercent,
    required this.isDark,
    required this.currencyCode,
    this.sourceCurrency = 'IDR',
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.ownershipDetail,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 20.h),

        /// ===== TWO STAT CARDS (SAME HEIGHT, NO CLIP) =====
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _buildStatCard(
                  icon: HugeIcons.strokeRoundedHourglass,
                  label: l10n.totalGrammage,
                  value: CurrencyFormatter.toGram(
                    totalGrams,
                    locale: locale,
                    fractionDigits: 4,
                  ).replaceAll(' gr', ''),
                  unit: ' gr',
                  iconColor: const Color(0xFFFDBF00),
                  isDark: isDark,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: _buildStatCard(
                  icon: HugeIcons.strokeRoundedTag01,
                  label: l10n.avgBuyRate,
                  value: CurrencyFormatter.format(
                    avgPrice,
                    locale: locale,
                    currencyCode: currencyCode,
                    fromCurrency: sourceCurrency,
                  ),
                  unit: ' /gr',
                  iconColor: const Color(0xFF4A90E2),
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 16.h),

        /// ===== POTENTIAL PROFIT =====
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceDark : Colors.white,
            borderRadius: BorderRadius.circular(30.r),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedAnalytics01,
                  color: Color(0xFF2E7D32),
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.potentialProfit,
                      style: TextStyle(
                        color: const Color(0xFFC5A352),
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '+${CurrencyFormatter.format(potentialProfit, locale: locale, currencyCode: currencyCode, fromCurrency: sourceCurrency)}',
                      maxLines: 2,
                      overflow: TextOverflow.visible,
                      style: TextStyle(
                        color: const Color(0xFF2E7D32),
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  '+${potentialProfitPercent.toStringAsFixed(1)}%',
                  style: TextStyle(
                    color: const Color(0xFF2E7D32),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// ===== STAT CARD (FLEXIBLE VALUE) =====
  Widget _buildStatCard({
    required dynamic icon,
    required String label,
    required String value,
    required String unit,
    required Color iconColor,
    required bool isDark,
  }) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(35.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: HugeIcon(icon: icon, color: iconColor, size: 24.sp),
          ),
          SizedBox(height: 20.h),
          Text(
            label,
            style: TextStyle(
              color: const Color(0xFFC5A352),
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6.h),
          Expanded(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: value,
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    TextSpan(
                      text: unit,
                      style: TextStyle(
                        color: const Color(0xFFC5A352),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                softWrap: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

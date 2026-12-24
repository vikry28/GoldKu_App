import 'package:material_ui/material_ui.dart';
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

        /// ===== POTENTIAL PROFIT (ENHANCED) =====
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [const Color(0xFF1E3A2F), const Color(0xFF16251D)]
                  : [const Color(0xFFE8F5E9), Colors.white],
            ),
            borderRadius: BorderRadius.circular(35.r),
            border: Border.all(
              color: const Color(
                0xFF2E7D32,
              ).withValues(alpha: isDark ? 0.3 : 0.1),
              width: 1.5,
            ),
            boxShadow: [
              if (!isDark)
                BoxShadow(
                  color: const Color(0xFF2E7D32).withValues(alpha: 0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
            ],
          ),
          child: Stack(
            children: [
              // Background Decorative Icon
              Positioned(
                right: -10.w,
                bottom: -10.h,
                child: Opacity(
                  opacity: 0.1,
                  child: HugeIcon(
                    icon: HugeIcons.strokeRoundedAnalytics01,
                    color: const Color(0xFF2E7D32),
                    size: 80.sp,
                  ),
                ),
              ),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(14.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32).withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: HugeIcon(
                      icon: HugeIcons.strokeRoundedExchange01,
                      color: const Color(0xFF2E7D32),
                      size: 26.sp,
                    ),
                  ),
                  SizedBox(width: 20.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.potentialProfit.toUpperCase(),
                          style: TextStyle(
                            color: const Color(
                              0xFF2E7D32,
                            ).withValues(alpha: 0.8),
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '+${CurrencyFormatter.format(potentialProfit, locale: locale, currencyCode: currencyCode, fromCurrency: sourceCurrency)}',
                            style: TextStyle(
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF1B5E20),
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32),
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF2E7D32).withValues(alpha: 0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.arrow_upward_rounded,
                          color: Colors.white,
                          size: 14.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '${potentialProfitPercent.toStringAsFixed(1)}%',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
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
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.grey.shade100,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: HugeIcon(icon: icon, color: iconColor, size: 20.sp),
          ),
          SizedBox(height: 16.h),
          Text(
            label,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: 4.h),
          Flexible(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: value,
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  TextSpan(
                    text: unit,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

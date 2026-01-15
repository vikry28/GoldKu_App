import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/localization/l10n/app_localizations.dart';

class PortfolioSummaryCard extends StatelessWidget {
  final num totalValue;
  final num profitValue;
  final double profitPercent;
  final num goldValue;
  final num cashValue;
  final bool isDark;
  final String currencyCode;
  final String sourceCurrency;

  const PortfolioSummaryCard({
    super.key,
    required this.totalValue,
    required this.profitValue,
    required this.profitPercent,
    required this.goldValue,
    required this.cashValue,
    required this.isDark,
    required this.currencyCode,
    this.sourceCurrency = 'IDR',
  });

  @override
  Widget build(BuildContext context) {
    // Determine chart data percentages
    final total = goldValue + cashValue;
    final goldPercent = total > 0 ? (goldValue / total) * 100 : 0.0;
    final cashPercent = total > 0 ? (cashValue / total) * 100 : 0.0;

    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
        ],
      ),
      child: Column(
        children: [
          Text(
            l10n.totalAssetValue,
            style: TextStyle(
              color: const Color(0xFFC5A352),
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            CurrencyFormatter.format(
              totalValue,
              locale: locale,
              currencyCode: currencyCode,
              fromCurrency: sourceCurrency,
            ),
            style: TextStyle(
              color: isDark ? Colors.white : const Color(0xFF1A1A1A),
              fontSize: 28.sp,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.trending_up,
                  color: const Color(0xFF2E7D32),
                  size: 14.sp,
                ),
                SizedBox(width: 4.w),
                Flexible(
                  child: Text(
                    '+${CurrencyFormatter.format(profitValue, locale: locale, currencyCode: currencyCode, fromCurrency: sourceCurrency)} (${profitPercent.toStringAsFixed(1)}%)',
                    style: TextStyle(
                      color: const Color(0xFF2E7D32),
                      fontWeight: FontWeight.w700,
                      fontSize: 11.sp,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 40.h),
          Row(
            children: [
              // Donut Chart
              Expanded(
                flex: 4,
                child: SizedBox(
                  height: 130.w,
                  child: Stack(
                    children: [
                      PieChart(
                        PieChartData(
                          sectionsSpace: 0,
                          centerSpaceRadius: 45.w,
                          startDegreeOffset: -90,
                          sections: [
                            PieChartSectionData(
                              color: const Color(0xFFFDBF00),
                              value: goldPercent,
                              title: '',
                              radius: 15.w,
                            ),
                            PieChartSectionData(
                              color: const Color(0xFFF1F2F6),
                              value: cashPercent,
                              title: '',
                              radius: 15.w,
                            ),
                          ],
                        ),
                      ),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.physicalGold,
                              style: TextStyle(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w500,
                                color: isDark ? Colors.white54 : Colors.black45,
                              ),
                            ),
                            Text(
                              '${goldPercent.round()}%',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w800,
                                color: isDark ? Colors.white : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Legend
              Expanded(
                flex: 6,
                child: Padding(
                  padding: EdgeInsets.only(left: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildLegendItem(
                        color: const Color(0xFFFDBF00),
                        label: l10n.physicalGold,
                        value: CurrencyFormatter.formatCompact(
                          goldValue,
                          locale: locale,
                          currencyCode: currencyCode,
                        ),
                        isDark: isDark,
                      ),
                      SizedBox(height: 16.h),
                      _buildLegendItem(
                        color: const Color(0xFFDEE1E6),
                        label: l10n.cashBalance,
                        value: CurrencyFormatter.formatCompact(
                          cashValue,
                          locale: locale,
                          currencyCode: currencyCode,
                        ),
                        isDark: isDark,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem({
    required Color color,
    required String label,
    required String value,
    required bool isDark,
  }) {
    return Row(
      children: [
        Container(
          width: 10.w,
          height: 10.w,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: isDark ? Colors.white70 : Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: 12.sp,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          value,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}

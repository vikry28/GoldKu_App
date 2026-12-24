import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';

class DetailedPlAnalysisWidget extends StatelessWidget {
  final num unrealizedProfitLoss;
  final num realizedProfitLoss;
  final double breakEvenPrice;
  final double currentGoldPrice;
  final bool isDark;
  final String currencyCode;

  const DetailedPlAnalysisWidget({
    super.key,
    required this.unrealizedProfitLoss,
    required this.realizedProfitLoss,
    required this.breakEvenPrice,
    required this.currentGoldPrice,
    required this.isDark,
    required this.currencyCode,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.detailedPlAnalysis,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceDark : Colors.white,
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Column(
            children: [
              _buildPlRow(
                l10n.unrealizedPl,
                unrealizedProfitLoss,
                HugeIcons.strokeRoundedAnalyticsUp,
                const Color(0xFFC5A352),
              ),
              Divider(
                height: 32.h,
                color: isDark ? Colors.white12 : Colors.grey[100],
              ),
              _buildPlRow(
                l10n.realizedProfit,
                realizedProfitLoss,
                HugeIcons.strokeRoundedKey01,
                const Color(0xFF2E7D32),
              ),
              Divider(
                height: 32.h,
                color: isDark ? Colors.white12 : Colors.grey[100],
              ),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: Colors.blue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      Icons.insights,
                      color: Colors.blue,
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.breakEvenPoint,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          CurrencyFormatter.format(
                            breakEvenPrice,
                            currencyCode: currencyCode,
                          ),
                          style: TextStyle(
                            color: isDark ? Colors.white : Colors.black,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildBepIndicator(l10n),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlRow(String label, num value, dynamic icon, Color color) {
    final isPositive = value >= 0;
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: HugeIcon(icon: icon, color: color, size: 20.sp),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          '${isPositive ? '+' : ''}${CurrencyFormatter.format(value, currencyCode: currencyCode)}',
          style: TextStyle(
            color: isPositive
                ? const Color(0xFF2E7D32)
                : const Color(0xFFD32F2F),
            fontWeight: FontWeight.w800,
            fontSize: 15.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildBepIndicator(AppLocalizations l10n) {
    final distPercent =
        ((currentGoldPrice - breakEvenPrice) / breakEvenPrice) * 100;
    final isAbove = distPercent >= 0;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: (isAbove ? const Color(0xFF2E7D32) : const Color(0xFFD32F2F))
            .withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        isAbove ? l10n.aboveBep : l10n.belowBep,
        style: TextStyle(
          color: isAbove ? const Color(0xFF2E7D32) : const Color(0xFFD32F2F),
          fontSize: 10.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

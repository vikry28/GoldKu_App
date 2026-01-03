import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/localization/l10n/app_localizations.dart';

class DashboardPortfolioCard extends StatelessWidget {
  final dynamic data; // GoldInvestment data
  final AppLocalizations l10n;

  const DashboardPortfolioCard({
    super.key,
    required this.data,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF5), // Keeping it warm/light
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.account_balance_wallet_outlined,
                    color: const Color(0xFFB8860B),
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    l10n.totalAssets,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: const Color(0xFF8B6B18),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.trending_up,
                      color: const Color(0xFF2E7D32),
                      size: 14.sp,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '+1.2%',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2E7D32),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            CurrencyFormatter.toIDR(data.currentInvestmentValue),
            style: AppTextStyles.amountLarge.copyWith(
              color: Colors.black,
              height: 1.1,
              fontSize: 32.sp,
            ),
          ),
          SizedBox(height: 24.h),
          Divider(color: Colors.grey.withValues(alpha: 0.2)),
          SizedBox(height: 16.h),
          // Bottom Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Total Gold Weight
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.totalGoldWeight,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(
                        Icons.hourglass_empty_rounded,
                        color: const Color(0xFFDAA520),
                        size: 16.sp,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        CurrencyFormatter.toGram(data.totalGoldGram),
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // Daily Profit
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    l10n.todayProfit,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '+Rp 1.800.000', // Static data as requested or from model if available
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF00695C),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

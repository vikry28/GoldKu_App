import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/gold_investment.dart';

class DashboardPortfolioCard extends StatelessWidget {
  final GoldInvestment data;
  final String currencyCode;

  const DashboardPortfolioCard({
    super.key,
    required this.data,
    required this.currencyCode,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final locale = Localizations.localeOf(context).languageCode;
    final appL10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surface,
        borderRadius: BorderRadius.circular(28.r),
        image: !isDark
            ? const DecorationImage(
                image: AssetImage(AppAssets.cardBackground),
                fit: BoxFit.cover,
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    HugeIcon(
                      icon: HugeIcons.strokeRoundedWallet02,
                      color: const Color(0xFFB8860B),
                      size: 18.sp,
                    ),
                    SizedBox(width: 8.w),
                    Flexible(
                      child: Text(
                        appL10n.totalAssets,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isDark
                              ? Colors.white70
                              : const Color(0xFF8B6B18),
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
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
                    Text(
                      '+${data.profitPercentage.toStringAsFixed(1)}%',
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
            CurrencyFormatter.format(
              data.currentInvestmentValue,
              locale: locale,
              currencyCode: currencyCode,
              fromCurrency: data.currency,
            ),
            style: AppTextStyles.amountLarge.copyWith(
              color: isDark ? Colors.white : Colors.black,
              fontWeight: FontWeight.w800,
              fontSize: 28.sp,
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appL10n.totalGoldWeight,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isDark ? Colors.white60 : Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedGold,
                          color: const Color(0xFFDAA520),
                          size: 18.sp,
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          CurrencyFormatter.toGram(
                            data.totalGoldGram,
                            locale: locale,
                          ),
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: isDark ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      appL10n.avgBuyRate,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isDark ? Colors.white60 : Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedTag01,
                          color: const Color(0xFFDAA520),
                          size: 18.sp,
                        ),
                        SizedBox(width: 6.w),
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              CurrencyFormatter.format(
                                data.averageBuyPrice,
                                locale: locale,
                                currencyCode: currencyCode,
                                fromCurrency: data.currency,
                              ),
                              style: AppTextStyles.bodyMedium.copyWith(
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/providers/balance_visibility_provider.dart';
import '../../domain/entities/gold_investment.dart';

class DashboardPortfolioCard extends ConsumerWidget {
  final GoldInvestment data;
  final String currencyCode;

  const DashboardPortfolioCard({
    super.key,
    required this.data,
    required this.currencyCode,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final locale = Localizations.localeOf(context).languageCode;
    final appL10n = AppLocalizations.of(context)!;
    final isVisible = ref.watch(balanceVisibilityProvider);

    return FadeInRight(
      duration: const Duration(milliseconds: 600),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surface,
          borderRadius: BorderRadius.circular(24.r),
          image: !isDark
              ? const DecorationImage(
                  image: AssetImage(AppAssets.cardBackground),
                  fit: BoxFit.cover,
                )
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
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
                        size: 16.sp,
                      ),
                      SizedBox(width: 8.w),
                      Flexible(
                        child: Text(
                          appL10n.totalAssets,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: isDark
                                ? Colors.white70
                                : const Color(0xFF8B6B18),
                            fontWeight: FontWeight.w600,
                            fontSize: 13.sp,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color:
                        (data.profitPercentage >= 0
                                ? AppColors.success
                                : AppColors.error)
                            .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        data.profitPercentage >= 0
                            ? Icons.trending_up
                            : Icons.trending_down,
                        color: data.profitPercentage >= 0
                            ? AppColors.success
                            : AppColors.error,
                        size: 12.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '${data.profitPercentage >= 0 ? '+' : ''}${data.profitPercentage.toStringAsFixed(1)}%',
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.bold,
                          color: data.profitPercentage >= 0
                              ? AppColors.success
                              : AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                isVisible
                    ? CurrencyFormatter.format(
                        data.currentInvestmentValue,
                        locale: locale,
                        currencyCode: currencyCode,
                        fromCurrency: data.currency,
                      )
                    : '${currencyCode == 'IDR' ? 'Rp ' : '\$'}••••••••',
                style: AppTextStyles.amountLarge.copyWith(
                  color: isDark ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w800,
                  fontSize: 28.sp,
                ),
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appL10n.totalGoldWeight,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isDark ? Colors.white60 : Colors.grey[600],
                          fontSize: 11.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          HugeIcon(
                            icon: HugeIcons.strokeRoundedGold,
                            color: const Color(0xFFDAA520),
                            size: 16.sp,
                          ),
                          SizedBox(width: 6.w),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                CurrencyFormatter.toGram(
                                  data.totalGoldGram,
                                  locale: locale,
                                ),
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: isDark ? Colors.white : Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        appL10n.avgBuyRate,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isDark ? Colors.white60 : Colors.grey[600],
                          fontSize: 11.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          HugeIcon(
                            icon: HugeIcons.strokeRoundedTag01,
                            color: const Color(0xFFDAA520),
                            size: 16.sp,
                          ),
                          SizedBox(width: 6.w),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerRight,
                              child: Text(
                                isVisible
                                    ? CurrencyFormatter.format(
                                        data.averageBuyPrice,
                                        locale: locale,
                                        currencyCode: currencyCode,
                                        fromCurrency: data.currency,
                                      )
                                    : '${currencyCode == 'IDR' ? 'Rp ' : '\$'}••••',
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black,
                                  fontSize: 14.sp,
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
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/currency_formatter.dart';
import '../../../../../core/localization/l10n/app_localizations.dart';

class BuyGoldSummaryCard extends StatelessWidget {
  final bool isDark;
  final bool isInRupiah;
  final double amountVal;
  final double currentPrice;
  final bool isBuyMode;
  final String currencyCode;

  const BuyGoldSummaryCard({
    super.key,
    required this.isDark,
    required this.isInRupiah,
    required this.amountVal,
    required this.currentPrice,
    required this.currencyCode,
    this.isBuyMode = true,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    double grams;
    double price;
    if (isInRupiah) {
      price = amountVal;
      grams = currentPrice > 0 ? price / currentPrice : 0;
    } else {
      grams = amountVal;
      price = grams * currentPrice;
    }

    return Container(
      padding: EdgeInsets.all(22.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        children: [
          _summaryRow(
            isBuyMode
                ? l10n.goldPurchase(grams.toStringAsFixed(4))
                : l10n.goldSale(grams.toStringAsFixed(4)),
            CurrencyFormatter.format(
              price,
              locale: locale,
              currencyCode: currencyCode,
            ),
            isDark,
          ),
          SizedBox(height: 14.h),
          _summaryRow(l10n.adminFee, l10n.free, isDark, isGreen: true),
          SizedBox(height: 18.h),
          Divider(color: isDark ? Colors.white10 : Colors.grey[200]),
          SizedBox(height: 18.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isBuyMode ? l10n.totalBill : l10n.totalReceipt,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Flexible(
                child: Text(
                  CurrencyFormatter.format(
                    price,
                    locale: locale,
                    currencyCode: currencyCode,
                  ),
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 18.sp,
                    color: AppColors.primary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(
    String label,
    String value,
    bool isDark, {
    bool isGreen = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.grey[500],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          value,
          style: AppTextStyles.bodySmall.copyWith(
            fontWeight: FontWeight.bold,
            color: isGreen
                ? Colors.green
                : (isDark ? Colors.white : Colors.black),
          ),
        ),
      ],
    );
  }
}

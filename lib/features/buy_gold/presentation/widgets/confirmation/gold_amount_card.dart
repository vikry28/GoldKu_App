import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/localization/l10n/app_localizations.dart';
import '../../../../../core/utils/currency_formatter.dart';

class GoldAmountCard extends StatelessWidget {
  final String title;
  final double grams;
  final double fiatValue;
  final double goldBalance;
  final String currencyCode;
  final String locale;
  final bool isDark;
  final bool isBuy;
  final bool isInRupiah;

  const GoldAmountCard({
    super.key,
    required this.title,
    required this.grams,
    required this.fiatValue,
    required this.goldBalance,
    required this.currencyCode,
    required this.locale,
    required this.isDark,
    required this.isBuy,
    required this.isInRupiah,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final primaryValue = isInRupiah
        ? CurrencyFormatter.format(
            fiatValue,
            locale: locale,
            currencyCode: currencyCode,
          )
        : grams.toStringAsFixed(4);

    final secondaryValue = isInRupiah
        ? l10n.equivalentTo(CurrencyFormatter.toGram(grams, locale: locale))
        : l10n.equivalentInRupiah(
            CurrencyFormatter.format(
              fiatValue,
              locale: locale,
              currencyCode: currencyCode,
            ),
          );

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.black45,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Flexible(
                child: Text(
                  primaryValue,
                  style: TextStyle(
                    fontSize: isInRupiah ? 32.sp : 48.sp,
                    fontWeight: FontWeight.w900,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (!isInRupiah) ...[
                SizedBox(width: 8.w),
                Text(
                  'gram',
                  style: TextStyle(
                    fontSize: 20.sp,
                    color: Colors.black26,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            secondaryValue,
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFFF9C74F),
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 24.h),
          const Divider(height: 1),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isBuy ? l10n.currentGoldBalance : l10n.yourGoldBalance,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.black45,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: [
                  Icon(
                    Icons.account_balance_wallet_rounded,
                    size: 16.sp,
                    color: const Color(0xFFF9C74F),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    '${goldBalance.toStringAsFixed(4)} gr',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w900,
                      color: isDark ? Colors.white : Colors.black,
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

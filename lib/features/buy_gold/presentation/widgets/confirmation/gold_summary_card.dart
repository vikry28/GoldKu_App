import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/localization/l10n/app_localizations.dart';
import '../../../../../core/utils/currency_formatter.dart';
import '../../../../../core/constants/app_colors.dart';

class GoldSummaryCard extends StatelessWidget {
  final double unitPrice;
  final double subtotal;
  final double adminFee;
  final double total;
  final bool isBuy;
  final String currencyCode;
  final String locale;
  final bool isDark;

  const GoldSummaryCard({
    super.key,
    required this.unitPrice,
    required this.subtotal,
    required this.adminFee,
    required this.total,
    required this.isBuy,
    required this.currencyCode,
    required this.locale,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final fmt = CurrencyFormatter.format;

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.surfaceDark
            : Colors.white.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        children: [
          _buildSummaryRow(
            l10n.unitPrice,
            '${fmt(unitPrice, locale: locale, currencyCode: currencyCode)} /gr',
            isDark,
          ),
          SizedBox(height: 12.h),
          _buildSummaryRow(
            'Subtotal',
            fmt(subtotal, locale: locale, currencyCode: currencyCode),
            isDark,
          ),
          SizedBox(height: 12.h),
          _buildSummaryRow(
            l10n.adminFee,
            adminFee == 0
                ? l10n.free
                : fmt(adminFee, locale: locale, currencyCode: currencyCode),
            isDark,
            valueColor: adminFee == 0 ? const Color(0xFF4CAF50) : null,
            showInfo: true,
          ),
          SizedBox(height: 24.h),
          const Divider(height: 1),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isBuy ? l10n.totalPayment : l10n.totalReceived,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.black45,
                ),
              ),
              Text(
                fmt(total, locale: locale, currencyCode: currencyCode),
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFFF9C74F),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value,
    bool isDark, {
    Color? valueColor,
    bool showInfo = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13.sp,
                color: Colors.black45,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (showInfo) ...[
              SizedBox(width: 4.w),
              Icon(
                Icons.info_outline_rounded,
                size: 14.sp,
                color: Colors.black26,
              ),
            ],
          ],
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w800,
            color: valueColor ?? (isDark ? Colors.white : Colors.black87),
          ),
        ),
      ],
    );
  }
}

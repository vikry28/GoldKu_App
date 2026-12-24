import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/providers/currency_provider.dart';
import '../../domain/entities/gold_investment.dart';

class DashboardPriceSection extends ConsumerWidget {
  final GoldInvestment data;
  const DashboardPriceSection({super.key, required this.data});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final format = ref.watch(currencyFormatterProvider);

    return FadeInUp(
      duration: const Duration(milliseconds: 600),
      delay: const Duration(milliseconds: 200),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: _PriceItem(
                label: l10n.buyGold,
                price: data.buyPrice,
                isBuy: true,
                format: format,
              ),
            ),
            Container(
              height: 40.h,
              width: 1,
              color: isDark
                  ? Colors.white10
                  : Colors.black.withValues(alpha: 0.05),
            ),
            Expanded(
              child: _PriceItem(
                label: l10n.sellGold,
                price: data.sellPrice,
                isBuy: false,
                format: format,
              ),
            ),
            const _LiveIndicator(),
          ],
        ),
      ),
    );
  }
}

class _PriceItem extends StatelessWidget {
  final String label;
  final double price;
  final bool isBuy;
  final String Function(num) format;

  const _PriceItem({
    required this.label,
    required this.price,
    required this.isBuy,
    required this.format,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: isDark ? Colors.white70 : Colors.grey[800],
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          format(price),
          style: AppTextStyles.bodyMedium.copyWith(
            color: isBuy ? const Color(0xFFC5A352) : const Color(0xFF2E7D32),
            fontWeight: FontWeight.w900,
            fontSize: 14.sp,
          ),
        ),
      ],
    );
  }
}

class _LiveIndicator extends StatelessWidget {
  const _LiveIndicator();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.r,
            height: 6.r,
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 6.w),
          Text(
            l10n.live,
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
    );
  }
}

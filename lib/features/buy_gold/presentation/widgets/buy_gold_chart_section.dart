import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/localization/l10n/app_localizations.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';
import '../viewmodels/buy_gold_viewmodel.dart';
import 'buy_gold_chart.dart';

class BuyGoldChartSection extends ConsumerWidget {
  final bool isDark;
  final GoldInvestment data;
  final int selectedChartTab;

  const BuyGoldChartSection({
    super.key,
    required this.isDark,
    required this.data,
    required this.selectedChartTab,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _chartTabItem(
              context,
              ref,
              l10n.buyChart,
              selectedChartTab == 0,
              isDark,
              0,
            ),
            SizedBox(width: 24.w),
            _chartTabItem(
              context,
              ref,
              l10n.sellChart,
              selectedChartTab == 1,
              isDark,
              1,
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Container(
          constraints: BoxConstraints(maxHeight: 320.h, minHeight: 260.h),
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: BorderRadius.circular(24.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: BuyGoldChart(data: data, isBuyChart: selectedChartTab == 0),
        ),
      ],
    );
  }

  Widget _chartTabItem(
    BuildContext context,
    WidgetRef ref,
    String title,
    bool isSelected,
    bool isDark,
    int index,
  ) {
    return GestureDetector(
      onTap: () =>
          ref.read(buyGoldViewModelProvider.notifier).setChartTab(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected
                  ? AppColors.primary
                  : (isDark ? Colors.white60 : Colors.grey),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: EdgeInsets.only(top: 6.h),
            height: 4.h,
            width: isSelected ? 48.w : 0,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
        ],
      ),
    );
  }
}

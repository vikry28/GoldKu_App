import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../viewmodels/buy_gold_viewmodel.dart';

class BuyGoldTypeSelector extends ConsumerWidget {
  final bool isDark;
  final bool isBuy;

  const BuyGoldTypeSelector({
    super.key,
    required this.isDark,
    required this.isBuy,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: EdgeInsets.all(6.w),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Expanded(child: _toggleItem(context, ref, l10n.buy, isBuy, 0)),
          Expanded(child: _toggleItem(context, ref, l10n.sell, !isBuy, 1)),
        ],
      ),
    );
  }

  Widget _toggleItem(
    BuildContext context,
    WidgetRef ref,
    String label,
    bool isSelected,
    int index,
  ) {
    return GestureDetector(
      onTap: () =>
          ref.read(buyGoldViewModelProvider.notifier).setChartTab(index),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : (isDark ? Colors.white38 : Colors.grey[600]),
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
            ),
          ),
        ),
      ),
    );
  }
}

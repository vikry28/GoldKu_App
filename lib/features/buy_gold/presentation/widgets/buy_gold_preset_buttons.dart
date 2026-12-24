import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../viewmodels/buy_gold_viewmodel.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';

class BuyGoldPresetButtons extends ConsumerWidget {
  final bool isDark;
  final bool isInRupiah;
  final String currentAmount;

  const BuyGoldPresetButtons({
    super.key,
    required this.isDark,
    required this.isInRupiah,
    required this.currentAmount,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!isInRupiah) return const SizedBox.shrink();

    final currencyCode = ref.watch(accountViewModelProvider).currency;
    final isIDR = currencyCode == 'IDR';

    final List<double> numericValues = isIDR
        ? [5000, 15000, 50000, 100000, 1000000]
        : [5, 10, 50, 100, 500];

    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: List.generate(numericValues.length, (index) {
        final val = numericValues[index];

        String label;
        if (isIDR) {
          if (val >= 1000000) {
            label = '${(val / 1000000).toStringAsFixed(0)}jt';
          } else if (val >= 1000) {
            label = '${(val / 1000).toStringAsFixed(0)}rb';
          } else {
            label = val.toStringAsFixed(0);
          }
        } else {
          label = NumberFormat.simpleCurrency(
            name: currencyCode,
            decimalDigits: 0,
          ).format(val);
        }

        final rawValue = isIDR ? val.round().toString() : val.toString();
        final isSelected = currentAmount == rawValue;

        return GestureDetector(
          onTap: () =>
              ref.read(buyGoldViewModelProvider.notifier).setAmount(rawValue),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: isSelected
                    ? AppColors.primary
                    : (isDark ? Colors.white24 : Colors.grey[300]!),
                width: 1.5,
              ),
            ),
            child: Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected
                    ? AppColors.primary
                    : (isDark ? Colors.white60 : Colors.grey[600]),
              ),
            ),
          ),
        );
      }),
    );
  }
}

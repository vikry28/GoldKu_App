import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/localization/l10n/app_localizations.dart';
import '../viewmodels/buy_gold_viewmodel.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';

class BuyGoldUnitToggle extends ConsumerWidget {
  final bool isDark;
  final bool isInRupiah;

  const BuyGoldUnitToggle({
    super.key,
    required this.isDark,
    required this.isInRupiah,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currency = ref.watch(accountViewModelProvider).currency;

    return Container(
      height: 52.h,
      decoration: BoxDecoration(
        color: isDark ? Colors.black26 : const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Row(
        children: [
          _toggleItem(
            context,
            ref,
            l10n.inCurrency(currency),
            isInRupiah,
            isDark,
          ),
          _toggleItem(context, ref, l10n.inGram, !isInRupiah, isDark),
        ],
      ),
    );
  }

  Widget _toggleItem(
    BuildContext context,
    WidgetRef ref,
    String title,
    bool isSelected,
    bool isDark,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (!isSelected) {
            ref.read(buyGoldViewModelProvider.notifier).toggleUnit();
          }
        },
        child: Container(
          margin: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: isSelected
                ? (isDark ? AppColors.surfaceDark : Colors.white)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14.r),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected
                  ? (isDark ? Colors.white : Colors.black)
                  : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }
}

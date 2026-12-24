import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import 'buy_gold_unit_toggle.dart';
import 'buy_gold_input_section.dart';
import 'buy_gold_preset_buttons.dart';

class BuyGoldInputCard extends StatelessWidget {
  final bool isDark;
  final dynamic buyState;
  final double currentPrice;

  const BuyGoldInputCard({
    super.key,
    required this.isDark,
    required this.buyState,
    required this.currentPrice,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      duration: const Duration(milliseconds: 700),
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : Colors.white,
          borderRadius: BorderRadius.circular(30.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            BuyGoldUnitToggle(isDark: isDark, isInRupiah: buyState.isInRupiah),
            SizedBox(height: 24.h),
            BuyGoldInputSection(
              isDark: isDark,
              isInRupiah: buyState.isInRupiah,
              amount: buyState.amount,
              price: currentPrice,
            ),
            SizedBox(height: 20.h),
            BuyGoldPresetButtons(
              isDark: isDark,
              isInRupiah: buyState.isInRupiah,
              currentAmount: buyState.amount,
            ),
          ],
        ),
      ),
    );
  }
}

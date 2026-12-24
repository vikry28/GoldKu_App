import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/localization/l10n/app_localizations.dart';
import '../../viewmodels/buy_gold_viewmodel.dart';
import '../../../../account/presentation/viewmodels/account_view_model.dart';

class GoldUnitToggleDisplay extends ConsumerWidget {
  final bool isInRupiah;
  final bool isDark;

  const GoldUnitToggleDisplay({
    super.key,
    required this.isInRupiah,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currencyCode = ref.watch(accountViewModelProvider).currency;

    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          _buildToggleItem(ref, l10n.inGram, !isInRupiah),
          _buildToggleItem(ref, l10n.inCurrency(currencyCode), isInRupiah),
        ],
      ),
    );
  }

  Widget _buildToggleItem(WidgetRef ref, String label, bool isSelected) {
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
            color: isSelected ? const Color(0xFFF9C74F) : Colors.transparent,
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: const Color(0xFFF9C74F).withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.black : Colors.black45,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

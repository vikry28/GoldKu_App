import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import 'account_picker_item.dart';

class AccountCardThemePicker extends StatelessWidget {
  final int currentThemeIndex;
  final Function(int) onThemeSelected;

  const AccountCardThemePicker({
    super.key,
    required this.currentThemeIndex,
    required this.onThemeSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(100),
            ),
          ),
          SizedBox(height: 24.h),
          Text(l10n.selectCardTheme, style: AppTextStyles.heading3),
          SizedBox(height: 24.h),
          AccountPickerItem(
            title: l10n.themeDark,
            selected: currentThemeIndex == 0,
            onTap: () => onThemeSelected(0),
          ),
          AccountPickerItem(
            title: l10n.themeGold,
            selected: currentThemeIndex == 1,
            onTap: () => onThemeSelected(1),
          ),
          AccountPickerItem(
            title: l10n.themeBlue,
            selected: currentThemeIndex == 2,
            onTap: () => onThemeSelected(2),
          ),
          AccountPickerItem(
            title: l10n.themeMidnight,
            selected: currentThemeIndex == 3,
            onTap: () => onThemeSelected(3),
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}

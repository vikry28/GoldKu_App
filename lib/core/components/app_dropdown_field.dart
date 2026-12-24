import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../constants/app_colors.dart';

class AppDropdownField<T> extends StatelessWidget {
  final String title;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final String? hintText;
  final void Function(T?)? onChanged;
  final bool isRequired;
  final Widget? icon;
  final bool isDark;
  final String? Function(T?)? validator;

  const AppDropdownField({
    super.key,
    required this.title,
    required this.items,
    this.value,
    this.hintText,
    this.onChanged,
    this.isRequired = false,
    this.icon,
    required this.isDark,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<T>(
      validator: validator,
      initialValue: value,
      builder: (FormFieldState<T> state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title.isNotEmpty) ...[
              Row(
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                  ),
                  if (isRequired)
                    Text(
                      ' *',
                      style: TextStyle(
                        color: AppColors.error,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 8.h),
            ],
            Container(
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.05)
                    : Colors.white.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: state.hasError
                      ? AppColors.error
                      : isDark
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.grey.withValues(alpha: 0.2),
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: DropdownButtonHideUnderline(
                child: DropdownButtonFormField<T>(
                  initialValue: value,
                  items: items,
                  onChanged: (newValue) {
                    state.didChange(newValue);
                    onChanged?.call(newValue);
                  },
                  dropdownColor: isDark ? AppColors.surfaceDark : Colors.white,
                  style: TextStyle(
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimary,
                    fontSize: 16,
                  ),
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedArrowDown01,
                    color: isDark ? Colors.white60 : Colors.black54,
                    size: 20.sp,
                  ),
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: TextStyle(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondary,
                      fontSize: 16,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 16.h),
                    isDense: true,
                    icon: icon,
                  ),
                ),
              ),
            ),
            if (state.hasError)
              Padding(
                padding: EdgeInsets.only(top: 6.h, left: 4.w),
                child: Text(
                  state.errorText!,
                  style: TextStyle(color: AppColors.error, fontSize: 12.sp),
                ),
              ),
          ],
        );
      },
    );
  }
}

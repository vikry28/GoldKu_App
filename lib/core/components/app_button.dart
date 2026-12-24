import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../theme/app_text_styles.dart';

enum AppButtonVariant { primary, outline, secondary, danger }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final List<Color>? gradientColors;
  final Color? textColor;
  final double? width;
  final double? height;
  final IconData? icon;
  final Color? iconColor;
  final AppButtonVariant variant;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.gradientColors,
    this.textColor,
    this.width,
    this.height,
    this.icon,
    this.iconColor,
    this.variant = AppButtonVariant.primary,
  });

  @override
  Widget build(BuildContext context) {
    final bool isOutline = variant == AppButtonVariant.outline;
    final bool isSecondary = variant == AppButtonVariant.secondary;
    final bool isDanger = variant == AppButtonVariant.danger;

    Color effectiveTextColor =
        textColor ??
        (isOutline
            ? AppColors.primary
            : (isSecondary ? AppColors.textPrimary : Colors.black));
    if (isDanger) effectiveTextColor = Colors.white;

    Decoration decoration;
    if (isOutline) {
      decoration = BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.primary, width: 2),
      );
    } else if (isSecondary) {
      decoration = BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: Colors.grey[200],
      );
    } else if (isDanger) {
      decoration = BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: AppColors.error,
        boxShadow: [
          BoxShadow(
            color: AppColors.error.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      );
    } else {
      final List<Color> colors =
          gradientColors ?? const [AppColors.primary, Color(0xFFD4AF37)];
      decoration = BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        gradient: LinearGradient(colors: colors),
        boxShadow: [
          BoxShadow(
            color: colors.first.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      );
    }

    return Container(
      width: width ?? double.infinity,
      height: height ?? 51.h,
      decoration: decoration,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: 20.h,
                width: 20.h,
                child: CircularProgressIndicator(
                  color: effectiveTextColor,
                  strokeWidth: 2,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(
                      icon,
                      color: iconColor ?? effectiveTextColor,
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                  ],
                  Text(
                    text,
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: effectiveTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../constants/app_assets.dart';
import '../theme/app_text_styles.dart';

class AppCustomBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showBackButton;
  final bool isDark;
  final double? customHeight;
  final VoidCallback? onBack;

  const AppCustomBar({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.actions,
    this.showBackButton = false,
    required this.isDark,
    this.customHeight,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    final totalHeight = preferredSize.height + topPadding;

    return Container(
      height: totalHeight,
      decoration: BoxDecoration(
        image: !isDark
            ? const DecorationImage(
                image: AssetImage(AppAssets.cardBackgroundAtas),
                fit: BoxFit.cover,
              )
            : null,
        color: isDark ? const Color(0xFF1A1A1A) : null,
      ),
      child: Stack(
        children: [
          // 1. Title/Middle Part (Centered)
          Positioned.fill(
            top: topPadding,
            child: Center(
              child:
                  titleWidget ??
                  (title != null
                      ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: 70.w),
                          child: Text(
                            title!,
                            style: AppTextStyles.heading3.copyWith(
                              color: isDark ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w800,
                              fontSize: 18.sp,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        )
                      : const SizedBox()),
            ),
          ),

          // 2. Leading (Back Button or Custom Widget)
          Positioned(
            left: 20.w,
            top: topPadding,
            bottom: 0,
            child: Center(
              child:
                  leading ??
                  (showBackButton
                      ? _buildCircleButton(
                          context: context,
                          icon: HugeIcons.strokeRoundedArrowLeft01,
                          onPressed:
                              onBack ?? () => Navigator.of(context).pop(),
                          isDark: isDark,
                        )
                      : const SizedBox()),
            ),
          ),

          // 3. Actions (Trailing)
          if (actions != null)
            Positioned(
              right: 20.w,
              top: topPadding,
              bottom: 0,
              child: Row(mainAxisSize: MainAxisSize.min, children: actions!),
            ),
        ],
      ),
    );
  }

  Widget _buildCircleButton({
    required BuildContext context,
    required dynamic icon,
    required VoidCallback onPressed,
    required bool isDark,
  }) {
    return Container(
      width: 40.w,
      height: 40.w,
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.white,
        shape: BoxShape.circle,
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: icon is IconData
            ? Icon(
                icon,
                color: isDark ? Colors.white : Colors.black,
                size: 20.sp,
              )
            : HugeIcon(
                icon: icon,
                color: isDark ? Colors.white : Colors.black,
                size: 20.sp,
              ),
        onPressed: onPressed,
      ),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(customHeight ?? (kToolbarHeight + 7.h));
}

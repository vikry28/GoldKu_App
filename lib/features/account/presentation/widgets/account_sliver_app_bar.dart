import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_colors.dart';

class AccountSliverAppBar extends StatelessWidget {
  final bool isDark;
  final String title;

  const AccountSliverAppBar({
    super.key,
    required this.isDark,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 0,
      floating: true,
      pinned: true,
      elevation: 0,
      centerTitle: true,
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      title: Text(
        title,
        style: AppTextStyles.heading2.copyWith(
          color: isDark ? Colors.white : Colors.black,
          fontSize: 18.sp,
        ),
      ),
    );
  }
}

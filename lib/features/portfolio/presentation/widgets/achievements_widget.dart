import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';

class AchievementsWidget extends StatelessWidget {
  final List<AchievementBadge> achievements;
  final bool isDark;

  const AchievementsWidget({
    super.key,
    required this.achievements,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    if (achievements.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.achievements,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 100.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: achievements.length,
            itemBuilder: (context, index) {
              final badge = achievements[index];
              return Container(
                width: 140.w,
                margin: EdgeInsets.only(right: 12.w),
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.surfaceDark : Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  border: badge.isUnlocked
                      ? Border.all(
                          color: const Color(0xFFC5A352).withValues(alpha: 0.3),
                          width: 1,
                        )
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: badge.isUnlocked
                            ? const Color(0xFFC5A352).withValues(alpha: 0.1)
                            : Colors.grey.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: HugeIcon(
                        icon: badge.icon == 'medal'
                            ? HugeIcons.strokeRoundedChampion
                            : HugeIcons.strokeRoundedClock01,
                        color: badge.isUnlocked
                            ? const Color(0xFFC5A352)
                            : Colors.grey,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      badge.title,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: badge.isUnlocked
                            ? (isDark ? Colors.white : Colors.black)
                            : Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

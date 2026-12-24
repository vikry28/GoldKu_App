import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../domain/entities/education_article.dart';
import 'education_category_filter.dart';

class EducationHeaderDelegate extends SliverPersistentHeaderDelegate {
  final bool isDark;
  final AppLocalizations l10n;
  final TextEditingController searchController;
  final EducationCategory selectedCategory;
  final Function(EducationCategory) onCategorySelected;
  final Function(String) onSearch;

  EducationHeaderDelegate({
    required this.isDark,
    required this.l10n,
    required this.searchController,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onSearch,
  });

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: isDark ? AppColors.backgroundDark : AppColors.background,
      child: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 16.h),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                    borderRadius: BorderRadius.circular(30.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: searchController,
                    onChanged: onSearch,
                    textAlignVertical: TextAlignVertical.center,
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 14.sp,
                    ),
                    decoration: InputDecoration(
                      hintText: l10n.educationSearchHint,
                      isDense: true,
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 14.sp,
                      ),
                      border: InputBorder.none,
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          HugeIcon(
                            icon: HugeIcons.strokeRoundedSearch01,
                            color: const Color(0xFFC5A352),
                            size: 20.sp,
                          ),
                          SizedBox(width: 12.w),
                        ],
                      ),
                      prefixIconConstraints: BoxConstraints(
                        minHeight: 48.h,
                        minWidth: 32.w,
                      ),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 1,
                            height: 20.h,
                            color: Colors.grey[200],
                          ),
                          SizedBox(width: 4.w),
                          Padding(
                            padding: EdgeInsets.all(12.w),
                            child: HugeIcon(
                              icon: HugeIcons.strokeRoundedFilter,
                              color: Colors.grey[400]!,
                              size: 18.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              EducationCategoryFilter(
                selectedCategory: selectedCategory,
                onCategorySelected: onCategorySelected,
                isDark: isDark,
              ),
              SizedBox(height: 8.h),
            ],
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 165.h;

  @override
  double get minExtent => 165.h;

  @override
  bool shouldRebuild(covariant EducationHeaderDelegate oldDelegate) {
    return oldDelegate.isDark != isDark ||
        oldDelegate.selectedCategory != selectedCategory;
  }
}

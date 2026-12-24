import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../domain/entities/education_article.dart';
import '../../../../core/localization/l10n/app_localizations.dart';

class EducationCategoryFilter extends StatelessWidget {
  final EducationCategory selectedCategory;
  final Function(EducationCategory) onCategorySelected;
  final bool isDark;

  const EducationCategoryFilter({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        children: EducationCategory.values.map((category) {
          final isSelected = category == selectedCategory;
          return Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: GestureDetector(
              onTap: () => onCategorySelected(category),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? (isDark ? Colors.white : const Color(0xFF0F172A))
                      : (isDark ? const Color(0xFF1E1E1E) : Colors.white),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: isSelected
                        ? (isDark ? Colors.white : const Color(0xFF0F172A))
                        : (isDark ? Colors.white12 : Colors.grey[200]!),
                  ),
                ),
                child: Row(
                  children: [
                    if (category == EducationCategory.all) ...[
                      HugeIcon(
                        icon: HugeIcons.strokeRoundedCircle,
                        color: isSelected
                            ? (isDark ? Colors.black : Colors.white)
                            : (isDark ? Colors.white70 : Colors.black87),
                        size: 16.sp,
                      ),
                      SizedBox(width: 8.w),
                    ],
                    Text(
                      _getCategoryName(context, category),
                      style: GoogleFonts.outfit(
                        color: isSelected
                            ? (isDark ? Colors.black : Colors.white)
                            : (isDark ? Colors.white70 : Colors.black54),
                        fontSize: 13.sp,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _getCategoryName(BuildContext context, EducationCategory category) {
    final l10n = AppLocalizations.of(context)!;
    switch (category) {
      case EducationCategory.all:
        return l10n.all;
      case EducationCategory.basics:
        return l10n.basics;
      case EducationCategory.analysis:
        return l10n.analysis;
      case EducationCategory.strategies:
        return l10n.strategies;
      case EducationCategory.news:
        return l10n.news;
      case EducationCategory.tips:
        return l10n.tips;
    }
  }
}

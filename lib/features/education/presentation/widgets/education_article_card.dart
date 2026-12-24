import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goldku_app/core/components/app_image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../domain/entities/education_article.dart';

class EducationArticleCard extends StatelessWidget {
  final EducationArticle article;
  final bool isDark;
  final VoidCallback? onTap;

  const EducationArticleCard({
    super.key,
    required this.article,
    required this.isDark,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: AppImage(
                    imageUrl: article.imageUrl,
                    width: 90.w,
                    height: 90.w,
                    fit: BoxFit.cover,
                  ),
                ),
                if (article.rank != null)
                  Positioned(
                    top: 8.h,
                    left: 8.w,
                    child: Container(
                      width: 24.w,
                      height: 24.w,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          article.rank.toString(),
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(
                            article.category,
                          ).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          _getCategoryName(article.category).toUpperCase(),
                          style: GoogleFonts.outfit(
                            color: _getCategoryColor(article.category),
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        l10n.readingTime(article.readingTimeMinutes.toString()),
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    article.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      color: isDark ? Colors.white : const Color(0xFF1F2937),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(
                        Icons.visibility_outlined,
                        size: 14.sp,
                        color: const Color(0xFFC5A352),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        l10n.readersCount(_formatReaders(article.readersCount)),
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatReaders(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }

  Color _getCategoryColor(EducationCategory category) {
    switch (category) {
      case EducationCategory.analysis:
        return Colors.blue;
      case EducationCategory.tips:
        return Colors.red;
      case EducationCategory.strategies:
        return Colors.green;
      default:
        return const Color(0xFFC5A352);
    }
  }

  String _getCategoryName(EducationCategory category) {
    switch (category) {
      case EducationCategory.basics:
        return 'Basics';
      case EducationCategory.analysis:
        return 'Analisa';
      case EducationCategory.strategies:
        return 'Strategi';
      case EducationCategory.news:
        return 'Berita';
      case EducationCategory.tips:
        return 'Tips Aman';
      default:
        return 'Artikel';
    }
  }
}

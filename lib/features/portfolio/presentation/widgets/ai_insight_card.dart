import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../domain/entities/ai_insight.dart';

class AiInsightCard extends StatelessWidget {
  final AiInsight insight;
  final bool isDark;

  const AiInsightCard({super.key, required this.insight, required this.isDark});

  @override
  Widget build(BuildContext context) {
    Color getStatusColor() {
      switch (insight.recommendation) {
        case 'Strong Buy':
        case 'Buy':
          return Colors.green;
        case 'Sell':
          return Colors.red;
        default:
          return Colors.orange;
      }
    }

    final statusColor = getStatusColor();

    return FadeInUp(
      child: Container(
        margin: EdgeInsets.only(bottom: 24.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          gradient: LinearGradient(
            colors: isDark
                ? [
                    const Color(0xFF1A237E), // Deep Blue
                    const Color(0xFF3949AB),
                  ]
                : [const Color(0xFFE8EAF6), const Color(0xFFC5CAE9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: statusColor.withValues(alpha: 0.2),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: 0,
              top: 0,
              child: Opacity(
                opacity: 0.1,
                child: hugeIcon(
                  HugeIcons.strokeRoundedArtificialIntelligence04,
                  color: isDark ? Colors.white : Colors.black,
                  size: 150.sp,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: hugeIcon(
                          HugeIcons.strokeRoundedArtificialIntelligence01,
                          color: isDark ? Colors.white : Colors.indigo,
                          size: 20.sp,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        'AI Smart Advisor',
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.indigo[900],
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          insight.recommendation.toUpperCase(),
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    insight.reasoning,
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black87,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      _buildMiniStat(
                        'Confidence',
                        '${(insight.confidenceScore * 100).toInt()}%',
                        isDark,
                      ),
                      SizedBox(width: 24.w),
                      _buildMiniStat('Trend', insight.trendAnalysis, isDark),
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

  Widget _buildMiniStat(String label, String value, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isDark ? Colors.white60 : Colors.black45,
            fontSize: 11.sp,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 14.sp,
          ),
        ),
      ],
    );
  }

  // Helper to fix HugeIcon usage if needed or just use HugeIcon directly
  // ignore: strict_top_level_inference
  Widget hugeIcon(icon, {required Color color, required double size}) {
    return HugeIcon(icon: icon, color: color, size: size);
  }
}

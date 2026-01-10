import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_custom_bar.dart';

class AboutUsView extends ConsumerWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.aboutUs,
        isDark: isDark,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            SizedBox(height: 40.h),
            Container(
              width: 120.w,
              height: 120.w,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(30.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Center(
                child: Image.asset(
                  'assets/icons/app_logo.png',
                  width: 80.w,
                  height: 80.w,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'GoldKu',
              style: AppTextStyles.heading2.copyWith(
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            Text(
              '${l10n.version} 1.0.0',
              style: AppTextStyles.bodySmall.copyWith(
                color: isDark ? Colors.white60 : Colors.black54,
              ),
            ),
            SizedBox(height: 48.h),
            Text(
              l10n.aboutUsDesc,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark ? Colors.white70 : Colors.black87,
                height: 1.6,
              ),
            ),
            SizedBox(height: 48.h),
            _buildInfoRow(
              HugeIcons.strokeRoundedShield01,
              l10n.regulatedByBappebti,
              isDark,
            ),
            SizedBox(height: 16.h),
            _buildInfoRow(
              HugeIcons.strokeRoundedClock01,
              l10n.realtimeMonitoring,
              isDark,
            ),
            SizedBox(height: 16.h),
            _buildInfoRow(
              HugeIcons.strokeRoundedBitcoinTransaction,
              l10n.safeFastTransactions,
              isDark,
            ),
            SizedBox(height: 60.h),
            Text(
              l10n.allRightsReserved,
              style: AppTextStyles.bodySmall.copyWith(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(dynamic icon, String text, bool isDark) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: HugeIcon(icon: icon, color: AppColors.primary, size: 20.sp),
        ),
        SizedBox(width: 16.w),
        Text(
          text,
          style: AppTextStyles.bodyMedium.copyWith(
            color: isDark ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

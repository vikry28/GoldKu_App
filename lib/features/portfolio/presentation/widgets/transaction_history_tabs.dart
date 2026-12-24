import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';

class TransactionHistoryTabs extends StatelessWidget {
  final TabController controller;
  final bool isDark;
  final AppLocalizations l10n;

  const TransactionHistoryTabs({
    super.key,
    required this.controller,
    required this.isDark,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TabBar(
        controller: controller,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerColor: Colors.transparent,
        padding: EdgeInsets.all(4.w),
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: const Color(0xFFC5A352),
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFC5A352).withValues(alpha: 0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        labelColor: Colors.white,
        unselectedLabelColor: isDark ? Colors.white38 : Colors.grey[600],
        labelPadding: EdgeInsets.symmetric(horizontal: 16.w),
        labelStyle: AppTextStyles.bodySmall.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: 12.sp,
        ),
        unselectedLabelStyle: AppTextStyles.bodySmall.copyWith(
          fontWeight: FontWeight.w500,
          fontSize: 12.sp,
        ),
        tabs: [
          Tab(text: l10n.all),
          Tab(text: l10n.buy),
          Tab(text: l10n.sell),
          Tab(text: l10n.topUp),
          Tab(text: l10n.withdrawal),
        ],
      ),
    );
  }
}

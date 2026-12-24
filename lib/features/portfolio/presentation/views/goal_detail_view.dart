import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goldku_app/core/components/app_confirm_dialog.dart';
import 'package:goldku_app/core/components/app_toast.dart';
import 'package:goldku_app/core/components/app_custom_bar.dart';
import 'package:goldku_app/features/portfolio/presentation/viewmodels/goals_viewmodel.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';
import 'package:intl/intl.dart';

class GoalDetailView extends ConsumerWidget {
  final GoldGoal goal;

  const GoalDetailView({super.key, required this.goal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final daysRemaining = goal.targetDate?.difference(DateTime.now()).inDays;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: goal.title,
        showBackButton: true,
        actions: [
          IconButton(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedEdit02,
              color: isDark ? Colors.white : Colors.black,
              size: 20.sp,
            ),
            onPressed: () => context.pushNamed('edit-goal', extra: goal),
          ),
        ],
        isDark: isDark,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [const Color(0xFF1E1E1E), const Color(0xFF2C2C2C)]
                      : [const Color(0xFFC5A352), const Color(0xFFD4AF37)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(30.r),
                boxShadow: [
                  BoxShadow(
                    color: (isDark ? Colors.black : const Color(0xFFC5A352))
                        .withValues(alpha: 0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  HugeIcon(
                    icon: HugeIcons.strokeRoundedTarget02,
                    color: isDark ? const Color(0xFFC5A352) : Colors.white,
                    size: 48.sp,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    '${(goal.progress * 100).toInt()}%',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    goal.category,
                    style: TextStyle(
                      color: isDark ? Colors.grey : Colors.white70,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10.r),
                    child: LinearProgressIndicator(
                      value: goal.progress,
                      minHeight: 10.h,
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        isDark ? const Color(0xFFC5A352) : Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildMiniStat(
                        label: l10n.current,
                        value: CurrencyFormatter.toGram(goal.currentGram),
                        isDark: isDark,
                        reverse: true,
                      ),
                      _buildMiniStat(
                        label: l10n.target,
                        value: CurrencyFormatter.toGram(goal.targetGram),
                        isDark: isDark,
                        reverse: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 32.h),

            // Details Section
            Text(
              "Informasi Target",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 16.h),
            _buildInfoTile(
              icon: HugeIcons.strokeRoundedNote01,
              title: "Deskripsi",
              subtitle: goal.description ?? "Tidak ada deskripsi",
              isDark: isDark,
            ),
            _buildInfoTile(
              icon: HugeIcons.strokeRoundedCalendar03,
              title: "Tenggat Waktu",
              subtitle: goal.targetDate != null
                  ? DateFormat('dd MMMM yyyy').format(goal.targetDate!)
                  : "Tidak ditentukan",
              isDark: isDark,
            ),
            if (daysRemaining != null)
              _buildInfoTile(
                icon: HugeIcons.strokeRoundedClock01,
                title: l10n.language == 'id' ? "Sisa Waktu" : "Time Remaining",
                subtitle: daysRemaining > 0
                    ? (l10n.language == 'id'
                          ? "$daysRemaining Hari lagi"
                          : "$daysRemaining Days left")
                    : (l10n.language == 'id'
                          ? "Target telah mencapai batas waktu"
                          : "Goal has reached deadline"),
                isDark: isDark,
              ),

            SizedBox(height: 40.h),

            // Action Buttons
            SizedBox(
              width: double.infinity,
              height: 56.h,
              child: ElevatedButton(
                onPressed: () => context.pushNamed('buy-gold'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC5A352),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  l10n.buyGold,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            SizedBox(
              width: double.infinity,
              height: 56.h,
              child: OutlinedButton(
                onPressed: () {
                  AppConfirmDialog.show(
                    context,
                    title: l10n.deleteGoal,
                    message: l10n.deleteGoalConfirm,
                    confirmText: l10n.deleteAccounts,
                    cancelText: l10n.cancel,
                    isDangerous: true,
                    onConfirm: () async {
                      await ref
                          .read(goalsViewModelProvider.notifier)
                          .deleteGoal(goal.id);
                      if (context.mounted) {
                        context.pop(); // Go back to portfolio
                        AppToast.show(
                          context,
                          l10n.goalDeleted,
                          isSuccess: true,
                        );
                      }
                    },
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.redAccent),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
                child: Text(
                  l10n.deleteGoal,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniStat({
    required String label,
    required String value,
    required bool isDark,
    bool reverse = false,
  }) {
    final textColor = reverse
        ? Colors.white
        : (isDark ? Colors.white : Colors.black);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: reverse ? Colors.white70 : Colors.grey,
            fontSize: 12.sp,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: textColor,
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoTile({
    required dynamic icon,
    required String title,
    required String subtitle,
    required bool isDark,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.grey.shade100,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: const Color(0xFFC5A352).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: HugeIcon(
              icon: icon,
              color: const Color(0xFFC5A352),
              size: 20.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

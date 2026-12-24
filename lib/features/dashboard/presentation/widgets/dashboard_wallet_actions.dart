import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/localization/l10n/app_localizations.dart';

class DashboardWalletActions extends ConsumerWidget {
  const DashboardWalletActions({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildWalletAction(
          context,
          icon: HugeIcons.strokeRoundedAdd01,
          label: l10n.topUp,
          color: const Color(0xFF1976D2),
          onTap: () => context.push('/wallet/top-up'),
          isDark: isDark,
        ),
        _buildWalletAction(
          context,
          icon: HugeIcons.strokeRoundedArrowUpRight01,
          label: l10n.withdrawal,
          color: const Color(0xFFD32F2F),
          onTap: () => context.push('/wallet/withdraw'),
          isDark: isDark,
        ),
        _buildWalletAction(
          context,
          icon: HugeIcons.strokeRoundedExchange01,
          label: l10n.transfer,
          color: const Color(0xFF6200EE),
          onTap: () => context.push('/wallet/transfer'),
          isDark: isDark,
        ),
        _buildWalletAction(
          context,
          icon: HugeIcons.strokeRoundedQrCode01,
          label: l10n.scanPay,
          color: const Color(0xFFF9A825),
          onTap: () => context.push('/scan'),
          isDark: isDark,
        ),
      ],
    );
  }

  Widget _buildWalletAction(
    BuildContext context, {
    required dynamic icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: isDark
                  ? color.withValues(alpha: 0.1)
                  : color.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(18.r),
              border: Border.all(color: color.withValues(alpha: 0.2), width: 1),
            ),
            child: HugeIcon(icon: icon, color: color, size: 22.sp),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              color: isDark ? Colors.white70 : Colors.black87,
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../viewmodels/transaction_history_viewmodel.dart';

class TransactionHistorySearchBar extends ConsumerWidget {
  final TextEditingController controller;
  final bool isDark;
  final VoidCallback onFilterTap;

  const TransactionHistorySearchBar({
    super.key,
    required this.controller,
    required this.isDark,
    required this.onFilterTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final historyState = ref.watch(transactionHistoryViewModelProvider);
    final hasDateFilter =
        historyState.value?.startDate != null ||
        historyState.value?.endDate != null;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(30.r),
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
          HugeIcon(
            icon: HugeIcons.strokeRoundedSearch01,
            color: const Color(0xFFC5A352),
            size: 20.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: (value) => ref
                  .read(transactionHistoryViewModelProvider.notifier)
                  .setSearchQuery(value),
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark ? Colors.white : Colors.black87,
              ),
              decoration: InputDecoration(
                hintText: l10n.searchHistory,
                hintStyle: AppTextStyles.bodySmall.copyWith(
                  color: isDark ? Colors.white38 : Colors.grey[400],
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (controller.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                controller.clear();
                ref
                    .read(transactionHistoryViewModelProvider.notifier)
                    .setSearchQuery('');
              },
              child: Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Icon(
                  Icons.close_rounded,
                  size: 18.sp,
                  color: Colors.grey[400],
                ),
              ),
            ),
          if (hasDateFilter)
            GestureDetector(
              onTap: () => ref
                  .read(transactionHistoryViewModelProvider.notifier)
                  .setDateRange(null, null),
              child: Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Icon(
                  Icons.calendar_today_outlined,
                  size: 16.sp,
                  color: const Color(0xFFC5A352),
                ),
              ),
            ),
          Container(
            width: 1,
            height: 20.h,
            color: isDark ? Colors.grey[800] : Colors.grey[200],
            margin: EdgeInsets.only(right: 12.w),
          ),
          GestureDetector(
            onTap: onFilterTap,
            child: HugeIcon(
              icon: HugeIcons.strokeRoundedFilter,
              color: hasDateFilter
                  ? const Color(0xFFC5A352)
                  : (isDark ? Colors.grey[400]! : Colors.grey[400]!),
              size: 20.sp,
            ),
          ),
        ],
      ),
    );
  }
}

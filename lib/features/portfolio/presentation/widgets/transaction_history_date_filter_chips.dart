import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../viewmodels/transaction_history_viewmodel.dart';

class TransactionHistoryDateFilterChips extends ConsumerWidget {
  const TransactionHistoryDateFilterChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(transactionHistoryViewModelProvider);
    final startDate = historyAsync.value?.startDate;
    final endDate = historyAsync.value?.endDate;

    if (startDate == null || endDate == null) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: const Color(0xFFC5A352).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: const Color(0xFFC5A352).withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.date_range_rounded,
              size: 16.sp,
              color: const Color(0xFFC5A352),
            ),
            SizedBox(width: 8.w),
            Text(
              '${DateFormat('dd MMM').format(startDate)} - ${DateFormat('dd MMM').format(endDate)}',
              style: AppTextStyles.bodySmall.copyWith(
                color: const Color(0xFFC5A352),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8.w),
            GestureDetector(
              onTap: () => ref
                  .read(transactionHistoryViewModelProvider.notifier)
                  .setDateRange(null, null),
              child: Icon(
                Icons.close_rounded,
                size: 16.sp,
                color: const Color(0xFFC5A352),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

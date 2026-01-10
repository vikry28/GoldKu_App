import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../viewmodels/transaction_history_viewmodel.dart';
import 'transaction_history_card.dart';

class TransactionHistoryList extends ConsumerWidget {
  final bool isDark;

  const TransactionHistoryList({super.key, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyState = ref.watch(transactionHistoryViewModelProvider);
    final currencyCode = ref.watch(accountViewModelProvider).currency;
    final l10n = AppLocalizations.of(context)!;

    if (historyState.isLoading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (historyState.activities.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.history_rounded,
                size: 64.sp,
                color: Colors.grey.withValues(alpha: 0.3),
              ),
              SizedBox(height: 16.h),
              Text(
                l10n.noTransactions,
                style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    final grouped = ref.watch(groupedTransactionHistoryProvider(l10n));
    final keys = grouped.keys.toList();

    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final date = keys[index];
          final activities = grouped[date]!;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: Text(
                  date,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: const Color(0xFFC5A352),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
              ...activities.map(
                (activity) => TransactionHistoryCard(
                  activity: activity,
                  isDark: isDark,
                  currencyCode: currencyCode,
                ),
              ),
            ],
          );
        }, childCount: keys.length),
      ),
    );
  }
}

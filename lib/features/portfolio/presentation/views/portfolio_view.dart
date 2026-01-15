import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../state/transaction_state.dart';
import '../viewmodels/portfolio_viewmodel.dart';
import '../viewmodels/portfolio_ai_viewmodel.dart';
import '../widgets/portfolio_summary_card.dart';
import '../widgets/portfolio_stats_area.dart';
import '../widgets/ai_insight_card.dart';
import '../widgets/transaction_history_card.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';

class PortfolioView extends ConsumerWidget {
  const PortfolioView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = ref.watch(portfolioViewModelProvider);
    final l10n = AppLocalizations.of(context)!;
    final currencyCode = ref.watch(accountViewModelProvider).currency;

    final data = state.investment;

    ref.listen(portfolioViewModelProvider, (prev, next) {
      if (next.error != null && !next.isLoading) {
        AppToast.show(context, l10n.errorTitle, isError: true);
      }
    });

    final aiInsight = ref.watch(
      portfolioAiViewModelProvider(
        currentPrice: data.currentGoldPrice,
        avgBuyPrice: data.averageBuyPrice,
        totalGrams: data.totalGoldGram,
      ),
    );

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : const Color(0xFFFDFCF7),
      appBar: AppCustomBar(
        title: l10n.myPortfolio,
        isDark: isDark,
        showBackButton: false,
        actions: [
          IconButton(
            icon: Icon(
              Icons.more_horiz,
              color: isDark ? Colors.white : Colors.black,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () =>
            ref.read(portfolioViewModelProvider.notifier).refresh(),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PortfolioSummaryCard(
                totalValue: data.currentInvestmentValue,
                profitValue: data.totalProfitLoss,
                profitPercent: data.profitPercentage,
                goldValue: data.totalGoldGram * data.sellPrice,
                cashValue: 0,
                isDark: isDark,
                currencyCode: currencyCode,
                sourceCurrency: data.currency,
              ),

              SizedBox(height: 32.h),

              PortfolioStatsArea(
                totalGrams: data.totalGoldGram,
                avgPrice: data.averageBuyPrice,
                potentialProfit: data.totalProfitLoss,
                potentialProfitPercent: data.profitPercentage,
                isDark: isDark,
                currencyCode: currencyCode,
                sourceCurrency: data.currency,
              ),

              SizedBox(height: 32.h),

              aiInsight.when(
                data: (insight) =>
                    AiInsightCard(insight: insight, isDark: isDark),
                loading: () => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 2,
                    ),
                  ),
                ),
                error: (_, _) => const SizedBox(),
              ),

              SizedBox(height: 32.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      l10n.transactionHistory,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  PopupMenuButton<TransactionFilter>(
                    icon: HugeIcon(
                      icon: HugeIcons.strokeRoundedFilterHorizontal,
                      color: const Color(0xFFC5A352),
                      size: 24.sp,
                    ),
                    onSelected: (filter) => ref
                        .read(portfolioViewModelProvider.notifier)
                        .setFilter(filter),
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: TransactionFilter.all,
                        child: Text('All'),
                      ),
                      const PopupMenuItem(
                        value: TransactionFilter.buy,
                        child: Text('Buy'),
                      ),
                      const PopupMenuItem(
                        value: TransactionFilter.sell,
                        child: Text('Sell'),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              if (state.filteredActivities.isEmpty)
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(40.h),
                    child: Text(
                      l10n.noTransactions,
                      style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                    ),
                  ),
                )
              else
                ...state.filteredActivities
                    .take(3)
                    .map(
                      (a) => TransactionHistoryCard(
                        activity: a,
                        isDark: isDark,
                        currencyCode: currencyCode,
                      ),
                    ),

              SizedBox(height: 24.h),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    side: const BorderSide(color: Color(0xFFFDE8C3)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    backgroundColor: isDark
                        ? Colors.transparent
                        : const Color(0xFFFEF9EF),
                  ),
                  onPressed: () => context.push('/transaction-history'),
                  child: Text(
                    l10n.viewAllTransactions,
                    style: TextStyle(
                      color: const Color(0xFFC5A352),
                      fontWeight: FontWeight.w800,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
    );
  }
}

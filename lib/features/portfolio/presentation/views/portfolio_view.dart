import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/export_report_sheet.dart';
import '../state/transaction_state.dart';
import '../viewmodels/portfolio_viewmodel.dart';
import '../viewmodels/portfolio_ai_viewmodel.dart';
import '../widgets/portfolio_summary_card.dart';
import '../widgets/portfolio_stats_area.dart';
import '../widgets/ai_insight_card.dart';
import '../widgets/transaction_history_card.dart';
import '../widgets/portfolio_trend_chart.dart';
import '../widgets/investment_goals_widget.dart';
import '../widgets/detailed_pl_analysis_widget.dart';
import '../widgets/price_alerts_widget.dart';
import '../widgets/achievements_widget.dart';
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

    // Stable price for AI (round to 2 decimals to avoid jitter restarts)
    final stablePrice = (data.currentGoldPrice * 100).roundToDouble() / 100;

    final aiInsight = ref.watch(
      portfolioAiViewModelProvider(
        currentPrice: stablePrice,
        avgBuyPrice: data.averageBuyPrice,
        totalGrams: data.totalGoldGram,
      ),
    );

    // Effect for training (only run when data arrived and history is valid)
    ref.listen(
      portfolioAiViewModelProvider(
        currentPrice: stablePrice,
        avgBuyPrice: data.averageBuyPrice,
        totalGrams: data.totalGoldGram,
      ),
      (prev, next) {
        if (next.hasValue && data.growthHistory.length >= 5) {
          ref
              .read(
                portfolioAiViewModelProvider(
                  currentPrice: stablePrice,
                  avgBuyPrice: data.averageBuyPrice,
                  totalGrams: data.totalGoldGram,
                ).notifier,
              )
              .train(
                data.growthHistory.map((p) => p.price).toList(),
                data.growthHistory.map((p) => p.date).toList(),
              );
        }
      },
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
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedPackage01,
              color: isDark ? Colors.white : Colors.black,
              size: 22.sp,
            ),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (context) => ExportReportSheet(
                  onExport: (format) {
                    ref
                        .read(portfolioViewModelProvider.notifier)
                        .exportReport(format);
                    AppToast.show(context, l10n.exportSuccess, isSuccess: true);
                  },
                ),
              );
            },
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
                physicalGoldValue: data.physicalGoldGram * data.sellPrice,
                digitalGoldValue: data.digitalGoldGram * data.sellPrice,
                cashValue: data.cashBalance,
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

              PortfolioTrendChart(
                growthHistory: data.growthHistory,
                isDark: isDark,
                currencyCode: currencyCode,
              ),

              SizedBox(height: 32.h),

              DetailedPlAnalysisWidget(
                unrealizedProfitLoss: data.totalProfitLoss,
                realizedProfitLoss: data.realizedProfitLoss,
                breakEvenPrice: data.breakEvenPrice,
                currentGoldPrice: data.currentGoldPrice,
                isDark: isDark,
                currencyCode: currencyCode,
              ),

              SizedBox(height: 32.h),

              InvestmentGoalsWidget(goals: data.goals, isDark: isDark),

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

              PriceAlertsWidget(
                alerts: data.priceAlerts,
                isDark: isDark,
                currencyCode: currencyCode,
              ),

              SizedBox(height: 32.h),

              AchievementsWidget(
                achievements: data.achievements,
                isDark: isDark,
              ),

              SizedBox(height: 32.h),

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
                      PopupMenuItem(
                        value: TransactionFilter.all,
                        child: Text(l10n.all),
                      ),
                      PopupMenuItem(
                        value: TransactionFilter.buy,
                        child: Text(l10n.buy),
                      ),
                      PopupMenuItem(
                        value: TransactionFilter.sell,
                        child: Text(l10n.sell),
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

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/export_report_sheet.dart';
import '../viewmodels/transaction_history_viewmodel.dart';
import '../widgets/transaction_history_search_bar.dart';

import '../widgets/transaction_history_date_filter_chips.dart';
import '../widgets/transaction_history_tabs.dart';
import '../widgets/transaction_history_list.dart';

class TransactionHistoryView extends ConsumerStatefulWidget {
  const TransactionHistoryView({super.key});

  @override
  ConsumerState<TransactionHistoryView> createState() =>
      _TransactionHistoryViewState();
}

class _TransactionHistoryViewState extends ConsumerState<TransactionHistoryView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        final type = switch (_tabController.index) {
          1 => 'buy',
          2 => 'sell',
          3 => 'topUp',
          4 => 'withdrawal',
          _ => null,
        };
        ref
            .read(transactionHistoryViewModelProvider.notifier)
            .setTransactionType(type);
      }
    });

    _scrollController.addListener(_onScroll);

    // Handle initial state if needed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final query =
          ref.read(transactionHistoryViewModelProvider).value?.searchQuery ??
          '';
      _searchController.text = query;
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200.h) {
      ref.read(transactionHistoryViewModelProvider.notifier).loadMore();
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.transactionHistory,
        isDark: isDark,
        showBackButton: true,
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
                        .read(transactionHistoryViewModelProvider.notifier)
                        .exportTransactionReport(format);
                    AppToast.show(context, l10n.exportSuccess, isSuccess: true);
                  },
                ),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async =>
            ref.read(transactionHistoryViewModelProvider.notifier).refresh(),
        child: CustomScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  SizedBox(height: 16.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: TransactionHistorySearchBar(
                      controller: _searchController,
                      isDark: isDark,
                      onFilterTap: () async {
                        final range = await showDateRangePicker(
                          context: context,
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now(),
                          builder: (context, child) {
                            return Theme(
                              data: Theme.of(context).copyWith(
                                colorScheme: ColorScheme.fromSeed(
                                  seedColor: const Color(0xFFC5A352),
                                  primary: const Color(0xFFC5A352),
                                ),
                              ),
                              child: child!,
                            );
                          },
                        );
                        if (range != null) {
                          ref
                              .read(
                                transactionHistoryViewModelProvider.notifier,
                              )
                              .setDateRange(range.start, range.end);
                        }
                      },
                    ),
                  ),
                  SizedBox(height: 16.h),
                  const TransactionHistoryDateFilterChips(),
                  SizedBox(height: 16.h),
                  TransactionHistoryTabs(
                    controller: _tabController,
                    isDark: isDark,
                    l10n: l10n,
                  ),
                  SizedBox(height: 8.h),
                ],
              ),
            ),
            TransactionHistoryList(isDark: isDark),
            SliverToBoxAdapter(child: SizedBox(height: 40.h)),
          ],
        ),
      ),
    );
  }
}

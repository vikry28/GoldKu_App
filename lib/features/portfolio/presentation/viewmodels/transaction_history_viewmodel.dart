import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';
import '../../../dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import '../state/transaction_state.dart';

part 'transaction_history_viewmodel.g.dart';

@riverpod
class TransactionHistoryViewModel extends _$TransactionHistoryViewModel {
  @override
  TransactionHistoryState build() {
    // Listen to dashboard updates to keep data fresh without resetting filter
    ref.listen(dashboardViewModelProvider, (prev, next) {
      next.whenData((data) {
        state = state.copyWith(
          activities: data.investment.activities,
          isLoading: false,
        );
      });
    });

    // Initial load
    final dashboardState = ref.read(dashboardViewModelProvider);

    return dashboardState.when(
      data: (data) => TransactionHistoryState(
        activities: data.investment.activities,
        filter: TransactionFilter.all,
      ),
      loading: () => TransactionHistoryState(activities: [], isLoading: true),
      error: (e, s) =>
          TransactionHistoryState(activities: [], error: e.toString()),
    );
  }

  void setFilter(TransactionFilter filter) {
    state = state.copyWith(filter: filter);
  }

  void setTransactionType(String? type) {
    final filter = switch (type) {
      'buy' => TransactionFilter.buy,
      'sell' => TransactionFilter.sell,
      'topUp' => TransactionFilter.topUp,
      'withdrawal' => TransactionFilter.withdrawal,
      _ => TransactionFilter.all,
    };
    setFilter(filter);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setDateRange(DateTime? start, DateTime? end) {
    state = state.copyWith(startDate: start, endDate: end);
  }

  Future<void> refresh() async {
    await ref.read(dashboardViewModelProvider.notifier).refresh();
  }
}

/// Provider for filtered activities to ensure reactivity
@riverpod
List<GoldActivity> filteredTransactions(Ref ref) {
  final state = ref.watch(transactionHistoryViewModelProvider);
  final all = state.activities;
  var filtered = all;

  // Filter by type
  switch (state.filter) {
    case TransactionFilter.all:
      break;
    case TransactionFilter.buy:
      filtered = filtered.where((a) => a.type == GoldActivityType.buy).toList();
      break;
    case TransactionFilter.sell:
      filtered = filtered
          .where((a) => a.type == GoldActivityType.sell)
          .toList();
      break;
    case TransactionFilter.topUp:
      filtered = filtered
          .where((a) => a.type == GoldActivityType.topUp)
          .toList();
      break;
    case TransactionFilter.withdrawal:
      filtered = filtered
          .where((a) => a.type == GoldActivityType.withdrawal)
          .toList();
      break;
  }

  // Filter by search query
  if (state.searchQuery.isNotEmpty) {
    final query = state.searchQuery.toLowerCase();
    filtered = filtered.where((a) {
      return a.title.toLowerCase().contains(query) ||
          a.type.name.toLowerCase().contains(query);
    }).toList();
  }

  // Filter by date range
  if (state.startDate != null) {
    filtered = filtered.where((a) {
      return a.date.isAfter(state.startDate!) ||
          a.date.isAtSameMomentAs(state.startDate!);
    }).toList();
  }
  if (state.endDate != null) {
    final endOfDay = DateTime(
      state.endDate!.year,
      state.endDate!.month,
      state.endDate!.day,
      23,
      59,
      59,
    );
    filtered = filtered.where((a) => a.date.isBefore(endOfDay)).toList();
  }

  // Sort by date (newest first)
  filtered.sort((a, b) => b.date.compareTo(a.date));

  return filtered;
}

/// Selector for grouped activities to keep View clean
@riverpod
Map<String, List<GoldActivity>> groupedTransactionHistory(
  Ref ref,
  dynamic l10n,
) {
  final activities = ref.watch(filteredTransactionsProvider);
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(const Duration(days: 1));
  final weekAgo = today.subtract(const Duration(days: 7));
  final monthAgo = DateTime(now.year, now.month - 1, now.day);

  final groups = <String, List<GoldActivity>>{};

  for (final activity in activities) {
    final activityDate = DateTime(
      activity.date.year,
      activity.date.month,
      activity.date.day,
    );
    String groupKey;

    if (activityDate == today) {
      groupKey = l10n.today;
    } else if (activityDate == yesterday) {
      groupKey = l10n.yesterday;
    } else if (activityDate.isAfter(weekAgo)) {
      groupKey = l10n.thisWeek;
    } else if (activityDate.isAfter(monthAgo)) {
      groupKey = l10n.thisMonth;
    } else if (activityDate.isAfter(
      monthAgo.subtract(const Duration(days: 30)),
    )) {
      groupKey = l10n.lastMonth;
    } else {
      groupKey = l10n.older;
    }

    groups.putIfAbsent(groupKey, () => []).add(activity);
  }

  return groups;
}

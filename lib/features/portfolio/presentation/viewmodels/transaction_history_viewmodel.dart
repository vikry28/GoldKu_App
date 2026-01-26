import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:intl/intl.dart';
import 'package:goldku_app/core/services/permission_service.dart';
import 'package:open_filex/open_filex.dart';
import 'package:goldku_app/core/utils/currency_formatter.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';
import '../../../dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../domain/repositories/gold_repository.dart';
import '../state/transaction_state.dart';
import 'portfolio_di.dart';
import '../../../wallet/presentation/viewmodels/wallet_di.dart';
import '../../../../core/utils/error_handler.dart';

part 'transaction_history_viewmodel.g.dart';

@riverpod
class TransactionHistoryViewModel extends _$TransactionHistoryViewModel {
  Object? _lastDocument;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  @override
  Future<TransactionHistoryState> build() async {
    final userId = ref.watch(authViewModelProvider).asData?.value?.id;
    if (userId == null) {
      return TransactionHistoryState(activities: [], isLoading: false);
    }

    _lastDocument = null;
    _hasMore = true;

    // Load first page
    final result = await ref
        .read(getTransactionsPaginatedUseCaseProvider)
        .execute(userId, limit: 20);

    _lastDocument = result.lastDocument;
    _hasMore = result.hasMore;

    return TransactionHistoryState(
      activities: result.items.map((e) => _mapToActivity(e)).toList(),
      filter: TransactionFilter.all,
    );
  }

  bool get hasMore => _hasMore;
  bool get isLoadingMore => _isLoadingMore;

  Future<void> loadMore() async {
    if (_isLoadingMore || !_hasMore) return;

    final userId = ref.read(authViewModelProvider).asData?.value?.id;
    if (userId == null) return;

    _isLoadingMore = true;
    try {
      final result = await ref
          .read(getTransactionsPaginatedUseCaseProvider)
          .execute(userId, limit: 20, lastDocument: _lastDocument);

      _lastDocument = result.lastDocument;
      _hasMore = result.hasMore;

      final currentActivities = state.value?.activities ?? [];
      final newActivities = result.items.map((e) => _mapToActivity(e)).toList();

      state = AsyncValue.data(
        state.value!.copyWith(
          activities: [...currentActivities, ...newActivities],
        ),
      );
    } catch (e) {
      UIErrorHandler.map(e);
    } finally {
      _isLoadingMore = false;
    }
  }

  GoldActivity _mapToActivity(TransactionEntity tx) {
    final activityType = switch (tx.type) {
      'buy_gold' => GoldActivityType.buy,
      'sell_gold' => GoldActivityType.sell,
      'topup' => GoldActivityType.topUp,
      'withdrawal' => GoldActivityType.withdrawal,
      'transfer_in' || 'transfer_out' => GoldActivityType.transfer,
      _ =>
        tx.type.contains('buy') ? GoldActivityType.buy : GoldActivityType.sell,
    };

    final title = switch (tx.type) {
      'buy_gold' => 'Beli Emas',
      'sell_gold' => 'Jual Emas',
      'topup' => 'Top Up Saldo',
      'withdrawal' => 'Tarik Saldo',
      'transfer_in' => 'Transfer Masuk',
      'transfer_out' => 'Transfer Keluar',
      _ => tx.type.contains('buy') ? 'Beli Emas' : 'Jual Emas',
    };

    // isBuy=true means the transaction adds value (Gold or Balance)
    final bool isBuy =
        ['buy_gold', 'topup', 'transfer_in'].contains(tx.type) ||
        tx.type.contains('buy');

    final status = switch (tx.status.toLowerCase()) {
      'pending' => GoldActivityStatus.pending,
      'failed' => GoldActivityStatus.failed,
      'cancelled' => GoldActivityStatus.cancelled,
      _ => GoldActivityStatus.success,
    };

    return GoldActivity(
      id: tx.id,
      formattedId: tx.formattedId,
      isBuy: isBuy,
      title: title,
      date: tx.timestamp,
      amountGram: tx.amount,
      totalPrice: tx.price.toDouble(),
      currency: tx.currency,
      status: status,
      type: activityType,
      method: tx.method,
      accountNumber: tx.accountNumber,
    );
  }

  void setFilter(TransactionFilter filter) {
    if (state.hasValue) {
      state = AsyncValue.data(state.value!.copyWith(filter: filter));
    }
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
    if (state.hasValue) {
      state = AsyncValue.data(state.value!.copyWith(searchQuery: query));
    }
  }

  void setDateRange(DateTime? start, DateTime? end) {
    if (state.hasValue) {
      state = AsyncValue.data(
        state.value!.copyWith(startDate: start, endDate: end),
      );
    }
  }

  Future<void> refresh() async {
    await ref.read(dashboardViewModelProvider.notifier).refresh();
  }

  Future<String?> exportTransactionReport(String format) async {
    final granted = await PermissionService.requestStoragePermission();
    if (!granted) return null;

    if (!state.hasValue) return null;
    final activities = state.value!.activities;
    final accountState = ref.read(accountViewModelProvider);
    final targetCurrency = accountState.currency;
    final locale = accountState.locale.languageCode;

    // Calculate Summary correctly
    final totalTransactions = activities.length;

    // Total gold: sum(buys) - sum(sells)
    final totalGold = activities.fold<double>(0, (sum, item) {
      if (item.type == GoldActivityType.buy) return sum + item.amountGram;
      if (item.type == GoldActivityType.sell) return sum - item.amountGram;
      return sum;
    });

    // Total Net Investment: sum(buys_in_target) - sum(sells_in_target)
    final totalNetInvestment = activities.fold<double>(0, (sum, item) {
      // Convert transaction price to user's preferred currency for accurate summing
      final normalizedPrice = CurrencyFormatter.convert(
        item.totalPrice,
        item.currency,
        targetCurrency,
      );

      if (item.type == GoldActivityType.buy) return sum + normalizedPrice;
      if (item.type == GoldActivityType.sell) return sum - normalizedPrice;
      return sum;
    });

    // Enhanced Summary
    final totalBuy = activities
        .where((a) => a.type == GoldActivityType.buy)
        .fold<double>(0, (sum, item) => sum + item.amountGram);
    final totalSell = activities
        .where((a) => a.type == GoldActivityType.sell)
        .fold<double>(0, (sum, item) => sum + item.amountGram);
    final totalExpense = activities
        .where(
          (a) =>
              a.type == GoldActivityType.buy ||
              a.type == GoldActivityType.topUp,
        )
        .fold<double>(
          0,
          (sum, item) =>
              sum +
              CurrencyFormatter.convert(
                item.totalPrice,
                item.currency,
                targetCurrency,
              ),
        );

    final Map<String, String> summary = {
      if (locale == 'id') ...{
        'Total Transaksi': totalTransactions.toString(),
        'Saldo Emas Saat Ini': '${totalGold.toStringAsFixed(3)} gr',
        'Total Pembelian': '${totalBuy.toStringAsFixed(3)} gr',
        'Total Penjualan': '${totalSell.toStringAsFixed(3)} gr',
        'Nilai Investasi Netto': CurrencyFormatter.format(
          totalNetInvestment,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        'Total Pengeluaran': CurrencyFormatter.format(
          totalExpense,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        'Mata Uang': targetCurrency,
      } else ...{
        'Total Transactions': totalTransactions.toString(),
        'Current Gold Balance': '${totalGold.toStringAsFixed(3)} gr',
        'Total Buy': '${totalBuy.toStringAsFixed(3)} gr',
        'Total Sell': '${totalSell.toStringAsFixed(3)} gr',
        'Net Investment Value': CurrencyFormatter.format(
          totalNetInvestment,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        'Total Expenditure': CurrencyFormatter.format(
          totalExpense,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        'Currency': targetCurrency,
      },
    };

    final headers = [
      'Date',
      'Transaction ID',
      'Title',
      'Type',
      'Gold (gr)',
      'Total Amount',
      'Method',
      'Status',
    ];
    final rows = activities.map((activity) {
      final isGoldTx =
          activity.type == GoldActivityType.buy ||
          activity.type == GoldActivityType.sell;

      return [
        DateFormat('dd-MM-yyyy').format(activity.date),
        activity.formattedId,
        activity.title,
        activity.type.name.toUpperCase(),
        isGoldTx ? activity.amountGram.toStringAsFixed(3) : '-',
        CurrencyFormatter.format(
          activity.totalPrice,
          locale: locale,
          currencyCode: activity.currency,
        ),
        activity.method ?? '-',
        activity.status.name.toUpperCase(),
      ];
    }).toList();

    final fileName =
        'GoldKu_Activity_Report_${DateTime.now().millisecondsSinceEpoch}';

    final useCase = ref.read(exportReportUseCaseProvider);
    final path = await useCase.execute(
      format: format,
      fileName: fileName,
      headers: headers,
      rows: rows,
      title: locale == 'id'
          ? 'Laporan Aktivitas Keuangan GoldKu'
          : 'GoldKu Financial Activity Report',
      sheetName: 'Transactions',
      summary: summary,
    );

    if (path != null) {
      await OpenFilex.open(path);
    }
    return path;
  }

  Future<void> cancelTransaction(String transactionId) async {
    try {
      await ref.read(walletRepositoryProvider).cancelTransaction(transactionId);
      // Refresh the list after cancellation
      await refresh();
      // Also trigger a full rebuild of the current view by invalidating
      ref.invalidateSelf();
    } catch (e) {
      throw UIErrorHandler.map(e);
    }
  }
}

/// Provider for filtered activities to ensure reactivity
@riverpod
List<GoldActivity> filteredTransactions(Ref ref) {
  final stateAsync = ref.watch(transactionHistoryViewModelProvider);
  if (!stateAsync.hasValue) return [];

  final state = stateAsync.value!;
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

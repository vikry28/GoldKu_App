import '../../../dashboard/domain/entities/gold_investment.dart';

enum TransactionFilter { all, buy, sell, topUp, withdrawal }

class TransactionHistoryState {
  final List<GoldActivity> activities;
  final TransactionFilter filter;
  final String searchQuery;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool isLoading;
  final String? error;

  TransactionHistoryState({
    required this.activities,
    this.filter = TransactionFilter.all,
    this.searchQuery = '',
    this.startDate,
    this.endDate,
    this.isLoading = false,
    this.error,
  });

  bool get hasError => error != null;

  TransactionHistoryState copyWith({
    List<GoldActivity>? activities,
    TransactionFilter? filter,
    String? searchQuery,
    DateTime? startDate,
    DateTime? endDate,
    bool? isLoading,
    String? error,
  }) {
    return TransactionHistoryState(
      activities: activities ?? this.activities,
      filter: filter ?? this.filter,
      searchQuery: searchQuery ?? this.searchQuery,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

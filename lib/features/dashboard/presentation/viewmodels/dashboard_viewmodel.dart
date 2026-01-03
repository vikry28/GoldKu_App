import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/gold_investment.dart';
import 'dashboard_providers.dart';

part 'dashboard_viewmodel.g.dart';

@riverpod
class DashboardViewModel extends _$DashboardViewModel {
  Timer? _timer;

  @override
  FutureOr<GoldInvestment> build() {
    // Return initial empty data to avoid loading screen
    final initialData = GoldInvestment(
      currentInvestmentValue: 0,
      totalGoldGram: 0,
      totalProfitLoss: 0,
      profitPercentage: 0,
      averageBuyPrice: 0,
      activities: [],
    );

    // Initial fetch
    _refreshSilent();

    // Auto refresh every 5 seconds for "realtime" feel
    _timer?.cancel();
    _timer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => _refreshSilent(),
    );

    ref.onDispose(() {
      _timer?.cancel();
    });

    return initialData;
  }

  Future<void> refresh() async {
    await _refreshSilent();
  }

  Future<void> _refreshSilent() async {
    try {
      final newData = await _fetchData();
      state = AsyncValue.data(newData);
    } catch (e, st) {
      if (!state.hasValue) {
        state = AsyncValue.error(e, st);
      }
    }
  }

  Future<GoldInvestment> _fetchData() {
    return ref.read(getGoldInvestmentUseCaseProvider).execute();
  }
}

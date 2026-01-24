import 'package:goldku_app/core/services/permission_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:open_filex/open_filex.dart';
import '../../../../core/utils/error_handler.dart';
import 'package:goldku_app/core/utils/currency_formatter.dart';
import '../../../../features/dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import '../../../../features/dashboard/domain/entities/gold_investment.dart';
import '../../../../features/account/presentation/viewmodels/account_view_model.dart';
import '../state/portfolio_state.dart';
import '../state/transaction_state.dart';
import 'portfolio_di.dart';

part 'portfolio_viewmodel.g.dart';

@riverpod
class PortfolioViewModel extends _$PortfolioViewModel {
  @override
  PortfolioState build() {
    // Initial state
    GoldInvestment initialInvestment = GoldInvestment.empty();
    bool initialLoading = false;

    // Try to get current value if available
    final dashboardAsync = ref.watch(dashboardViewModelProvider);
    dashboardAsync.whenData((dashboardState) {
      initialInvestment = dashboardState.investment;
    });
    initialLoading = dashboardAsync.isLoading;

    return PortfolioState(
      investment: initialInvestment,
      filter: TransactionFilter.all,
      isLoading: initialLoading,
    );
  }

  void setFilter(TransactionFilter filter) {
    state = state.copyWith(filter: filter);
  }

  Future<void> refresh() async {
    await ref.read(dashboardViewModelProvider.notifier).refresh();
  }

  Future<String?> exportReport(String format) async {
    final granted = await PermissionService.requestStoragePermission();
    if (!granted) return null;

    final investment = state.investment;
    final accountState = ref.read(accountViewModelProvider);
    final targetCurrency = accountState.currency;
    final locale = accountState.locale.languageCode;

    final summary = {
      'Net Worth': CurrencyFormatter.format(
        investment.currentInvestmentValue,
        locale: locale,
        currencyCode: targetCurrency,
      ),
      'Total Gold': '${investment.totalGoldGram.toStringAsFixed(3)} gr',
      'Total Profit': CurrencyFormatter.format(
        investment.totalProfitLoss,
        locale: locale,
        currencyCode: targetCurrency,
      ),
      'Growth': '${investment.profitPercentage.toStringAsFixed(2)}%',
    };

    final headers = ['Description', 'Value', 'Unit'];
    final rows = [
      [
        'Digital Gold Assets',
        investment.digitalGoldGram.toStringAsFixed(3),
        'gr',
      ],
      [
        'Physical Gold Assets',
        investment.physicalGoldGram.toStringAsFixed(3),
        'gr',
      ],
      [
        'Average Acquisition Price',
        CurrencyFormatter.format(
          investment.averageBuyPrice,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        '/gr',
      ],
      [
        'Realized Profit',
        CurrencyFormatter.format(
          investment.realizedProfitLoss,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        targetCurrency,
      ],
      [
        'Unrealized Profit',
        CurrencyFormatter.format(
          investment.totalProfitLoss,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        targetCurrency,
      ],
      [
        'Cash Balance',
        CurrencyFormatter.format(
          investment.cashBalance,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        targetCurrency,
      ],
    ];

    final fileName =
        'GoldKu_Portfolio_Statement_${DateTime.now().millisecondsSinceEpoch}';

    final useCase = ref.read(exportReportUseCaseProvider);
    final path = await useCase.execute(
      format: format,
      fileName: fileName,
      headers: headers,
      rows: rows,
      title: 'Monthly Portfolio Performance Statement',
      sheetName: 'Portfolio_Status',
      summary: summary,
    );

    try {
      if (path != null) {
        await OpenFilex.open(path);
      }
      return path;
    } catch (e) {
      UIErrorHandler.map(e);
      return null;
    }
  }
}

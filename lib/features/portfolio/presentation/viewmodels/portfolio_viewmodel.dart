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
      if (locale == 'id') ...{
        'Total Aset': CurrencyFormatter.format(
          investment.currentInvestmentValue,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        'Total Emas': '${investment.totalGoldGram.toStringAsFixed(3)} gr',
        'Total Keuntungan': CurrencyFormatter.format(
          investment.totalProfitLoss,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        'Pertumbuhan': '${investment.profitPercentage.toStringAsFixed(2)}%',
        'Break-Even Point (BEP)': CurrencyFormatter.format(
          investment.breakEvenPrice,
          locale: locale,
          currencyCode: targetCurrency,
        ),
      } else ...{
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
        'Break-Even Point (BEP)': CurrencyFormatter.format(
          investment.breakEvenPrice,
          locale: locale,
          currencyCode: targetCurrency,
        ),
      },
    };

    final headers = locale == 'id'
        ? ['Keterangan', 'Nilai', 'Satuan']
        : ['Description', 'Value', 'Unit'];
    final rows = [
      [
        locale == 'id' ? 'Emas Digital' : 'Digital Gold Assets',
        investment.digitalGoldGram.toStringAsFixed(3),
        'gr',
      ],
      [
        locale == 'id' ? 'Emas Fisik' : 'Physical Gold Assets',
        investment.physicalGoldGram.toStringAsFixed(3),
        'gr',
      ],
      [
        locale == 'id'
            ? 'Harga Akuisisi Rata-rata'
            : 'Average Acquisition Price',
        CurrencyFormatter.format(
          investment.averageBuyPrice,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        '/gr',
      ],
      [
        locale == 'id' ? 'Laba Terealisasi' : 'Realized Profit (L/R)',
        CurrencyFormatter.format(
          investment.realizedProfitLoss,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        targetCurrency,
      ],
      [
        locale == 'id' ? 'Laba Belum Terealisasi' : 'Unrealized Profit (L/R)',
        CurrencyFormatter.format(
          investment.totalProfitLoss,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        targetCurrency,
      ],
      [
        locale == 'id' ? 'Keuntungan Hari Ini' : 'Today\'s Profit',
        CurrencyFormatter.format(
          investment.todayProfit,
          locale: locale,
          currencyCode: targetCurrency,
        ),
        targetCurrency,
      ],
      [
        locale == 'id' ? 'Saldo Tunai' : 'Cash Balance',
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
      title: locale == 'id'
          ? 'Laporan Posisi Portofolio Investasi Emas'
          : 'Gold Investment Portfolio Monthly Statement',
      sheetName: 'Portfolio',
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

import 'package:goldku_app/features/dashboard/domain/entities/gold_investment.dart';

/// Test helpers and mock data generators for unit tests
class TestHelpers {
  TestHelpers._();

  /// Generate a sample gold activity
  static GoldActivity createGoldActivity({
    String? id,
    GoldActivityType? type,
    num? totalPrice,
    double? amountGram,
    DateTime? date,
    GoldActivityStatus? status,
    String? title,
    bool? isBuy,
  }) {
    final activityType = type ?? GoldActivityType.buy;
    return GoldActivity(
      id: id ?? 'test-${DateTime.now().millisecondsSinceEpoch}',
      type: activityType,
      totalPrice: totalPrice ?? 1000000,
      amountGram: amountGram ?? 1.0,
      date: date ?? DateTime.now(),
      status: status ?? GoldActivityStatus.success,
      title: title ?? 'Test Activity',
      isBuy: isBuy ?? (activityType == GoldActivityType.buy),
    );
  }

  /// Generate multiple sample activities
  static List<GoldActivity> createGoldActivities(int count) {
    return List.generate(
      count,
      (index) => createGoldActivity(
        id: 'test-$index',
        totalPrice: (index + 1) * 500000,
        amountGram: (index + 1) * 0.5,
      ),
    );
  }

  /// Generate a sample gold investment
  static GoldInvestment createGoldInvestment({
    double? totalGoldGram,
    double? digitalGoldGram,
    double? physicalGoldGram,
    num? currentInvestmentValue,
    num? totalProfitLoss,
    double? profitPercentage,
    double? averageBuyPrice,
    num? cashBalance,
    num? realizedProfitLoss,
    List<GoldActivity>? activities,
  }) {
    return GoldInvestment(
      currency: 'IDR',
      totalGoldGram: totalGoldGram ?? 10.0,
      digitalGoldGram: digitalGoldGram ?? 6.0,
      physicalGoldGram: physicalGoldGram ?? 4.0,
      currentInvestmentValue: currentInvestmentValue ?? 15000000,
      totalProfitLoss: totalProfitLoss ?? 2500000,
      profitPercentage: profitPercentage ?? 20.0,
      averageBuyPrice: averageBuyPrice ?? 1200000,
      cashBalance: cashBalance ?? 5000000,
      realizedProfitLoss: realizedProfitLoss ?? 1000000,
      todayProfit: 0,
      currentGoldPrice: 1200000,
      buyPrice: 1250000,
      sellPrice: 1150000,
      activities: activities ?? [],
      historicalPrices: [],
      chartDataMap: {},
    );
  }

  /// Generate sample CSV data
  static Map<String, dynamic> createCSVData({
    String? fileName,
    List<String>? headers,
    List<List<dynamic>>? rows,
  }) {
    return {
      'fileName': fileName ?? 'test_export',
      'headers': headers ?? ['Column1', 'Column2', 'Column3'],
      'rows':
          rows ??
          [
            ['Row1Col1', 'Row1Col2', 'Row1Col3'],
            ['Row2Col1', 'Row2Col2', 'Row2Col3'],
          ],
    };
  }

  /// Generate sample Excel data
  static Map<String, dynamic> createExcelData({
    String? fileName,
    String? sheetName,
    List<String>? headers,
    List<List<dynamic>>? rows,
  }) {
    return {
      'fileName': fileName ?? 'test_excel',
      'sheetName': sheetName ?? 'Sheet1',
      'headers': headers ?? ['Product', 'Price', 'Quantity'],
      'rows':
          rows ??
          [
            ['Gold Bar', 1500000, 5],
            ['Silver Coin', 250000, 10],
          ],
    };
  }

  /// Generate sample PDF data
  static Map<String, dynamic> createPDFData({
    String? fileName,
    String? title,
    List<String>? headers,
    List<List<dynamic>>? rows,
    Map<String, String>? summary,
  }) {
    return {
      'fileName': fileName ?? 'test_pdf',
      'title': title ?? 'Test Report',
      'headers': headers ?? ['Transaction', 'Amount', 'Date'],
      'rows':
          rows ??
          [
            ['Purchase Gold', 'Rp 1.500.000', '2026-01-20'],
            ['Sell Gold', 'Rp 2.000.000', '2026-01-21'],
          ],
      'summary':
          summary ??
          {
            'Net Worth': 'Rp 15.000.000',
            'Total Gold': '10.5 gr',
            'Profit': 'Rp 2.500.000',
          },
    };
  }
}

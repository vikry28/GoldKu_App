import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/utils/currency_formatter.dart';
import '../../../../../core/localization/l10n/app_localizations.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';

class BuyGoldChart extends StatefulWidget {
  final GoldInvestment data;
  final bool isBuyChart; // true for buy, false for sell

  const BuyGoldChart({super.key, required this.data, required this.isBuyChart});

  @override
  State<BuyGoldChart> createState() => _BuyGoldChartState();
}

class _BuyGoldChartState extends State<BuyGoldChart> {
  String _selectedFilter = '7D';

  List<GoldPoint> get _currentChartData {
    return widget.data.chartDataMap[_selectedFilter] ?? [];
  }

  List<FlSpot> _getSpots() {
    final data = _currentChartData;
    if (data.isEmpty) return [];

    return List.generate(data.length, (index) {
      // Adjust price based on chart type (buy or sell)
      final basePrice = data[index].price;
      final adjustedPrice = widget.isBuyChart
          ? basePrice *
                1.015 // Buy price is 1.5% higher
          : basePrice * 0.985; // Sell price is 1.5% lower
      return FlSpot(index.toDouble(), adjustedPrice);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final List<FlSpot> spots = _getSpots();
    final chartData = _currentChartData;

    if (chartData.isEmpty) {
      return Center(
        child: Text(
          'No data available',
          style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    final prices = spots.map((e) => e.y).toList();
    final minPriceRaw = prices.reduce((a, b) => a < b ? a : b);
    final maxPriceRaw = prices.reduce((a, b) => a > b ? a : b);

    final priceRange = maxPriceRaw - minPriceRaw;
    final range = priceRange == 0 ? maxPriceRaw * 0.1 : priceRange;
    final extendedRange = range * 1.1;
    final interval = extendedRange / 6;

    final midPoint = (maxPriceRaw + minPriceRaw) / 2;
    final minPrice = midPoint - (interval * 3);
    final maxPrice = midPoint + (interval * 3);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final firstPrice = prices.first;
    final lastPrice = prices.last;
    final priceDiff = lastPrice - firstPrice;
    final percentDiff = (priceDiff / firstPrice) * 100;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildFilterBar(isDark, l10n),
        SizedBox(height: 12.h),
        Flexible(
          child: Container(
            constraints: BoxConstraints(maxHeight: 240.h, minHeight: 200.h),
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.isBuyChart ? l10n.buyChart : l10n.sellChart,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          priceDiff >= 0
                              ? Icons.trending_up
                              : Icons.trending_down,
                          color: priceDiff >= 0 ? Colors.green : Colors.red,
                          size: 14.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '${priceDiff >= 0 ? '+' : ''}${percentDiff.toStringAsFixed(2)}%',
                          style: TextStyle(
                            color: priceDiff >= 0 ? Colors.green : Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Expanded(
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        getDrawingHorizontalLine: (value) => FlLine(
                          color: isDark ? Colors.white10 : Colors.black12,
                          strokeWidth: 1,
                        ),
                      ),
                      titlesData: FlTitlesData(
                        show: true,
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 24,
                            interval: 1,
                            getTitlesWidget: (value, meta) {
                              final int idx = value.toInt();
                              if (idx < 0 || idx >= chartData.length) {
                                return const SizedBox.shrink();
                              }
                              if (chartData.length > 7 && idx % 2 != 0) {
                                return const SizedBox.shrink();
                              }

                              final date = chartData[idx].date;
                              final formattedDate = DateFormat(
                                'dd MMM',
                                locale,
                              ).format(date);

                              return Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  formattedDate,
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.grey[500]
                                        : Colors.grey[600],
                                    fontSize: 9.sp,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 60,
                            interval: (maxPrice - minPrice) / 6,
                            getTitlesWidget: (value, meta) {
                              if (maxPrice == minPrice) {
                                return const SizedBox.shrink();
                              }

                              final interval = (maxPrice - minPrice) / 6;
                              final index = ((value - minPrice) / interval)
                                  .round();

                              if (index < 0 || index > 6) {
                                return const SizedBox.shrink();
                              }

                              return Padding(
                                padding: EdgeInsets.only(right: 6.w),
                                child: Text(
                                  CurrencyFormatter.formatCompact(
                                    value,
                                    locale: locale,
                                  ),
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.grey[500]
                                        : Colors.grey[600],
                                    fontSize: 9.sp,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      minX: 0,
                      maxX: (chartData.length - 1).toDouble(),
                      minY: minPrice,
                      maxY: maxPrice,
                      lineTouchData: LineTouchData(
                        touchTooltipData: LineTouchTooltipData(
                          getTooltipColor: (_) =>
                              Colors.black.withValues(alpha: 0.8),
                          getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
                            return touchedBarSpots.map((barSpot) {
                              return LineTooltipItem(
                                CurrencyFormatter.format(
                                  barSpot.y,
                                  locale: locale,
                                ),
                                const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            }).toList();
                          },
                        ),
                      ),
                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          color: widget.isBuyChart
                              ? AppColors.primary
                              : const Color(0xFF4CAF50),
                          barWidth: 2.5,
                          isStrokeCapRound: true,
                          dotData: const FlDotData(show: false),
                          belowBarData: BarAreaData(
                            show: true,
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: widget.isBuyChart
                                  ? [
                                      AppColors.primary.withValues(alpha: 0.2),
                                      AppColors.primary.withValues(alpha: 0.0),
                                    ]
                                  : [
                                      const Color(
                                        0xFF4CAF50,
                                      ).withValues(alpha: 0.2),
                                      const Color(
                                        0xFF4CAF50,
                                      ).withValues(alpha: 0.0),
                                    ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterBar(bool isDark, AppLocalizations l10n) {
    final filters = {
      '7D': l10n.filter7D,
      '1M': l10n.filter1M,
      '3M': l10n.filter3M,
      '1Y': l10n.filter1Y,
    };

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: filters.entries
            .map((entry) => _buildFilterItem(entry.key, entry.value, isDark))
            .toList(),
      ),
    );
  }

  Widget _buildFilterItem(String key, String label, bool isDark) {
    final isSelected = _selectedFilter == key;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedFilter = key),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : (isDark ? Colors.white54 : Colors.black54),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 11.sp,
            ),
          ),
        ),
      ),
    );
  }
}

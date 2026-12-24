import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../domain/entities/gold_investment.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardInteractiveChart extends ConsumerStatefulWidget {
  final GoldInvestment data;

  const DashboardInteractiveChart({super.key, required this.data});

  @override
  ConsumerState<DashboardInteractiveChart> createState() =>
      _DashboardInteractiveChartState();
}

class _DashboardInteractiveChartState
    extends ConsumerState<DashboardInteractiveChart> {
  String _selectedFilter = '7D';

  List<GoldPoint> get _currentChartData {
    return widget.data.chartDataMap[_selectedFilter] ?? [];
  }

  List<FlSpot> _getSpots() {
    final data = _currentChartData;
    return List.generate(
      data.length,
      (index) => FlSpot(index.toDouble(), data[index].price),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final currencyCode = ref.watch(accountViewModelProvider).currency;
    final List<FlSpot> spots = _getSpots();
    final chartData = _currentChartData;

    if (chartData.isEmpty) {
      return const SizedBox.shrink();
    }

    final prices = chartData.map((e) => e.price).toList();
    final minPriceRaw = prices.reduce((a, b) => a < b ? a : b);
    final maxPriceRaw = prices.reduce((a, b) => a > b ? a : b);

    // Calculate strict 6 intervals for exactly 7 labels
    final priceRange = maxPriceRaw - minPriceRaw;
    // Ensure we have a valid range even if flat
    final range = priceRange == 0 ? maxPriceRaw * 0.1 : priceRange;

    // Add 10% padding divided equally (5% top, 5% bottom)
    final extendedRange = range * 1.1;
    final interval = extendedRange / 6;

    // Center the data
    final midPoint = (maxPriceRaw + minPriceRaw) / 2;
    final minPrice = midPoint - (interval * 3);
    final maxPrice = midPoint + (interval * 3);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final firstPrice = prices.first;
    final lastPrice = prices.last;
    final priceDiff = lastPrice - firstPrice;
    final percentDiff = (priceDiff / firstPrice) * 100;

    return Column(
      children: [
        _buildFilterBar(isDark, l10n),
        SizedBox(height: 16.h),
        Container(
          height: 280.h,
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: BorderRadius.circular(24.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.priceTrend,
                    style: TextStyle(
                      fontSize: 14.sp,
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
                        size: 16.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '${priceDiff >= 0 ? '+' : ''}${percentDiff.toStringAsFixed(2)}%',
                        style: TextStyle(
                          color: priceDiff >= 0 ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20.h),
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
                          reservedSize: 30,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            final int idx = value.toInt();
                            if (idx < 0 || idx >= chartData.length) {
                              return const SizedBox.shrink();
                            }
                            // Show only some labels to avoid clutter
                            if (chartData.length > 7 && idx % 2 != 0) {
                              return const SizedBox.shrink();
                            }

                            final date = chartData[idx].date;
                            final formattedDate = DateFormat(
                              'dd MMM',
                              locale,
                            ).format(date);

                            return Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Text(
                                formattedDate,
                                style: TextStyle(
                                  color: isDark
                                      ? Colors.grey[500]
                                      : Colors.grey[600],
                                  fontSize: 10.sp,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 70,
                          interval: (maxPrice - minPrice) / 6,
                          getTitlesWidget: (value, meta) {
                            if (maxPrice == minPrice) {
                              return const SizedBox.shrink();
                            }

                            // Calculate index to strictly show only 7 labels (0 to 6)
                            final interval = (maxPrice - minPrice) / 6;
                            final index = ((value - minPrice) / interval)
                                .round();

                            // Accept small epsilon error for valid points, but strict on index count
                            if (index < 0 || index > 6) {
                              return const SizedBox.shrink();
                            }

                            return Padding(
                              padding: EdgeInsets.only(right: 8.w),
                              child: Text(
                                CurrencyFormatter.formatCompact(
                                  value,
                                  locale: locale,
                                  currencyCode: currencyCode,
                                  fromCurrency: widget.data.currency,
                                ),
                                style: TextStyle(
                                  color: isDark
                                      ? Colors.grey[500]
                                      : Colors.grey[600],
                                  fontSize: 10.sp,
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
                                currencyCode: currencyCode,
                                fromCurrency: widget.data.currency,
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
                        curveSmoothness: 0.35,
                        preventCurveOverShooting: true,
                        gradient: const LinearGradient(
                          colors: [Color(0xFFE5C158), Color(0xFFC5A352)],
                        ),
                        barWidth: 4,
                        isStrokeCapRound: true,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, barData, index) =>
                              FlDotCirclePainter(
                                radius: 0, // Hidden by default
                                color: const Color(0xFFC5A352),
                                strokeWidth: 2,
                                strokeColor: Colors.white,
                              ),
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFFC5A352).withValues(alpha: 0.15),
                              const Color(0xFFC5A352).withValues(alpha: 0.0),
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
        borderRadius: BorderRadius.circular(12.r),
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
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFBBC05) : Colors.transparent,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: const Color(0xFFFBBC05).withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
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
              fontSize: 12.sp,
            ),
          ),
        ),
      ),
    );
  }
}

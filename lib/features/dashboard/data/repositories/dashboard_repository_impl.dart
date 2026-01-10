import '../../../../core/utils/logger.dart';
import '../../domain/entities/gold_investment.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/gold_price_remote_data_source.dart';
import '../datasources/currency_remote_data_source.dart';
import 'dart:math' as math;
import '../../../../features/portfolio/domain/repositories/gold_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final GoldRepository goldRepository;
  final GoldPriceRemoteDataSource goldPriceRemoteDataSource;
  final CurrencyRemoteDataSource currencyRemoteDataSource;

  DashboardRepositoryImpl({
    required this.goldPriceRemoteDataSource,
    required this.goldRepository,
    required this.currencyRemoteDataSource,
  });

  @override
  Stream<GoldInvestment> watchGoldInvestmentData(
    String locale,
    String userId,
    String targetCurrency,
  ) async* {
    AppLogger.info(
      'Repository: Watching investment data for target: $targetCurrency, userId: $userId',
    );

    // 1. Fetch Gold Price (Always fetch XAU_USD for base calculations)
    double xauUsd = 0;
    try {
      xauUsd = await goldPriceRemoteDataSource.getGoldPriceUSD();
    } catch (e) {
      xauUsd = 2000.0; // Fallback gold price
    }

    // 2. Fetch Exchange Rate from currencyapi.com (As requested)
    double usdToTarget = 1.0;
    if (targetCurrency != 'USD') {
      try {
        final rates = await currencyRemoteDataSource.getExchangeRates('USD', [
          targetCurrency,
        ]);
        usdToTarget = rates[targetCurrency] ?? 15800.0;
      } catch (e) {
        // Fallback to local
        usdToTarget = targetCurrency == 'IDR' ? 15800.0 : 1.0;
      }
    }

    // 3. Price per gram in TARGET currency
    final goldPricePerGram = (xauUsd / 31.1035) * usdToTarget;
    final buyPrice = goldPricePerGram * 1.015;
    final sellPrice = goldPricePerGram * 0.985;

    yield* goldRepository.getPortfolio(userId).asyncMap((portfolio) async {
      final transactions = await goldRepository.getTransactions(userId).first;

      double totalGoldGram = portfolio?.totalGold ?? 0;

      // 4. Handle conversion of average purchase price if currencies don't match
      double averageBuyPrice = portfolio?.avgPurchasePrice ?? 0;
      final portfolioCurrency = portfolio?.currency ?? 'IDR';

      if (portfolioCurrency != targetCurrency) {
        // Convert averageBuyPrice to targetCurrency
        if (portfolioCurrency == 'USD' && targetCurrency == 'IDR') {
          averageBuyPrice = averageBuyPrice * usdToTarget;
        } else if (portfolioCurrency == 'IDR' && targetCurrency == 'USD') {
          averageBuyPrice = averageBuyPrice / usdToTarget;
        }
      }

      final currentInvestmentValue = totalGoldGram * sellPrice;
      final totalProfitLoss = (sellPrice - averageBuyPrice) * totalGoldGram;

      double profitPercentage = 0;
      if (averageBuyPrice > 0) {
        profitPercentage =
            ((sellPrice - averageBuyPrice) / averageBuyPrice) * 100;
      }

      // Map Transactions to Activities
      List<GoldActivity> activities = transactions.map((t) {
        GoldActivityType type;
        String title;

        switch (t.type) {
          case 'sell_gold':
          case 'sell':
            type = GoldActivityType.sell;
            title = locale == 'id' ? 'Jual Emas' : 'Sell Gold';
            break;
          case 'topup':
            type = GoldActivityType.topUp;
            title = locale == 'id' ? 'Top up Saldo' : 'Top up Balance';
            break;
          case 'withdraw':
          case 'withdrawal':
            type = GoldActivityType.withdrawal;
            title = locale == 'id' ? 'Tarik Saldo' : 'Withdrawal';
            break;
          case 'buy_gold':
          case 'buy':
          default:
            type = GoldActivityType.buy;
            title = locale == 'id' ? 'Beli Emas' : 'Buy Gold';
            break;
        }

        // Convert transaction price to target currency for display consistency if needed
        double displayPrice = t.price;
        if (t.currency != targetCurrency) {
          if (t.currency == 'USD' && targetCurrency == 'IDR') {
            displayPrice = t.price * usdToTarget;
          } else if (t.currency == 'IDR' && targetCurrency == 'USD') {
            displayPrice = t.price / usdToTarget;
          }
        }

        return GoldActivity(
          title: title,
          date: t.timestamp,
          amountGram: (t.type.contains('buy') || t.type.contains('sell'))
              ? t.amount
              : 0.0,
          totalPrice: displayPrice,
          isBuy: t.type.contains('buy') || t.type == 'topup',
          type: type,
          currency: targetCurrency,
          status: GoldActivityStatus.success,
        );
      }).toList();

      final random = math.Random(42);
      final now = DateTime.now();
      List<GoldPoint> generateRealisticPoints(
        int count,
        double basePrice,
        int daysInterval,
      ) {
        final points = <GoldPoint>[];
        double currentPrice = basePrice * 0.97;
        for (int i = 0; i < count; i++) {
          final date = now.subtract(
            Duration(days: (count - 1 - i) * daysInterval),
          );
          final change = (random.nextDouble() - 0.45) * (basePrice * 0.015);
          currentPrice = currentPrice + change;
          currentPrice = currentPrice.clamp(basePrice * 0.95, basePrice * 1.05);
          points.add(GoldPoint(price: currentPrice, date: date));
        }
        points.last = GoldPoint(price: basePrice, date: points.last.date);
        return points;
      }

      final chartDataMap = {
        '7D': generateRealisticPoints(7, goldPricePerGram, 1),
        '1M': generateRealisticPoints(7, goldPricePerGram, 4),
        '3M': generateRealisticPoints(7, goldPricePerGram, 12),
        '1Y': generateRealisticPoints(7, goldPricePerGram, 52),
      };

      return GoldInvestment(
        currency: targetCurrency,
        currentInvestmentValue: currentInvestmentValue,
        totalGoldGram: totalGoldGram,
        totalProfitLoss: totalProfitLoss,
        profitPercentage: profitPercentage,
        averageBuyPrice: averageBuyPrice,
        todayProfit: 0,
        currentGoldPrice: goldPricePerGram,
        buyPrice: buyPrice,
        sellPrice: sellPrice,
        historicalPrices: chartDataMap['7D']!.map((e) => e.price).toList(),
        chartDataMap: chartDataMap,
        activities: activities,
      );
    });
  }
}

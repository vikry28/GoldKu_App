import '../../domain/entities/gold_investment.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/gold_price_remote_data_source.dart';
import '../datasources/currency_remote_data_source.dart';
import 'dart:math' as math;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../features/portfolio/domain/repositories/gold_repository.dart';
import '../../../../features/wallet/domain/repositories/wallet_repository.dart';
import 'package:rxdart/rxdart.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final GoldRepository goldRepository;
  final WalletRepository walletRepository;
  final GoldPriceRemoteDataSource goldPriceRemoteDataSource;
  final CurrencyRemoteDataSource currencyRemoteDataSource;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  DashboardRepositoryImpl({
    required this.goldPriceRemoteDataSource,
    required this.goldRepository,
    required this.walletRepository,
    required this.currencyRemoteDataSource,
  });

  @override
  Stream<GoldInvestment> watchGoldInvestmentData(
    String locale,
    String userId,
    String targetCurrency,
  ) {
    return Rx.combineLatest4(
      walletRepository.watchBalance(userId),
      goldRepository.getPortfolio(userId),
      goldRepository.getTransactions(userId),
      _firestore
          .collection('users')
          .doc(userId)
          .collection('goals')
          .snapshots()
          .map(
            (snapshot) => snapshot.docs.map((doc) {
              final gData = doc.data();
              final gTs = gData['targetDate'];
              DateTime? gDate;
              if (gTs is Timestamp) {
                gDate = gTs.toDate();
              } else if (gTs is String) {
                gDate = DateTime.tryParse(gTs);
              }

              return GoldGoal(
                id: doc.id,
                title: gData['title'] ?? '',
                description: gData['description'],
                targetGram: (gData['targetGram'] as num?)?.toDouble() ?? 0.0,
                currentGram: (gData['currentGram'] as num?)?.toDouble() ?? 0.0,
                targetDate: gDate,
                category: gData['category'] ?? 'General',
                imageUrl: gData['imageUrl'],
              );
            }).toList(),
          ),
      (balance, portfolio, transactions, goals) {
        final totalGoldGram = portfolio?.totalGold ?? 0.0;
        final digitalGoldGram = portfolio?.digitalGold ?? totalGoldGram;
        final physicalGoldGram = portfolio?.physicalGold ?? 0.0;
        final portfolioRealizedProfit = portfolio?.realizedProfit ?? 0.0;
        final portfolioBEP = portfolio?.breakEvenPrice ?? 0.0;
        final portfolioTodayProfit = portfolio?.todayProfit ?? 0.0;
        final cashBalance = balance.toDouble();

        // Use captured prices (simplified)
        final goldPricePerGram =
            (2450.0 / 31.1035) * (targetCurrency == 'IDR' ? 15800 : 1.0);
        final buyPrice = goldPricePerGram * 1.015;
        final sellPrice = goldPricePerGram * 0.985;

        final double averageBuyPrice = CurrencyFormatter.convert(
          portfolio?.avgPurchasePrice ?? 0,
          portfolio?.currency ?? 'IDR',
          targetCurrency,
        );

        final currentInvestmentValue = totalGoldGram * sellPrice;
        final totalProfitLoss = (sellPrice - averageBuyPrice) * totalGoldGram;

        double profitPercentage = 0;
        if (averageBuyPrice > 0) {
          profitPercentage =
              ((sellPrice - averageBuyPrice) / averageBuyPrice) * 100;
        }

        final now = DateTime.now();

        // Use real growth history or generate fallback
        List<GoldPoint> growthHistory = [];
        if (portfolio?.growthHistory != null &&
            portfolio!.growthHistory!.isNotEmpty) {
          growthHistory = portfolio.growthHistory!.map((e) {
            final ts = e['date'];
            DateTime date;
            if (ts is Timestamp) {
              date = ts.toDate();
            } else if (ts is String) {
              date = DateTime.tryParse(ts) ?? now;
            } else {
              date = now;
            }
            return GoldPoint(
              // Convert stored price to target currency
              price: CurrencyFormatter.convert(
                (e['price'] as num?)?.toDouble() ?? 0.0,
                portfolio.currency,
                targetCurrency,
              ),
              date: date,
            );
          }).toList();
        } else {
          final random = math.Random(42);
          // Revert to 30 days of fallback data with realistic prices
          growthHistory = List.generate(30, (i) {
            final date = now.subtract(Duration(days: 29 - i));
            // Slight variation (within 2% range) around current gold price
            return GoldPoint(
              price: goldPricePerGram * (0.98 + (random.nextDouble() * 0.04)),
              date: date,
            );
          });
        }

        final breakEvenPrice = portfolioBEP > 0
            ? portfolioBEP
            : averageBuyPrice * 1.015;

        // Use real goals or fallback
        final finalGoals = goals.isEmpty
            ? [
                GoldGoal(
                  id: 'default_1',
                  title: locale == 'id' ? 'Dana Pendidikan' : 'Education Fund',
                  targetGram: 50.0,
                  currentGram: totalGoldGram * 0.4,
                  targetDate: now.add(const Duration(days: 365 * 2)),
                ),
              ]
            : goals;

        final priceAlerts = [
          PriceAlert(
            id: '1',
            targetPrice: goldPricePerGram * 1.05,
            isAbove: true,
            isActive: true,
          ),
        ];

        final achievements = [
          AchievementBadge(
            title: locale == 'id' ? 'Kolektor Emas' : 'Gold Collector',
            description: locale == 'id'
                ? 'Miliki total emas lebih dari 1 gram'
                : 'Own more than 1 gram of gold',
            icon: 'medal',
            isUnlocked: totalGoldGram > 1.0,
          ),
        ];

        return GoldInvestment(
          currency: targetCurrency,
          currentInvestmentValue: currentInvestmentValue,
          totalGoldGram: totalGoldGram,
          digitalGoldGram: digitalGoldGram,
          physicalGoldGram: physicalGoldGram,
          totalProfitLoss: totalProfitLoss,
          realizedProfitLoss: portfolioRealizedProfit,
          profitPercentage: profitPercentage,
          averageBuyPrice: averageBuyPrice,
          breakEvenPrice: breakEvenPrice,
          todayProfit: portfolioTodayProfit,
          currentGoldPrice: goldPricePerGram,
          buyPrice: buyPrice,
          sellPrice: sellPrice,
          historicalPrices: growthHistory.map((e) => e.price).toList(),
          chartDataMap: {
            '7D': growthHistory.length >= 7
                ? growthHistory.sublist(growthHistory.length - 7)
                : growthHistory,
            '1M': growthHistory.length >= 30
                ? growthHistory.sublist(growthHistory.length - 30)
                : growthHistory,
            '3M': growthHistory, // Using 30d as fallback for 3M
            '1Y': growthHistory, // Using 30d as fallback for 1Y
          },
          activities: transactions.map((t) {
            GoldActivityType type;
            String title;
            switch (t.type) {
              case 'sell_gold':
              case 'sell':
                type = GoldActivityType.sell;
                title = locale == 'id' ? 'Jual Emas' : 'Sell Gold';
                break;
              case 'top_up':
              case 'topup':
                type = GoldActivityType.topUp;
                title = locale == 'id' ? 'Top-up Saldo' : 'Top-up Balance';
                break;
              case 'withdrawal':
              case 'withdraw':
                type = GoldActivityType.withdrawal;
                title = locale == 'id' ? 'Tarik Saldo' : 'Withdrawal';
                break;
              case 'transfer':
              case 'transfer_out':
              case 'transfer_in':
                type = GoldActivityType.transfer;
                title = locale == 'id' ? 'Transfer' : 'Transfer';
                break;
              default:
                type = GoldActivityType.buy;
                title = locale == 'id' ? 'Beli Emas' : 'Buy Gold';
            }

            GoldActivityStatus status;
            switch (t.status.toLowerCase()) {
              case 'pending':
                status = GoldActivityStatus.pending;
                break;
              case 'failed':
                status = GoldActivityStatus.failed;
                break;
              case 'cancelled':
                status = GoldActivityStatus.cancelled;
                break;
              default:
                status = GoldActivityStatus.success;
            }

            return GoldActivity(
              id: t.id,
              formattedId: t.formattedId,
              title: title,
              date: t.timestamp,
              amountGram: (t.type.contains('buy') || t.type.contains('sell'))
                  ? t.amount
                  : 0.0,
              totalPrice: CurrencyFormatter.convert(
                t.price,
                t.currency,
                targetCurrency,
              ),
              isBuy: t.type.contains('buy') || t.type.contains('top'),
              type: type,
              currency: targetCurrency,
              status: status,
            );
          }).toList(),
          growthHistory: growthHistory,
          goals: finalGoals,
          priceAlerts: priceAlerts,
          achievements: achievements,
          cashBalance: cashBalance,
        );
      },
    );
  }
}

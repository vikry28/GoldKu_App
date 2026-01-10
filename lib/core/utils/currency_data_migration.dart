import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:goldku_app/core/utils/logger.dart';

import '../services/currency_conversion_service.dart';

/// Utility class untuk migrasi dan verifikasi data currency di database
class CurrencyDataMigration {
  final FirebaseFirestore _firestore;

  CurrencyDataMigration(this._firestore);

  /// Migrate semua transactions yang tidak memiliki currency field
  /// Default currency adalah IDR
  Future<void> migrateTransactions({String defaultCurrency = 'IDR'}) async {
    try {
      AppLogger.info('Starting transaction currency migration...');

      final snapshot = await _firestore.collection('transactions').get();
      int migratedCount = 0;
      int skippedCount = 0;

      for (final doc in snapshot.docs) {
        final data = doc.data();

        if (data['currency'] == null || data['currency'] == '') {
          await doc.reference.update({
            'currency': defaultCurrency,
            'migrated': true,
            'migrationDate': FieldValue.serverTimestamp(),
          });
          migratedCount++;
          AppLogger.info('Migrated transaction ${doc.id} to $defaultCurrency');
        } else {
          skippedCount++;
        }
      }

      AppLogger.info(
        'Migration completed: $migratedCount migrated, $skippedCount skipped',
      );
    } catch (e, st) {
      AppLogger.error('Transaction migration failed', e, st);
      rethrow;
    }
  }

  /// Migrate semua portfolios yang tidak memiliki currency field
  Future<void> migratePortfolios({String defaultCurrency = 'IDR'}) async {
    try {
      AppLogger.info('Starting portfolio currency migration...');

      final snapshot = await _firestore.collection('portfolios').get();
      int migratedCount = 0;
      int skippedCount = 0;

      for (final doc in snapshot.docs) {
        final data = doc.data();

        if (data['currency'] == null || data['currency'] == '') {
          await doc.reference.update({
            'currency': defaultCurrency,
            'migrated': true,
            'migrationDate': FieldValue.serverTimestamp(),
          });
          migratedCount++;
          AppLogger.info('Migrated portfolio ${doc.id} to $defaultCurrency');
        } else {
          skippedCount++;
        }
      }

      AppLogger.info(
        'Migration completed: $migratedCount migrated, $skippedCount skipped',
      );
    } catch (e, st) {
      AppLogger.error('Portfolio migration failed', e, st);
      rethrow;
    }
  }

  /// Migrate semua wallets yang tidak memiliki currency field
  Future<void> migrateWallets({String defaultCurrency = 'IDR'}) async {
    try {
      AppLogger.info('Starting wallet currency migration...');

      final snapshot = await _firestore.collection('wallets').get();
      int migratedCount = 0;
      int skippedCount = 0;

      for (final doc in snapshot.docs) {
        final data = doc.data();

        if (data['currency'] == null || data['currency'] == '') {
          await doc.reference.update({
            'currency': defaultCurrency,
            'migrated': true,
            'migrationDate': FieldValue.serverTimestamp(),
          });
          migratedCount++;
          AppLogger.info('Migrated wallet ${doc.id} to $defaultCurrency');
        } else {
          skippedCount++;
        }
      }

      AppLogger.info(
        'Migration completed: $migratedCount migrated, $skippedCount skipped',
      );
    } catch (e, st) {
      AppLogger.error('Wallet migration failed', e, st);
      rethrow;
    }
  }

  /// Migrate semua data (transactions, portfolios, wallets)
  Future<void> migrateAll({String defaultCurrency = 'IDR'}) async {
    AppLogger.info('Starting full currency migration...');

    await migrateTransactions(defaultCurrency: defaultCurrency);
    await migratePortfolios(defaultCurrency: defaultCurrency);
    await migrateWallets(defaultCurrency: defaultCurrency);

    AppLogger.info('Full migration completed successfully!');
  }

  /// Verify semua transactions memiliki currency field yang valid
  Future<Map<String, dynamic>> verifyTransactions() async {
    try {
      AppLogger.info('Verifying transactions currency data...');

      final snapshot = await _firestore.collection('transactions').get();
      int validCount = 0;
      int invalidCount = 0;
      final List<String> invalidIds = [];

      for (final doc in snapshot.docs) {
        final data = doc.data();
        final currency = data['currency'] as String?;

        if (currency == null ||
            currency.isEmpty ||
            !CurrencyConversionService.isCurrencySupported(currency)) {
          invalidCount++;
          invalidIds.add(doc.id);
          AppLogger.warning(
            'Invalid currency in transaction ${doc.id}: $currency',
          );
        } else {
          validCount++;
        }
      }

      final result = {
        'total': snapshot.docs.length,
        'valid': validCount,
        'invalid': invalidCount,
        'invalidIds': invalidIds,
      };

      AppLogger.info('Verification completed: $result');
      return result;
    } catch (e, st) {
      AppLogger.error('Transaction verification failed', e, st);
      rethrow;
    }
  }

  /// Verify semua portfolios memiliki currency field yang valid
  Future<Map<String, dynamic>> verifyPortfolios() async {
    try {
      AppLogger.info('Verifying portfolios currency data...');

      final snapshot = await _firestore.collection('portfolios').get();
      int validCount = 0;
      int invalidCount = 0;
      final List<String> invalidIds = [];

      for (final doc in snapshot.docs) {
        final data = doc.data();
        final currency = data['currency'] as String?;

        if (currency == null ||
            currency.isEmpty ||
            !CurrencyConversionService.isCurrencySupported(currency)) {
          invalidCount++;
          invalidIds.add(doc.id);
          AppLogger.warning(
            'Invalid currency in portfolio ${doc.id}: $currency',
          );
        } else {
          validCount++;
        }
      }

      final result = {
        'total': snapshot.docs.length,
        'valid': validCount,
        'invalid': invalidCount,
        'invalidIds': invalidIds,
      };

      AppLogger.info('Verification completed: $result');
      return result;
    } catch (e, st) {
      AppLogger.error('Portfolio verification failed', e, st);
      rethrow;
    }
  }

  /// Verify semua data
  Future<Map<String, dynamic>> verifyAll() async {
    AppLogger.info('Starting full currency verification...');

    final transactions = await verifyTransactions();
    final portfolios = await verifyPortfolios();

    final result = {
      'transactions': transactions,
      'portfolios': portfolios,
      'allValid': transactions['invalid'] == 0 && portfolios['invalid'] == 0,
    };

    AppLogger.info('Full verification completed: $result');
    return result;
  }

  /// Convert user's portfolio dari satu currency ke currency lain
  /// WARNING: Ini akan mengubah semua data portfolio user
  Future<void> convertUserPortfolio({
    required String userId,
    required String fromCurrency,
    required String toCurrency,
  }) async {
    try {
      AppLogger.info(
        'Converting user $userId portfolio from $fromCurrency to $toCurrency',
      );

      final portfolioDoc = _firestore.collection('portfolios').doc(userId);
      final portfolioSnap = await portfolioDoc.get();

      if (!portfolioSnap.exists) {
        throw Exception('Portfolio not found for user $userId');
      }

      final data = portfolioSnap.data()!;
      final currentCurrency = data['currency'] as String? ?? 'IDR';

      if (currentCurrency.toUpperCase() != fromCurrency.toUpperCase()) {
        throw Exception(
          'Portfolio currency mismatch: expected $fromCurrency, got $currentCurrency',
        );
      }

      final avgPurchasePrice =
          (data['avgPurchasePrice'] as num?)?.toDouble() ?? 0.0;
      final lastProfit = (data['lastProfit'] as num?)?.toDouble() ?? 0.0;

      // Convert prices to new currency
      final newAvgPrice = CurrencyConversionService.convert(
        amount: avgPurchasePrice,
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
      );

      final newLastProfit = CurrencyConversionService.convert(
        amount: lastProfit,
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
      );

      await portfolioDoc.update({
        'avgPurchasePrice': newAvgPrice,
        'lastProfit': newLastProfit,
        'currency': toCurrency,
        'converted': true,
        'originalCurrency': fromCurrency,
        'conversionDate': FieldValue.serverTimestamp(),
      });

      AppLogger.info('Portfolio conversion completed successfully');
    } catch (e, st) {
      AppLogger.error('Portfolio conversion failed', e, st);
      rethrow;
    }
  }

  /// Get statistics tentang currency usage di database
  Future<Map<String, dynamic>> getCurrencyStatistics() async {
    try {
      AppLogger.info('Gathering currency statistics...');

      final transactionsSnap = await _firestore
          .collection('transactions')
          .get();
      final portfoliosSnap = await _firestore.collection('portfolios').get();

      final Map<String, int> transactionCurrencies = {};
      final Map<String, int> portfolioCurrencies = {};

      for (final doc in transactionsSnap.docs) {
        final currency = doc.data()['currency'] as String? ?? 'UNKNOWN';
        transactionCurrencies[currency] =
            (transactionCurrencies[currency] ?? 0) + 1;
      }

      for (final doc in portfoliosSnap.docs) {
        final currency = doc.data()['currency'] as String? ?? 'UNKNOWN';
        portfolioCurrencies[currency] =
            (portfolioCurrencies[currency] ?? 0) + 1;
      }

      final stats = {
        'transactions': {
          'total': transactionsSnap.docs.length,
          'byCurrency': transactionCurrencies,
        },
        'portfolios': {
          'total': portfoliosSnap.docs.length,
          'byCurrency': portfolioCurrencies,
        },
      };

      AppLogger.info('Currency statistics: $stats');
      return stats;
    } catch (e, st) {
      AppLogger.error('Failed to get currency statistics', e, st);
      rethrow;
    }
  }
}

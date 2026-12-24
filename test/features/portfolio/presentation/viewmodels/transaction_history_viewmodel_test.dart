// ignore_for_file: depend_on_referenced_packages

import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/features/portfolio/presentation/state/transaction_state.dart';
import 'package:goldku_app/features/dashboard/domain/entities/gold_investment.dart';
import 'package:riverpod/riverpod.dart';
import '../../../../helpers/test_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('TransactionHistoryViewModel', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    group('Activity Filtering', () {
      test('should filter buy activities', () {
        final activities = [
          TestHelpers.createGoldActivity(
            id: '1',
            type: GoldActivityType.buy,
            totalPrice: 1000000,
            amountGram: 1.0,
          ),
          TestHelpers.createGoldActivity(
            id: '2',
            type: GoldActivityType.sell,
            totalPrice: 500000,
            amountGram: 0.5,
          ),
        ];

        final buyActivities = activities
            .where((t) => t.type == GoldActivityType.buy)
            .toList();

        expect(buyActivities.length, 1);
        expect(buyActivities.first.type, GoldActivityType.buy);
      });

      test('should filter sell activities', () {
        final activities = [
          TestHelpers.createGoldActivity(id: '1', type: GoldActivityType.buy),
          TestHelpers.createGoldActivity(id: '2', type: GoldActivityType.sell),
        ];

        final sellActivities = activities
            .where((t) => t.type == GoldActivityType.sell)
            .toList();

        expect(sellActivities.length, 1);
        expect(sellActivities.first.type, GoldActivityType.sell);
      });
    });

    group('GoldActivity Entity', () {
      test('should create activity with all properties', () {
        final now = DateTime.now();
        final activity = GoldActivity(
          id: 'test-123',
          title: 'Test purchase',
          date: now,
          amountGram: 1.5,
          totalPrice: 1500000,
          isBuy: true,
          type: GoldActivityType.buy,
          status: GoldActivityStatus.success,
        );

        expect(activity.id, 'test-123');
        expect(activity.type, GoldActivityType.buy);
        expect(activity.totalPrice, 1500000);
        expect(activity.amountGram, 1.5);
        expect(activity.date, now);
        expect(activity.status, GoldActivityStatus.success);
        expect(activity.title, 'Test purchase');
      });

      test('should generate correct formattedId', () {
        final activity = GoldActivity(
          id: '1234567890',
          title: 'Test',
          date: DateTime(2026, 1, 20),
          amountGram: 1.0,
          totalPrice: 1000000,
          isBuy: true,
          type: GoldActivityType.buy,
        );

        expect(activity.formattedId, contains('GK-BUY'));
        expect(activity.formattedId, contains('12345678'));
      });
    });

    group('TransactionHistoryState', () {
      test('should initialize with default values', () {
        final state = TransactionHistoryState(activities: []);

        expect(state.activities, isEmpty);
        expect(state.filter, TransactionFilter.all);
        expect(state.isLoading, false);
        expect(state.searchQuery, '');
      });
    });
  });
}

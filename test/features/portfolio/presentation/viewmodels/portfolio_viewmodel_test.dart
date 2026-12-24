import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/features/portfolio/presentation/state/portfolio_state.dart';
import 'package:goldku_app/features/portfolio/presentation/state/transaction_state.dart';
import 'package:goldku_app/features/dashboard/domain/entities/gold_investment.dart';
import '../../../../helpers/test_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PortfolioViewModel', () {
    group('Initial State', () {
      test('should create PortfolioState with empty values', () {
        final investment = GoldInvestment.empty();
        final state = PortfolioState(
          investment: investment,
          filter: TransactionFilter.all,
          isLoading: false,
        );

        expect(state.filter, TransactionFilter.all);
        expect(state.isLoading, false);
        expect(state.investment.totalGoldGram, 0.0);
      });
    });

    group('setFilter', () {
      test('should update filter', () {
        final state = PortfolioState(
          investment: GoldInvestment.empty(),
          filter: TransactionFilter.all,
          isLoading: false,
        );

        final newState = state.copyWith(filter: TransactionFilter.buy);

        expect(newState.filter, TransactionFilter.buy);
      });
    });

    group('GoldInvestment Entity', () {
      test('should create investment with correct values', () {
        final investment = TestHelpers.createGoldInvestment(
          totalGoldGram: 10.5,
          currentInvestmentValue: 15000000,
        );

        expect(investment.totalGoldGram, 10.5);
        expect(investment.currentInvestmentValue, 15000000);
      });
    });
  });
}

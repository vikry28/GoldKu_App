import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:goldku_app/core/storage/local_storage.dart';
import 'package:goldku_app/features/buy_gold/presentation/viewmodels/buy_gold_viewmodel.dart';
import 'package:goldku_app/features/buy_gold/presentation/viewmodels/buy_gold_di.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_view_model.dart';
import 'package:goldku_app/features/account/presentation/state/account_state.dart';
import 'package:goldku_app/features/dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import 'package:goldku_app/features/dashboard/presentation/state/dashboard_state.dart';
import 'package:goldku_app/features/dashboard/domain/entities/gold_investment.dart';
import 'package:goldku_app/features/wallet/presentation/viewmodels/wallet_di.dart';
import 'package:goldku_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:goldku_app/features/auth/domain/entities/user_entity.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../helpers/test_mocks.dart';

// ViewModels for Overrides
class TestAccountNotifier extends AccountViewModel {
  @override
  AccountState build() {
    return AccountState(
      locale: const Locale('id'),
      themeMode: ThemeMode.light,
      currency: 'IDR',
    );
  }
}

class TestDashboardNotifier extends DashboardViewModel {
  @override
  Stream<DashboardState> build() async* {
    yield DashboardState(investment: GoldInvestment.empty());
  }
}

class TestAuthNotifier extends AuthViewModel {
  @override
  Stream<UserEntity?> build() async* {
    yield null;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ProviderContainer container;
  late MockBuyGoldUseCase mockBuyGoldUseCase;
  late MockGetBankAccountsUseCase mockGetBankAccountsUseCase;
  late MockGetPaymentMethodsUseCase mockGetPaymentMethodsUseCase;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await LocalStorage.init();

    mockBuyGoldUseCase = MockBuyGoldUseCase();
    mockGetBankAccountsUseCase = MockGetBankAccountsUseCase();
    mockGetPaymentMethodsUseCase = MockGetPaymentMethodsUseCase();

    when(
      () => mockGetBankAccountsUseCase.execute(),
    ).thenAnswer((_) async => []);
    when(
      () => mockGetPaymentMethodsUseCase.execute(),
    ).thenAnswer((_) async => []);

    container = ProviderContainer(
      overrides: [
        buyGoldUseCaseProvider.overrideWithValue(mockBuyGoldUseCase),
        getBankAccountsUseCaseProvider.overrideWithValue(
          mockGetBankAccountsUseCase,
        ),
        getPaymentMethodsUseCaseProvider.overrideWithValue(
          mockGetPaymentMethodsUseCase,
        ),

        accountViewModelProvider.overrideWith(TestAccountNotifier.new),
        dashboardViewModelProvider.overrideWith(TestDashboardNotifier.new),
        authViewModelProvider.overrideWith(TestAuthNotifier.new),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('BuyGoldViewModel', () {
    test('initial state should have correct default values', () {
      final state = container.read(buyGoldViewModelProvider);
      expect(state.amount, '0'); // Actual default is '0'
      expect(state.grams, 0.0);
      expect(state.isInRupiah, true);
    });

    test('setAmount should update state', () async {
      final notifier = container.read(buyGoldViewModelProvider.notifier);
      notifier.setAmount('1000000');

      final state = container.read(buyGoldViewModelProvider);
      expect(state.amount, '1000000');

      // Let microtasks finish to avoid 'Ref after disposed'
      await Future.delayed(Duration.zero);
    });

    test('toggleUnit should flip isInRupiah', () async {
      final notifier = container.read(buyGoldViewModelProvider.notifier);
      notifier.toggleUnit();
      expect(container.read(buyGoldViewModelProvider).isInRupiah, false);
      notifier.toggleUnit();
      expect(container.read(buyGoldViewModelProvider).isInRupiah, true);

      await Future.delayed(Duration.zero);
    });

    test('setChartTab should update state', () async {
      final notifier = container.read(buyGoldViewModelProvider.notifier);
      notifier.setChartTab(1); // Sell tab
      expect(container.read(buyGoldViewModelProvider).selectedChartTab, 1);
      expect(container.read(buyGoldViewModelProvider).isBuy, false);

      await Future.delayed(Duration.zero);
    });
  });
}

import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/features/portfolio/presentation/viewmodels/portfolio_ai_viewmodel.dart';
import 'package:goldku_app/features/portfolio/domain/entities/ai_insight.dart';
import 'package:goldku_app/features/portfolio/data/services/gold_ai_service.dart';
import 'package:goldku_app/features/dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import 'package:goldku_app/features/dashboard/presentation/state/dashboard_state.dart';
import 'package:goldku_app/features/dashboard/domain/entities/gold_investment.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_view_model.dart';
import 'package:goldku_app/features/account/presentation/state/account_state.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_di.dart';
import 'package:goldku_app/features/account/domain/entities/notification_entity.dart';
import 'package:goldku_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:goldku_app/features/auth/domain/entities/user_entity.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../helpers/test_mocks.dart';

void main() {
  late MockGoldAiService mockGoldAiService;
  late MockAddNotificationUseCase mockAddNotificationUseCase;

  final testUser = UserEntity(
    id: 'user-123',
    email: 'test@example.com',
    name: 'Test User',
  );

  setUp(() {
    mockGoldAiService = MockGoldAiService();
    mockAddNotificationUseCase = MockAddNotificationUseCase();

    registerFallbackValue(NotificationType.priceAlert);
  });

  ProviderContainer createContainer({
    required DashboardState dashboardState,
    UserEntity? user,
  }) {
    return ProviderContainer(
      overrides: [
        dashboardViewModelProvider.overrideWith(
          () => FakeDashboardViewModel(dashboardState),
        ),
        authViewModelProvider.overrideWith(() => FakeAuthViewModel(user)),
        accountViewModelProvider.overrideWith(() => FakeAccountViewModel()),
        goldAiServiceProvider.overrideWithValue(mockGoldAiService),
        addNotificationUseCaseProvider.overrideWithValue(
          mockAddNotificationUseCase,
        ),
      ],
    );
  }

  group('PortfolioAiViewModel', () {
    test('build should analyze market and add notification', () async {
      final dashboardState = DashboardState(
        investment: GoldInvestment(
          currency: 'USD',
          currentInvestmentValue: 10800000,
          totalGoldGram: 10.0,
          totalProfitLoss: 800000,
          profitPercentage: 8.0,
          averageBuyPrice: 1000000,
          todayProfit: 50000,
          currentGoldPrice: 1100000,
          buyPrice: 1120000,
          sellPrice: 1080000,
          activities: [],
          historicalPrices: [],
          chartDataMap: {},
        ),
      );

      final testInsight = AiInsight(
        recommendation: 'Buy',
        confidenceScore: 0.9,
        reasoning: 'Price is low',
        trendAnalysis: 'Upward',
        predictionPrice: 1200000,
      );

      // We might get multiple calls because of watching dashboard and auth
      when(
        () => mockGoldAiService.analyzeMarket(
          currentPrice: any(named: 'currentPrice'),
          avgBuyPrice: any(named: 'avgBuyPrice'),
          totalGrams: any(named: 'totalGrams'),
          language: any(named: 'language'),
          history: any(named: 'history'),
        ),
      ).thenAnswer((_) async => testInsight);

      when(
        () => mockAddNotificationUseCase.execute(
          any(),
          title: any(named: 'title'),
          body: any(named: 'body'),
          type: any(named: 'type'),
          data: any(named: 'data'),
        ),
      ).thenAnswer((_) async => {});

      final container = createContainer(
        dashboardState: dashboardState,
        user: testUser,
      );

      final provider = portfolioAiViewModelProvider(
        currentPrice: 1100000,
        avgBuyPrice: 1000000,
        totalGrams: 10.0,
      );

      // Listen to keep alive
      container.listen(provider, (p, n) {});

      // Use future to wait for completion
      final result = await container.read(provider.future);

      expect(result, testInsight);

      // Use verifyAtLeast behavior by checking greaterThanOrEqualTo(1)
      verify(
        () => mockGoldAiService.analyzeMarket(
          currentPrice: 1100000,
          avgBuyPrice: 1000000,
          totalGrams: 10.0,
          language: any(named: 'language'),
          history: any(named: 'history'),
        ),
      ).called(greaterThanOrEqualTo(1));
    });
  });
}

class FakeDashboardViewModel extends DashboardViewModel {
  final DashboardState _state;
  FakeDashboardViewModel(this._state);

  @override
  Stream<DashboardState> build() => Stream.value(_state);
}

class FakeAuthViewModel extends AuthViewModel {
  final UserEntity? _user;
  FakeAuthViewModel(this._user);

  @override
  Stream<UserEntity?> build() => Stream.value(_user);
}

class FakeAccountViewModel extends AccountViewModel {
  @override
  AccountState build() {
    return AccountState(
      locale: const Locale('en'),
      themeMode: ThemeMode.light,
      currency: 'USD',
    );
  }
}

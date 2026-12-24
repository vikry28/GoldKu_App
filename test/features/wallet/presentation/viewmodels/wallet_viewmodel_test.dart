import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/features/wallet/presentation/viewmodels/wallet_viewmodel.dart';
import 'package:goldku_app/features/wallet/presentation/viewmodels/wallet_di.dart';
import 'package:goldku_app/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:goldku_app/features/wallet/data/models/payment_method.dart';
import 'package:goldku_app/features/wallet/domain/entities/bank_account.dart';
import 'package:goldku_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:goldku_app/features/auth/domain/entities/user_entity.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_view_model.dart';
import 'package:goldku_app/features/account/presentation/state/account_state.dart';
import 'package:goldku_app/features/account/domain/entities/notification_entity.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_di.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../helpers/test_mocks.dart';

void main() {
  late MockGetPaymentMethodsUseCase mockGetPaymentMethodsUseCase;
  late MockGetBankAccountsUseCase mockGetBankAccountsUseCase;
  late MockTopUpWalletUseCase mockTopUpWalletUseCase;
  late MockAddNotificationUseCase mockAddNotificationUseCase;

  final testUser = UserEntity(
    id: 'user-123',
    email: 'test@example.com',
    name: 'Test User',
  );

  setUp(() {
    mockGetPaymentMethodsUseCase = MockGetPaymentMethodsUseCase();
    mockGetBankAccountsUseCase = MockGetBankAccountsUseCase();
    mockTopUpWalletUseCase = MockTopUpWalletUseCase();
    mockAddNotificationUseCase = MockAddNotificationUseCase();

    registerFallbackValue(NotificationType.transaction);
  });

  ProviderContainer createContainer({
    UserEntity? user,
    int initialBalance = 100000,
  }) {
    return ProviderContainer(
      overrides: [
        authViewModelProvider.overrideWith(() => FakeAuthViewModel(user)),
        accountViewModelProvider.overrideWith(() => FakeAccountViewModel()),
        walletBalanceStreamProvider.overrideWith(
          (ref) => Stream.value(initialBalance),
        ),
        getPaymentMethodsUseCaseProvider.overrideWithValue(
          mockGetPaymentMethodsUseCase,
        ),
        getBankAccountsUseCaseProvider.overrideWithValue(
          mockGetBankAccountsUseCase,
        ),
        topUpWalletUseCaseProvider.overrideWithValue(mockTopUpWalletUseCase),
        addNotificationUseCaseProvider.overrideWithValue(
          mockAddNotificationUseCase,
        ),
      ],
    );
  }

  group('WalletViewModel', () {
    test(
      'initial state should fetch payment methods and bank accounts',
      () async {
        final paymentMethods = [
          const PaymentMethod(
            id: '1',
            name: 'Gopay',
            type: PaymentType.eWallet,
            iconPath: '',
            description: '',
          ),
        ];
        final bankAccounts = [
          BankAccount(
            id: '1',
            bankName: 'BCA',
            accountNumber: '123',
            ownerName: 'Test',
            isVerified: true,
          ),
        ];

        when(
          () => mockGetPaymentMethodsUseCase.execute(),
        ).thenAnswer((_) async => paymentMethods);
        when(
          () => mockGetBankAccountsUseCase.execute(),
        ).thenAnswer((_) async => bankAccounts);

        final container = createContainer(user: testUser);

        container.listen(authViewModelProvider, (p, n) {});
        container.listen(walletViewModelProvider, (p, n) {});

        await Future.delayed(const Duration(milliseconds: 500));

        final state = container.read(walletViewModelProvider);
        expect(state.paymentMethods, paymentMethods);
        expect(state.bankAccounts, bankAccounts);
        expect(state.balance, 100000);
      },
    );

    test('topUp should call usecase and add notification', () async {
      when(
        () => mockGetPaymentMethodsUseCase.execute(),
      ).thenAnswer((_) async => []);
      when(
        () => mockGetBankAccountsUseCase.execute(),
      ).thenAnswer((_) async => []);
      when(
        () => mockTopUpWalletUseCase.execute(any(), any()),
      ).thenAnswer((_) async => 'tx-123');
      when(
        () => mockAddNotificationUseCase.execute(
          any(),
          title: any(named: 'title'),
          body: any(named: 'body'),
          type: any(named: 'type'),
          data: any(named: 'data'),
        ),
      ).thenAnswer((_) async => {});

      final container = createContainer(user: testUser);

      container.listen(authViewModelProvider, (p, n) {});
      container.listen(walletViewModelProvider, (p, n) {});

      await Future.delayed(const Duration(milliseconds: 500));

      final notifier = container.read(walletViewModelProvider.notifier);
      await notifier.topUp(50000, 'gopay-1');

      verify(() => mockTopUpWalletUseCase.execute(50000, 'gopay-1')).called(1);
      verify(
        () => mockAddNotificationUseCase.execute(
          testUser.id,
          title: any(named: 'title'),
          body: any(named: 'body'),
          type: NotificationType.transaction,
          data: any(named: 'data'),
        ),
      ).called(1);

      expect(
        container.read(walletViewModelProvider).lastTransactionId,
        'tx-123',
      );
    });
  });
}

class FakeAuthViewModel extends AuthViewModel {
  final UserEntity? _user;
  FakeAuthViewModel(this._user);
  @override
  Stream<UserEntity?> build() async* {
    yield _user;
  }
}

class FakeAccountViewModel extends AccountViewModel {
  @override
  AccountState build() => AccountState(
    locale: const Locale('id'),
    themeMode: ThemeMode.light,
    currency: 'IDR',
  );
}

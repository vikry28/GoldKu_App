import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:goldku_app/features/wallet/domain/entities/bank_account.dart';
import 'package:goldku_app/core/utils/currency_formatter.dart';
import '../../../account/domain/entities/notification_entity.dart';
import '../../../account/presentation/viewmodels/account_di.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../state/wallet_state.dart';
import '../providers/wallet_providers.dart';
import 'wallet_di.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/utils/error_handler.dart';

part 'wallet_viewmodel.g.dart';

@riverpod
class WalletViewModel extends _$WalletViewModel {
  @override
  WalletState build() {
    // Listen to real-time balance updates
    ref.listen(walletBalanceStreamProvider, (previous, next) {
      next.whenData((balance) {
        state = state.copyWith(balance: balance.toInt());
      });
    });

    // Load initial data
    Future.microtask(() async {
      await fetchPaymentMethods();
      await fetchBankAccounts();
    });

    final initialBalance = (ref.read(walletBalanceStreamProvider).value ?? 0)
        .toInt();
    return WalletState(balance: initialBalance);
  }

  Future<void> fetchPaymentMethods() async {
    // Check if provider is still mounted
    if (!ref.mounted) return;

    // Avoid double fetching if already populated
    if (state.paymentMethods.isNotEmpty) return;

    state = state.copyWith(isLoading: true);
    try {
      final useCase = ref.read(getPaymentMethodsUseCaseProvider);
      final methods = await useCase.execute();

      // Check if still mounted after async operation
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, paymentMethods: methods);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, error: UIErrorHandler.map(e));
    }
  }

  Future<void> topUp(double amount, String paymentMethodId) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final currency = ref.read(accountViewModelProvider).currency;

      // Convert to IDR for consistent integer storage
      final int idrAmount = currency == 'IDR'
          ? amount.round()
          : CurrencyFormatter.convert(amount, currency, 'IDR').round();

      final useCase = ref.read(topUpWalletUseCaseProvider);
      final txId = await useCase.execute(idrAmount, paymentMethodId);

      // Add Notification
      final user = ref.read(authViewModelProvider).asData?.value;
      if (user != null) {
        // We need context for L10n, but in ViewModel we use the bridge or pass it.
        // For notifications stored in DB, we typically store the template or use the current app locale.
        final locale = ref.read(accountViewModelProvider).locale.languageCode;
        final appL10n = await AppLocalizations.delegate.load(Locale(locale));

        await ref
            .read(addNotificationUseCaseProvider)
            .execute(
              user.id,
              title: appL10n.notifTopupTitle,
              body: appL10n.notifTopupBody(
                CurrencyFormatter.format(
                  amount,
                  locale: locale,
                  currencyCode: currency,
                ),
              ),
              type: NotificationType.transaction,
              data: {'transactionId': txId, 'type': 'top-up'},
            );
      }

      // Check if still mounted after async operation
      if (!ref.mounted) return;
      // Balance update is handled by stream listener
      state = state.copyWith(isLoading: false, lastTransactionId: txId);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, error: UIErrorHandler.map(e));
    }
  }

  Future<void> fetchBankAccounts() async {
    try {
      final useCase = ref.read(getBankAccountsUseCaseProvider);
      final accounts = await useCase.execute();

      // Check if still mounted after async operation
      if (!ref.mounted) return;
      state = state.copyWith(bankAccounts: accounts.cast<BankAccount>());
    } catch (_) {
      // Silent fail for initial fetch or handle appropriately
    }
  }

  Future<String?> addBankAccount(BankAccount account) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final useCase = ref.read(addBankAccountUseCaseProvider);
      final id = await useCase.execute(account);
      await fetchBankAccounts();

      if (!ref.mounted) return id;
      state = state.copyWith(isLoading: false);
      return id;
    } catch (e) {
      if (!ref.mounted) return null;
      state = state.copyWith(isLoading: false, error: UIErrorHandler.map(e));
      return null;
    }
  }

  Future<void> verifyBankAccount(String accountId) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final useCase = ref.read(verifyBankAccountUseCaseProvider);
      await useCase.execute(accountId);
      await fetchBankAccounts();

      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false);

      // Add Notification
      final user = ref.read(authViewModelProvider).asData?.value;
      if (user != null) {
        final locale = ref.read(accountViewModelProvider).locale.languageCode;
        final appL10n = await AppLocalizations.delegate.load(Locale(locale));

        await ref
            .read(addNotificationUseCaseProvider)
            .execute(
              user.id,
              title: appL10n.notifBankLinkedTitle,
              body: appL10n.notifBankLinkedBody,
              type: NotificationType.security,
            );
      }
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, error: UIErrorHandler.map(e));
    }
  }

  Future<void> transfer(double amount, String destination) async {
    if (amount > state.balance) {
      state = state.copyWith(isLoading: false, error: 'Insufficient balance');
      return;
    }
    state = state.copyWith(isLoading: true, error: null);
    try {
      final currency = ref.read(accountViewModelProvider).currency;

      // Convert to IDR for consistent integer storage
      final int idrAmount = currency == 'IDR'
          ? amount.round()
          : CurrencyFormatter.convert(amount, currency, 'IDR').round();

      final useCase = ref.read(transferWalletUseCaseProvider);
      final txId = await useCase.execute(idrAmount, destination);

      // Add Notification
      final user = ref.read(authViewModelProvider).asData?.value;
      if (user != null) {
        final locale = ref.read(accountViewModelProvider).locale.languageCode;
        final appL10n = await AppLocalizations.delegate.load(Locale(locale));

        await ref
            .read(addNotificationUseCaseProvider)
            .execute(
              user.id,
              title: appL10n.notifTransferTitle,
              body: appL10n.notifTransferBody(
                CurrencyFormatter.format(
                  amount,
                  locale: locale,
                  currencyCode: currency,
                ),
                destination,
              ),
              type: NotificationType.transaction,
              data: {'transactionId': txId, 'type': 'transfer'},
            );
      }

      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, lastTransactionId: txId);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, error: UIErrorHandler.map(e));
    }
  }

  Future<void> withdraw(double amount, {String? bankAccountId}) async {
    if (amount > state.balance) {
      state = state.copyWith(isLoading: false, error: 'Insufficient balance');
      return;
    }

    final BankAccount acct;
    try {
      if (bankAccountId != null) {
        acct = state.bankAccounts.firstWhere((a) => a.id == bankAccountId);
      } else {
        acct = state.bankAccounts.firstWhere((a) => a.isVerified);
      }
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        error: 'Please select a valid verified bank account',
      );
      return;
    }

    state = state.copyWith(isLoading: true, error: null);
    try {
      final currency = ref.read(accountViewModelProvider).currency;

      // Convert to IDR for consistent integer storage
      final int idrAmount = currency == 'IDR'
          ? amount.round()
          : CurrencyFormatter.convert(amount, currency, 'IDR').round();

      final useCase = ref.read(withdrawWalletUseCaseProvider);
      final txId = await useCase.execute(
        idrAmount,
        acct.bankName,
        acct.accountNumber,
      );

      // Add Notification
      final user = ref.read(authViewModelProvider).asData?.value;
      if (user != null) {
        final locale = ref.read(accountViewModelProvider).locale.languageCode;
        final appL10n = await AppLocalizations.delegate.load(Locale(locale));

        await ref
            .read(addNotificationUseCaseProvider)
            .execute(
              user.id,
              title: appL10n.notifWithdrawTitle,
              body: appL10n.notifWithdrawBody(
                CurrencyFormatter.format(
                  amount,
                  locale: locale,
                  currencyCode: currency,
                ),
                acct.bankName,
              ),
              type: NotificationType.transaction,
              data: {'transactionId': txId, 'type': 'withdrawal'},
            );
      }

      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, lastTransactionId: txId);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, error: UIErrorHandler.map(e));
    }
  }
}

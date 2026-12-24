import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/services/biometric_service.dart';
import '../../../../features/auth/data/repositories/firebase_auth_repository.dart';
import 'account_view_model.dart';

part 'security_view_model.g.dart';

@riverpod
class SecurityViewModel extends _$SecurityViewModel {
  @override
  AsyncValue<void> build() {
    return const AsyncValue.data(null);
  }

  Future<void> toggleBiometric() async {
    state = const AsyncValue.loading();
    try {
      final auth = BiometricService();
      final canCheck = await auth.canCheckBiometrics();

      if (!canCheck) {
        state = AsyncValue.error('BIOMETRIC_NOT_SUPPORTED', StackTrace.current);
        return;
      }

      final accountState = ref.read(accountViewModelProvider);
      final authenticated = await auth.authenticate(
        reason: accountState.isBiometricEnabled
            ? 'Confirm to disable biometrics'
            : 'Confirm to enable biometrics',
      );

      if (authenticated) {
        final newValue = !accountState.isBiometricEnabled;

        // Update global account state
        await ref
            .read(accountViewModelProvider.notifier)
            .updateBiometricStatus(newValue);

        state = const AsyncValue.data(null);
      } else {
        state = const AsyncValue.data(null);
      }
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> changePassword(String newPassword) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(authRepositoryProvider).updatePassword(newPassword);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> toggleTwoFactor() async {
    final accountState = ref.read(accountViewModelProvider);
    final newValue = !accountState.isTwoFactorEnabled;
    await ref
        .read(accountViewModelProvider.notifier)
        .updateTwoFactorStatus(newValue);
  }

  Future<void> deleteAccount() async {
    state = const AsyncValue.loading();
    try {
      await ref.read(authRepositoryProvider).deleteAccount();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }
}

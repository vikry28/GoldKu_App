import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:goldku_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:goldku_app/features/wallet/data/repositories/wallet_repository_impl.dart';

part 'wallet_providers.g.dart';

@riverpod
Stream<double> walletBalanceStream(Ref ref) {
  final authState = ref.watch(authViewModelProvider);
  final user = authState.asData?.value;

  if (user == null) return Stream.value(0.0);

  return ref.watch(walletRepositoryProvider).watchBalance(user.id);
}

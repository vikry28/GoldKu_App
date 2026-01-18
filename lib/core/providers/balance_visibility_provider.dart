import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'balance_visibility_provider.g.dart';

@Riverpod(keepAlive: true)
class BalanceVisibility extends _$BalanceVisibility {
  @override
  bool build() => true;

  void toggle() => state = !state;
}

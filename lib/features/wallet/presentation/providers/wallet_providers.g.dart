// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(walletBalanceStream)
final walletBalanceStreamProvider = WalletBalanceStreamProvider._();

final class WalletBalanceStreamProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  WalletBalanceStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'walletBalanceStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$walletBalanceStreamHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return walletBalanceStream(ref);
  }
}

String _$walletBalanceStreamHash() =>
    r'11d01a1af634c856dd0950037a7b28f8c1533e1e';

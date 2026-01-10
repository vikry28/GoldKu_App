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
    extends $FunctionalProvider<AsyncValue<double>, double, Stream<double>>
    with $FutureModifier<double>, $StreamProvider<double> {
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
  $StreamProviderElement<double> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<double> create(Ref ref) {
    return walletBalanceStream(ref);
  }
}

String _$walletBalanceStreamHash() =>
    r'7dd45bb18d966a507731434a5ca893f89bc80d23';

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WalletViewModel)
final walletViewModelProvider = WalletViewModelProvider._();

final class WalletViewModelProvider
    extends $NotifierProvider<WalletViewModel, WalletState> {
  WalletViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'walletViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$walletViewModelHash();

  @$internal
  @override
  WalletViewModel create() => WalletViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WalletState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WalletState>(value),
    );
  }
}

String _$walletViewModelHash() => r'12d2e97cc6f96d8e3dd65bede897d8d5dbab6910';

abstract class _$WalletViewModel extends $Notifier<WalletState> {
  WalletState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<WalletState, WalletState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WalletState, WalletState>,
              WalletState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

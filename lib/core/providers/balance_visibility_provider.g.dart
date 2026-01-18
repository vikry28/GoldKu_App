// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_visibility_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BalanceVisibility)
final balanceVisibilityProvider = BalanceVisibilityProvider._();

final class BalanceVisibilityProvider
    extends $NotifierProvider<BalanceVisibility, bool> {
  BalanceVisibilityProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'balanceVisibilityProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$balanceVisibilityHash();

  @$internal
  @override
  BalanceVisibility create() => BalanceVisibility();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$balanceVisibilityHash() => r'eb69762b5a0bccc0202074737602594a181e89f4';

abstract class _$BalanceVisibility extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

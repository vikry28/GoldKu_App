// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'buy_gold_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ViewModel for Buy/Sell Gold feature
/// Implements MVVM pattern with real-time price updates

@ProviderFor(BuyGoldViewModel)
final buyGoldViewModelProvider = BuyGoldViewModelProvider._();

/// ViewModel for Buy/Sell Gold feature
/// Implements MVVM pattern with real-time price updates
final class BuyGoldViewModelProvider
    extends $NotifierProvider<BuyGoldViewModel, BuyGoldState> {
  /// ViewModel for Buy/Sell Gold feature
  /// Implements MVVM pattern with real-time price updates
  BuyGoldViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buyGoldViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buyGoldViewModelHash();

  @$internal
  @override
  BuyGoldViewModel create() => BuyGoldViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuyGoldState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuyGoldState>(value),
    );
  }
}

String _$buyGoldViewModelHash() => r'6b633b5243e30bdf94af15c7ea6000910cc1b8d9';

/// ViewModel for Buy/Sell Gold feature
/// Implements MVVM pattern with real-time price updates

abstract class _$BuyGoldViewModel extends $Notifier<BuyGoldState> {
  BuyGoldState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<BuyGoldState, BuyGoldState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BuyGoldState, BuyGoldState>,
              BuyGoldState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

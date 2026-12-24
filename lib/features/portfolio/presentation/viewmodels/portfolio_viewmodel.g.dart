// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PortfolioViewModel)
final portfolioViewModelProvider = PortfolioViewModelProvider._();

final class PortfolioViewModelProvider
    extends $NotifierProvider<PortfolioViewModel, PortfolioState> {
  PortfolioViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'portfolioViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$portfolioViewModelHash();

  @$internal
  @override
  PortfolioViewModel create() => PortfolioViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PortfolioState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PortfolioState>(value),
    );
  }
}

String _$portfolioViewModelHash() =>
    r'c7fb44aca006bee3f5860d0bb268344dd007b996';

abstract class _$PortfolioViewModel extends $Notifier<PortfolioState> {
  PortfolioState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PortfolioState, PortfolioState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PortfolioState, PortfolioState>,
              PortfolioState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
